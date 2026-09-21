#!/usr/bin/env python3
# SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
# SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception

import pathlib
import subprocess
import sys
import tempfile
import unittest
from unittest import mock


HARNESS_ROOT = pathlib.Path(__file__).resolve().parents[1]
sys.path.insert(0, str(HARNESS_ROOT))

from bucle_harness import fault
from bucle_harness.languages import buchar
from bucle_harness.model import CaseSpec


ACCESS_VIOLATION = 0xC0000005
LEAK = f"{fault.LEAK_PREFIX} 2 block(s) still allocated at exit (allocs=5, frees=3)"


def _completed(returncode=0, stdout=""):
    return subprocess.CompletedProcess(["cmd"], returncode, stdout, "")


def _build(index):
    return ((["bucle", "compile"] if index == 0 else None),
            ["main.exe"], None,
            {fault.SELECTOR_ENV: str(index)})


def _sweep(runs, allocations=None):
    """Drive fault.sweep over scripted (returncode, stdout) program results.

    `runs` is the per-N program result; the discovery run is synthesized from
    `allocations`, which defaults to len(runs). The one compile succeeds.
    """
    total = len(runs) if allocations is None else allocations
    discovery = _completed(
        0, f"FAULTALLOC: {total} allocation(s), no failure injected\n")
    scripted = [_completed(0, ""), discovery]
    for returncode, stdout in runs:
        scripted.append(_completed(returncode, stdout))

    with mock.patch.object(fault, "run_process", side_effect=scripted):
        return fault.sweep(_build)


class ClassificationTests(unittest.TestCase):
    def test_a_clean_exit_is_ok(self):
        self.assertEqual(("ok", ""), fault._classify(0, "7\n"))

    def test_a_diagnosed_failure_is_trapped_and_carries_its_message(self):
        message = "runtime error: '+' ran out of memory building the result at 3"
        verdict, detail = fault._classify(1, f"7\n{message}\n")
        self.assertEqual("trapped", verdict)
        self.assertEqual(message, detail)

    def test_an_undiagnosed_failure_is_a_crash_named_by_its_status(self):
        verdict, detail = fault._classify(ACCESS_VIOLATION, "")
        self.assertEqual("crash", verdict)
        # The unsigned hex form is what a reader recognises as an access
        # violation; the decimal 3221225477 is not.
        self.assertEqual("status 0xc0000005", detail)

    def test_a_leak_outranks_the_diagnostic_in_the_recorded_detail(self):
        # A leaking run must be visible in the record even where the program
        # also reported its failure correctly.
        _, detail = fault._classify(1, f"runtime error: boom\n{LEAK}\n")
        self.assertEqual(LEAK, detail)


class SweepTests(unittest.TestCase):
    def test_a_sweep_records_every_injection_point(self):
        result = _sweep([
            (1, "runtime error: out of memory in 'string'\n"),
            (1, "runtime error: '+' ran out of memory building the result at 3\n"),
            (0, "7\n"),
        ])

        self.assertTrue(result.observed)
        self.assertEqual(3, result.allocations)
        self.assertEqual(2, result.trapped)
        self.assertEqual(
            "allocations 3\n"
            "N=1 trapped runtime error: out of memory in 'string'\n"
            "N=2 trapped runtime error: '+' ran out of memory building "
            "the result at 3\n"
            "N=3 ok\n",
            result.report())
        self.assertTrue(
            fault.validate(result, "hardcoded", pathlib.Path("absent"), []))

    def test_a_crash_on_a_failure_path_fails_the_case(self):
        # BUCLE/RUNTIME-8's claim, and the reason this lane stopped merely
        # recording its classification: a nonzero exit carrying no
        # `runtime error:` line is an access violation, and every allocation a
        # program performs now reaches a checked door.
        result = _sweep([
            (1, "runtime error: out of memory in 'string'\n"),
            (ACCESS_VIOLATION, ""),
        ])

        details = []
        self.assertFalse(
            fault.validate(result, "hardcoded", pathlib.Path("absent"), details))
        self.assertIn("crashes on an allocation-failure path", details[0])
        self.assertIn("N=2 status 0xc0000005", details[1])

    def test_a_crash_is_reported_even_where_another_run_trapped(self):
        # The vacuity guard is satisfied by the trapping run, so without the
        # crash check this sweep would have passed with no golden present.
        result = _sweep([
            (1, "runtime error: boom\n"),
            (ACCESS_VIOLATION, ""),
            (0, "7\n"),
        ])
        self.assertEqual(1, result.trapped)

        details = []
        self.assertFalse(
            fault.validate(result, "hardcoded", pathlib.Path("absent"), details))
        self.assertTrue(
            any("crashes on an allocation-failure path" in line
                for line in details))

    def test_a_leak_on_a_failure_path_fails_the_case(self):
        # The 7-E atomicity claim: a failed kernel gives every block back.
        result = _sweep([(1, f"runtime error: boom\n{LEAK}\n")])

        details = []
        self.assertFalse(
            fault.validate(result, "hardcoded", pathlib.Path("absent"), details))
        self.assertIn("leaks on an allocation-failure path", details[0])
        self.assertIn("allocs=5, frees=3", details[1])

    def test_a_sweep_that_never_traps_proves_nothing_and_says_so(self):
        # Every run succeeded, so no failure path was reached at all. Spelled
        # with `ok` runs rather than crashes so it exercises the vacuity guard
        # alone: since BUCLE/RUNTIME-8 a crashing sweep fails the crash check
        # first, and this assertion would then be reading the wrong message.
        result = _sweep([(0, "7\n"), (0, "7\n")])

        details = []
        self.assertTrue(result.observed)
        self.assertFalse(
            fault.validate(result, "hardcoded", pathlib.Path("absent"), details))
        self.assertIn("never reached a handled allocation failure", details[0])
        self.assertIn(fault.MARKER, details[0])

    def test_a_missing_exit_report_is_not_a_silent_pass(self):
        with mock.patch.object(fault, "run_process",
                               side_effect=[_completed(0, ""),
                                            _completed(0, "7\n")]):
            result = fault.sweep(_build)

        details = []
        self.assertFalse(result.observed)
        self.assertFalse(
            fault.validate(result, "hardcoded", pathlib.Path("absent"), details))
        self.assertIn("did not reach the exit report", details[0])

    def test_a_case_that_already_leaks_has_no_baseline_to_perturb(self):
        discovery = _completed(
            0, f"FAULTALLOC: 2 allocation(s), no failure injected\n{LEAK}\n")
        with mock.patch.object(fault, "run_process",
                               side_effect=[_completed(0, ""), discovery]):
            result = fault.sweep(_build)

        details = []
        self.assertFalse(result.observed)
        self.assertFalse(
            fault.validate(result, "hardcoded", pathlib.Path("absent"), details))
        self.assertIn("leaks before any failure is injected", details[0])

    def test_an_unbounded_allocation_count_is_refused_rather_than_truncated(self):
        discovery = _completed(
            0, f"FAULTALLOC: {fault.MAX_ALLOCATIONS + 1} allocation(s), "
               "no failure injected\n")
        with mock.patch.object(fault, "run_process",
                               side_effect=[_completed(0, ""), discovery]):
            result = fault.sweep(_build)

        self.assertFalse(result.observed)
        self.assertIn("exceeds the sweep cap", result.diagnostic)

    def test_a_stalled_run_is_retried_once_and_reported(self):
        discovery = _completed(
            0, "FAULTALLOC: 1 allocation(s), no failure injected\n")
        scripted = [
            _completed(0, ""), discovery,                    # discovery
            subprocess.TimeoutExpired("main.exe", 30),
            _completed(1, "runtime error: boom\n"),
        ]
        with mock.patch.object(fault, "run_process", side_effect=scripted):
            result = fault.sweep(_build)

        self.assertTrue(result.observed)
        self.assertEqual(["N=1 trapped runtime error: boom"], result.lines)
        details = []
        self.assertTrue(
            fault.validate(result, "hardcoded", pathlib.Path("absent"), details))
        # Reported, so an intermittent hang stays visible, but not recorded in
        # the golden - a stall is machine state, not compiler behaviour.
        self.assertIn("timed out and was retried", details[0])

    def test_a_run_that_stalls_twice_is_a_failure_not_a_retry(self):
        discovery = _completed(
            0, "FAULTALLOC: 1 allocation(s), no failure injected\n")
        stall = subprocess.TimeoutExpired("main.exe", 30)
        scripted = [_completed(0, ""), discovery,
                    stall, stall]
        with mock.patch.object(fault, "run_process", side_effect=scripted):
            result = fault.sweep(_build)

        self.assertFalse(result.observed)
        self.assertIn("N=1", result.diagnostic)
        self.assertIn("timed out", result.diagnostic)

    def test_a_failed_instrumented_compilation_stops_the_sweep(self):
        with mock.patch.object(fault, "run_process",
                               side_effect=[_completed(9, "boom")]):
            result = fault.sweep(_build)

        self.assertFalse(result.observed)
        self.assertIn("--fault-alloc compilation failed", result.diagnostic)


class GoldenTests(unittest.TestCase):
    def test_only_the_moved_lines_are_reported(self):
        result = _sweep([
            (1, "runtime error: boom\n"),
            (1, "runtime error: out of memory in 'list.reserve'\n"),
        ])
        with tempfile.TemporaryDirectory() as directory:
            golden = pathlib.Path(directory) / fault.GOLDEN
            golden.write_text("allocations 2\n"
                              "N=1 trapped runtime error: boom\n"
                              "N=2 ok\n", encoding="utf-8")
            details = []
            self.assertFalse(
                fault.validate(result, "hardcoded", golden, details))

        self.assertIn(fault.GOLDEN, details[0])
        # The matching first line is not reprinted; only N=2 moved.
        self.assertEqual(
            ["  expected: N=2 ok",
             "  got:      N=2 trapped runtime error: out of memory in "
             "'list.reserve'"],
            details[1:])

    def test_a_matching_golden_passes(self):
        result = _sweep([(1, "runtime error: boom\n")])
        with tempfile.TemporaryDirectory() as directory:
            golden = pathlib.Path(directory) / fault.GOLDEN
            golden.write_text(result.report(), encoding="utf-8")
            self.assertTrue(fault.validate(result, "hardcoded", golden, []))

    def test_an_unmarked_case_is_not_checked(self):
        self.assertTrue(
            fault.validate(fault.FaultResult(), "hardcoded",
                           pathlib.Path("absent"), []))


class MarkerTests(unittest.TestCase):
    def test_an_exe_sweep_compiles_once_and_selects_each_run(self):
        scripted = [
            _completed(0, ""),
            _completed(0, "FAULTALLOC: 2 allocation(s), no failure injected\n"),
            _completed(1, "runtime error: first\n"),
            _completed(1, "runtime error: second\n"),
        ]
        with tempfile.TemporaryDirectory() as directory:
            root = pathlib.Path(directory)
            case_path = root / "sample"
            case_path.mkdir()
            source = case_path / "main.bu"
            source.write_text('print("sample");\n', encoding="utf-8")
            case = CaseSpec("buchar", "compile", "sample", case_path)
            with (mock.patch.object(buchar, "TMP_ROOT", root / "output"),
                  mock.patch.object(buchar, "find_bucle", return_value="bucle"),
                  mock.patch.object(fault, "run_process",
                                    side_effect=scripted) as ran):
                result = buchar._sweep_alloc_faults(
                    case, "hardcoded", source, pathlib.Path("sample"), "exe",
                )

        self.assertTrue(result.observed)
        self.assertEqual(4, ran.call_count)
        compile_command = ran.call_args_list[0].args[0]
        self.assertIn("compile", compile_command)
        self.assertEqual("0", compile_command[compile_command.index(
            "--fault-alloc") + 1])
        run_calls = ran.call_args_list[1:]
        self.assertTrue(all(call.args[0][0].endswith("main.exe")
                            for call in run_calls))
        self.assertEqual(
            ["0", "1", "2"],
            [call.kwargs["env"][fault.SELECTOR_ENV] for call in run_calls],
        )
        self.assertEqual(3, len({call.kwargs["cwd"] for call in run_calls}))

    def test_the_flag_is_carried_only_when_the_sweep_asks(self):
        with mock.patch.object(buchar, "find_bucle", return_value="bucle"):
            plain = buchar._compile_command("hardcoded", pathlib.Path("main.bu"),
                                            pathlib.Path("out"))
            swept = buchar._compile_command("hardcoded", pathlib.Path("main.bu"),
                                            pathlib.Path("out"), heaptrc=True,
                                            fault_alloc=3)

        self.assertNotIn("--fault-alloc", plain)
        self.assertIn("--fault-alloc", swept)
        self.assertEqual("3", swept[swept.index("--fault-alloc") + 1])
        # 0 is the counting regime, and must survive as an argument rather than
        # being dropped as a falsy value.
        with mock.patch.object(buchar, "find_bucle", return_value="bucle"):
            counted = buchar._compile_command("hardcoded", pathlib.Path("main.bu"),
                                              pathlib.Path("out"), fault_alloc=0)
        self.assertEqual("0", counted[counted.index("--fault-alloc") + 1])
        # The source stays last, so the flag never lands after the positional.
        self.assertEqual("main.bu", pathlib.Path(swept[-1]).name)

    def test_a_jit_sweep_runs_in_one_process_per_injection_point(self):
        # BUCLE/RUNTIME-8. HARN-7 refused to sweep under the JIT, believing an
        # access violation there reached this process as exit 0; HARN-9 measured
        # 0xC0000005 at every injection point in both modes. What the refusal
        # actually produced was a FAIL with no defect behind it.
        case = CaseSpec("buchar", "compile", "sample", pathlib.Path("sample"))
        scripted = [
            _completed(0, "FAULTALLOC: 1 allocation(s), no failure injected\n"),
            _completed(1, "runtime error: out of memory in 'string'\n"),
        ]
        with mock.patch.object(buchar, "find_bucle", return_value="bucle"),              mock.patch.object(fault, "run_process",
                               side_effect=scripted) as ran:
            result = buchar._sweep_alloc_faults(case, "hardcoded",
                                                pathlib.Path("main.bu"),
                                                pathlib.Path("sample"), "jit")

        # One process per injection point, not two: `bucle run --fault-alloc N`
        # compiles in memory and executes, so there is no separate compile.
        self.assertEqual(2, ran.call_count)
        discovery = ran.call_args_list[0].args[0]
        self.assertIn("run", discovery)
        self.assertEqual("0", discovery[discovery.index("--fault-alloc") + 1])
        self.assertIn("--heaptrc", discovery)

        self.assertTrue(result.observed)
        self.assertTrue(
            fault.validate(result, "hardcoded", pathlib.Path("absent"), []))

    def test_a_jit_crash_is_scored_exactly_as_an_exe_crash(self):
        # The premise HARN-7's refusal rested on, asserted rather than assumed:
        # a JIT access violation is a `crash` and fails the case.
        case = CaseSpec("buchar", "compile", "sample", pathlib.Path("sample"))
        scripted = [
            _completed(0, "FAULTALLOC: 1 allocation(s), no failure injected\n"),
            _completed(ACCESS_VIOLATION, ""),
        ]
        with mock.patch.object(buchar, "find_bucle", return_value="bucle"),              mock.patch.object(fault, "run_process", side_effect=scripted):
            result = buchar._sweep_alloc_faults(case, "hardcoded",
                                                pathlib.Path("main.bu"),
                                                pathlib.Path("sample"), "jit")

        details = []
        self.assertFalse(
            fault.validate(result, "hardcoded", pathlib.Path("absent"), details))
        self.assertIn("crashes on an allocation-failure path", details[0])

    def test_an_unmarked_case_runs_no_sweep(self):
        with tempfile.TemporaryDirectory() as directory:
            root = pathlib.Path(directory)
            cases_root = root / "cases"
            case_path = cases_root / "sample"
            case_path.mkdir(parents=True)
            (case_path / "main.bu").write_text("print(1);\n", encoding="utf-8")
            output_root = root / "output"

            calls = []

            def run_process(command, **kwargs):
                calls.append(command)
                if len(calls) == 1:
                    (output_root / "hardcoded" / "sample" / "main.exe").touch()
                return subprocess.CompletedProcess(command, 0, "", "")

            case = CaseSpec("buchar", "compile", "sample", case_path)
            with (mock.patch.object(buchar, "CASES_ROOT", cases_root),
                  mock.patch.object(buchar, "TMP_ROOT", output_root),
                  mock.patch.object(buchar, "find_bucle", return_value="bucle"),
                  mock.patch.object(buchar, "run_process",
                                    side_effect=run_process)):
                result = buchar._run_mode(case, "hardcoded")

        self.assertFalse(result.alloc_fault.requested)
        # One compile and one execution, and no sweep behind them.
        self.assertEqual(2, len(calls))


if __name__ == "__main__":
    unittest.main()
