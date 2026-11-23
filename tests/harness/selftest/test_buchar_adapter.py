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

from bucle_harness import heap
from bucle_harness.languages import buchar
from bucle_harness.model import CaseRun, CaseSpec


class BucharAdapterTests(unittest.TestCase):
    @staticmethod
    def _option(command: list[str], name: str) -> str:
        return command[command.index(name) + 1]

    def test_discovery_reads_exe_only_marker(self):
        with tempfile.TemporaryDirectory() as directory:
            cases_root = pathlib.Path(directory)
            case_path = cases_root / "sample"
            case_path.mkdir()
            (case_path / "main.bu").touch()
            (case_path / buchar.EXE_ONLY_MARKER).touch()

            with mock.patch.object(buchar, "CASES_ROOT", cases_root):
                cases = buchar.discover_cases([], [])

            self.assertEqual(1, len(cases))
            self.assertTrue(cases[0].exe_only)

    def test_discovery_reads_run_serial_marker(self):
        with tempfile.TemporaryDirectory() as directory:
            cases_root = pathlib.Path(directory)
            for name in ("ordinary", "serial"):
                (cases_root / name).mkdir()
                (cases_root / name / "main.bu").touch()
            (cases_root / "serial" / buchar.RUN_SERIAL_MARKER).touch()

            with mock.patch.object(buchar, "CASES_ROOT", cases_root):
                cases = buchar.discover_cases([], [])

            self.assertEqual({"ordinary": False, "serial": True},
                             {case.name: case.exclusive for case in cases})

    def test_executable_uses_output_directory_with_staged_fixtures(self):
        with tempfile.TemporaryDirectory() as directory:
            root = pathlib.Path(directory)
            cases_root = root / "cases"
            case_path = cases_root / "sample"
            fixtures = case_path / buchar.FIXTURES_DIR
            fixtures.mkdir(parents=True)
            (case_path / "main.bu").write_text("print(1);\n", encoding="utf-8")
            (fixtures / "input.bin").write_bytes(b"fixture")
            output_root = root / "output"
            calls = []

            def run_process(command, **kwargs):
                calls.append((command, kwargs))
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

            output_dir = output_root / "hardcoded" / "sample"
            self.assertEqual(0, result.runtime_rc)
            self.assertEqual(buchar.ROOT, calls[0][1]["cwd"])
            self.assertEqual(output_dir, calls[1][1]["cwd"])
            self.assertEqual(
                b"fixture",
                (output_dir / buchar.FIXTURES_DIR / "input.bin").read_bytes(),
            )

    def test_distinct_cases_and_heap_probes_share_the_selected_build_cache(self):
        compiler = pathlib.Path("build") / "dev" / "bucle.exe"
        with mock.patch.object(buchar, "find_bucle",
                               return_value=str(compiler)):
            first = buchar._compile_command(
                "hardcoded", pathlib.Path("case-a/main.bu"),
                pathlib.Path("out/a"))
            second = buchar._compile_command(
                "hardcoded", pathlib.Path("case-b/main.bu"),
                pathlib.Path("out/b"))
            heap_probe = buchar._compile_command(
                "hardcoded", pathlib.Path("case-b/main.bu"),
                pathlib.Path("out/heap"), heaptrc=True)
            fault_probe = buchar._compile_command(
                "hardcoded", pathlib.Path("case-b/main.bu"),
                pathlib.Path("out/fault"), fault_alloc=0)

        caches = {
            self._option(command, "--unit-cache-dir")
            for command in (first, second, heap_probe, fault_probe)
        }
        self.assertEqual(1, len(caches))
        self.assertIn("--heaptrc", heap_probe)
        self.assertEqual("0", self._option(fault_probe, "--fault-alloc"))

    def test_different_compiler_builds_get_different_scratch_caches(self):
        with mock.patch.object(buchar, "find_bucle",
                               return_value="build/dev/bucle.exe"):
            dev = buchar._compile_command(
                "hardcoded", pathlib.Path("case/main.bu"),
                pathlib.Path("out/dev"))
        with mock.patch.object(buchar, "find_bucle",
                               return_value="build/stable/bucle.exe"):
            stable = buchar._compile_command(
                "hardcoded", pathlib.Path("case/main.bu"),
                pathlib.Path("out/stable"))

        self.assertNotEqual(
            self._option(dev, "--unit-cache-dir"),
            self._option(stable, "--unit-cache-dir"),
        )

    def _jit_case(self, root, marker=None):
        """A one-case tree ready for `_run_mode(..., execution="jit")`."""
        cases_root = root / "cases"
        case_path = cases_root / "sample"
        case_path.mkdir(parents=True)
        (case_path / "main.bu").write_text("print(1);\n", encoding="utf-8")
        if marker is not None:
            (case_path / marker).touch()
        return cases_root, CaseSpec("buchar", "compile", "sample", case_path)

    def test_a_timed_out_jit_run_names_itself_in_the_heap_lane(self):
        # BUCLE/JIT-HEAP-PARALLEL. The probe is guarded on a normal exit, so a
        # run that timed out left the marker's untouched result to be reported
        # as `heap balance was not observed` with nothing after the colon.
        with tempfile.TemporaryDirectory() as directory:
            root = pathlib.Path(directory)
            cases_root, case = self._jit_case(root, marker=heap.MARKER)
            calls = []

            def run_process(command, **kwargs):
                calls.append(command)
                if len(calls) == 1:      # the `--emit exe` compile
                    return subprocess.CompletedProcess(command, 0, "", "")
                raise subprocess.TimeoutExpired(command, kwargs["timeout"])

            with (mock.patch.object(buchar, "CASES_ROOT", cases_root),
                  mock.patch.object(buchar, "TMP_ROOT", root / "output"),
                  mock.patch.object(buchar, "find_bucle", return_value="bucle"),
                  mock.patch.object(buchar, "run_process",
                                    side_effect=run_process)):
                result = buchar._run_mode(case, "hardcoded", execution="jit")

            details = []
            self.assertTrue(result.timed_out)
            self.assertFalse(
                heap.validate(result.heap_balance, "hardcoded", details))
            self.assertIn("the case's own execution timed out", details[0])
            self.assertIn(f"{buchar.JIT_TIMEOUT}s", details[0])
            # Only the compile and the run; no probe was attempted.
            self.assertEqual(2, len(calls))

    def test_each_lane_is_timed_against_the_work_it_actually_runs(self):
        # `bucle run` compiles, generates code and executes in one process;
        # `--emit exe` leaves its compile untimed and bounds `main.exe` alone.
        with tempfile.TemporaryDirectory() as directory:
            root = pathlib.Path(directory)
            cases_root, case = self._jit_case(root, marker=heap.MARKER)
            output_root = root / "output"
            budgets = []

            def run_process(command, **kwargs):
                if "timeout" in kwargs:
                    budgets.append(kwargs["timeout"])
                if "--emit" in command:
                    directory = pathlib.Path(command[command.index("--output-dir") + 1])
                    directory.mkdir(parents=True, exist_ok=True)
                    (directory / "main.exe").touch()
                return subprocess.CompletedProcess(
                    command, 0, "HEAPTRC-CENSUS: allocs=1 frees=1 live=0\n", "")

            def measure(execution):
                budgets.clear()
                with (mock.patch.object(buchar, "CASES_ROOT", cases_root),
                      mock.patch.object(buchar, "TMP_ROOT", output_root),
                      mock.patch.object(buchar, "find_bucle",
                                        return_value="bucle"),
                      mock.patch.object(buchar, "run_process",
                                        side_effect=run_process),
                      mock.patch.object(heap, "run_process",
                                        side_effect=run_process)):
                    buchar._run_mode(case, "hardcoded", execution=execution)
                return list(budgets)

            # The ordinary run and the probe, in that order, in each lane.
            self.assertEqual([buchar.JIT_TIMEOUT] * 2, measure("jit"))
            self.assertEqual([buchar.EXE_TIMEOUT] * 2, measure("exe"))
            self.assertGreater(buchar.JIT_TIMEOUT, buchar.EXE_TIMEOUT)

    def test_jit_output_loses_only_the_compile_stdout_it_repeats(self):
        # BUCHAR/1-98. `bucle run` repeats a `@log` line on stdout and a
        # warning on stderr, as `--emit exe` does; cutting one stdout line per
        # line of the whole emitted log lost a real output line per warning.
        with tempfile.TemporaryDirectory() as directory:
            root = pathlib.Path(directory)
            cases_root, case = self._jit_case(root)
            log = "logged at compile time\n"
            warning = "BUCHAR warning: a warning\n"

            def run_process(command, **kwargs):
                if "--emit" in command:
                    return subprocess.CompletedProcess(
                        command, 0, log + "wrote main.exe\n", warning)
                return subprocess.CompletedProcess(
                    command, 0, log + "first\nsecond\n", warning)

            with (mock.patch.object(buchar, "CASES_ROOT", cases_root),
                  mock.patch.object(buchar, "TMP_ROOT", root / "output"),
                  mock.patch.object(buchar, "find_bucle", return_value="bucle"),
                  mock.patch.object(buchar, "run_process",
                                    side_effect=run_process)):
                result = buchar._run_mode(case, "hardcoded", execution="jit")

            self.assertEqual(log + warning, result.emitted_log)
            self.assertEqual("first\nsecond\n", result.program_output)

    def test_exe_only_case_is_skipped_for_jit(self):
        case = CaseSpec(
            "buchar", "compile", "sample", pathlib.Path("sample"),
            exe_only=True,
        )
        with mock.patch.object(buchar, "_run_mode") as run_mode:
            result = buchar.run_case(CaseRun(case, ("hardcoded",), execution="jit"))

        run_mode.assert_not_called()
        self.assertTrue(result.skipped)
        self.assertFalse(result.passed)
        self.assertIn("exe-only", result.summary)


if __name__ == "__main__":
    unittest.main()
