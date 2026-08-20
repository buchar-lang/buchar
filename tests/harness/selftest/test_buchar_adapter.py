#!/usr/bin/env python3

import pathlib
import subprocess
import sys
import tempfile
import unittest
from unittest import mock


HARNESS_ROOT = pathlib.Path(__file__).resolve().parents[1]
sys.path.insert(0, str(HARNESS_ROOT))

from bucle_harness.languages import buchar
from bucle_harness.model import CaseRun, CaseSpec


class BucharAdapterTests(unittest.TestCase):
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
            self.assertNotIn("cwd", calls[0][1])
            self.assertEqual(output_dir, calls[1][1]["cwd"])
            self.assertEqual(
                b"fixture",
                (output_dir / buchar.FIXTURES_DIR / "input.bin").read_bytes(),
            )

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
