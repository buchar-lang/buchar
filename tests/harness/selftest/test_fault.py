#!/usr/bin/env python3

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


def _build(_index):
    return (["bucle", "compile"], ["main.exe"], None)


def _sweep(runs, allocations=None):
    """Drive fault.sweep over scripted (returncode, stdout) program results.

    `runs` is the per-N program result; the discovery run is synthesized from
    `allocations`, which defaults to len(runs). Every compile succeeds.
    """
    total = len(runs) if allocations is None else allocations
    discovery = _completed(
        0, f"FAULTALLOC: {total} allocation(s), no failure injected\n")
    scripted = [_completed(0, ""), discovery]
    for returncode, stdout in runs:
        scripted += [_completed(0, ""), _completed(returncode, stdout)]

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
    def test_a_mixed_sweep_records_every_injection_point(self):
        result = _sweep([
            (ACCESS_VIOLATION, ""),
            (1, "runtime error: '+' ran out of memory building the result at 3\n"),
            (0, "7\n"),
        ])

        self.assertTrue(result.observed)
        self.assertEqual(3, result.allocations)
        self.assertEqual(1, result.trapped)
        self.assertEqual(
            "allocations 3\n"
            "N=1 crash status 0xc0000005\n"
            "N=2 trapped runtime error: '+' ran out of memory building "
            "the result at 3\n"
            "N=3 ok\n",
            result.report())
        self.assertTrue(
            fault.validate(result, "hardcoded", pathlib.Path("absent"), []))

    def test_a_leak_on_a_failure_path_fails_the_case(self):
        # The 7-E atomicity claim: a failed kernel gives every block back.
        result = _sweep([(1, f"runtime error: boom\n{LEAK}\n")])

        details = []
        self.assertFalse(
            fault.validate(result, "hardcoded", pathlib.Path("absent"), details))
        self.assertIn("leaks on an allocation-failure path", details[0])
        self.assertIn("allocs=5, frees=3", details[1])

    def test_a_sweep_that_never_traps_proves_nothing_and_says_so(self):
        result = _sweep([(ACCESS_VIOLATION, ""), (ACCESS_VIOLATION, "")])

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
            _completed(0, ""), subprocess.TimeoutExpired("main.exe", 30),
            _completed(0, ""), _completed(1, "runtime error: boom\n"),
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
                    _completed(0, ""), stall,
                    _completed(0, ""), stall]
        with mock.patch.object(fault, "run_process", side_effect=scripted):
            result = fault.sweep(_build)

        self.assertFalse(result.observed)
        self.assertIn("N=1", result.diagnostic)
        self.assertIn("timed out", result.diagnostic)

    def test_a_failed_compilation_names_the_injection_point(self):
        discovery = _completed(
            0, "FAULTALLOC: 2 allocation(s), no failure injected\n")
        with mock.patch.object(fault, "run_process",
                               side_effect=[_completed(0, ""), discovery,
                                            _completed(9, "boom")]):
            result = fault.sweep(_build)

        self.assertFalse(result.observed)
        self.assertIn("N=1", result.diagnostic)
        self.assertIn("--fault-alloc compilation failed", result.diagnostic)


class GoldenTests(unittest.TestCase):
    def test_only_the_moved_lines_are_reported(self):
        result = _sweep([
            (1, "runtime error: boom\n"),
            (ACCESS_VIOLATION, ""),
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
        self.assertEqual(["  expected: N=2 ok",
                          "  got:      N=2 crash status 0xc0000005"],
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

    def test_a_jit_case_is_refused_rather_than_scored_blind(self):
        case = CaseSpec("buchar", "compile", "sample", pathlib.Path("sample"))
        result = buchar._sweep_alloc_faults(case, "hardcoded",
                                            pathlib.Path("main.bu"),
                                            pathlib.Path("sample"), "jit")

        details = []
        self.assertFalse(result.observed)
        self.assertFalse(
            fault.validate(result, "hardcoded", pathlib.Path("absent"), details))
        self.assertIn("requires exe execution", details[0])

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
