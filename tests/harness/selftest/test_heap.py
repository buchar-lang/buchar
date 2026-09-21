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
from bucle_harness.model import CaseSpec


def _completed(command, returncode=0, stdout=""):
    return subprocess.CompletedProcess(command, returncode, stdout, "")


def _census(allocs=2, frees=2, live=0):
    """The line every --heaptrc report now opens with (BUCLE/HARN-10)."""
    return f"HEAPTRC-CENSUS: allocs={allocs} frees={frees} live={live}\n"


class HeapProbeTests(unittest.TestCase):
    def test_balanced_program_is_observed_without_a_leak(self):
        with mock.patch.object(heap, "run_process",
                               return_value=_completed(["main.exe"], 0,
                                                       "7\n" + _census())):
            result = heap.probe(["main.exe"])

        self.assertTrue(result.observed)
        self.assertEqual("", result.findings)
        self.assertEqual(2, result.allocs)
        self.assertTrue(heap.validate(result, "hardcoded", []))

    def test_leak_report_fails_the_case_and_is_quoted(self):
        report = (_census(2, 0, 2) + f"7\n{heap.LEAK_PREFIX} 2 block(s) still "
                  f"allocated at exit (allocs=2, frees=0)\n")
        with mock.patch.object(heap, "run_process",
                               return_value=_completed(["main.exe"], 0, report)):
            result = heap.probe(["main.exe"])

        details = []
        self.assertFalse(heap.validate(result, "hardcoded", details))
        self.assertIn("heap finding", details[0])
        self.assertIn("allocs=2, frees=0", details[1])

    def test_an_over_release_fails_a_case_whose_balance_is_clean(self):
        # BUCLE/HARN-6. The whole point: allocs == frees, the program printed
        # what it was supposed to print, and it exited 0. Before the runtime
        # reported this line there was nothing here for the lane to see.
        report = (_census(3, 3) + "7\nHEAPTRC: over-release: 1 release(s) of "
                  "an ARC block that was already freed\n")
        with mock.patch.object(heap, "run_process",
                               return_value=_completed(["main.exe"], 0, report)):
            result = heap.probe(["main.exe"])

        details = []
        self.assertTrue(result.observed)
        self.assertFalse(heap.validate(result, "hardcoded", details))
        self.assertIn("heap finding", details[0])
        self.assertIn("over-release", details[1])

    def test_both_findings_are_reported_together(self):
        report = (_census(3, 3, 1)
                  + f"HEAPTRC: over-release: 2 release(s) of an ARC block that "
                  f"was already freed\n{heap.LEAK_PREFIX} 1 block(s) still "
                  f"allocated at exit (allocs=3, frees=3)\n")
        with mock.patch.object(heap, "run_process",
                               return_value=_completed(["main.exe"], 0, report)):
            result = heap.probe(["main.exe"])

        details = []
        self.assertFalse(heap.validate(result, "hardcoded", details))
        self.assertIn("over-release", details[1])
        self.assertIn("memory leak", details[1])

    def test_a_finding_this_harness_does_not_know_still_fails(self):
        # The lane matches the prefix rather than a menu of known lines, so a
        # future runtime finding fails the case instead of passing quietly.
        report = _census() + "7\nHEAPTRC: something nobody has written yet: 4\n"
        with mock.patch.object(heap, "run_process",
                               return_value=_completed(["main.exe"], 0, report)):
            result = heap.probe(["main.exe"])

        self.assertFalse(heap.validate(result, "hardcoded", []))

    def test_ordinary_program_output_is_not_mistaken_for_a_finding(self):
        report = ("HEAPTRC is a diagnostic\n  HEAPTRC: indented, not a line\n"
                  + _census())
        with mock.patch.object(heap, "run_process",
                               return_value=_completed(["main.exe"], 0, report)):
            result = heap.probe(["main.exe"])

        self.assertEqual("", result.findings)
        self.assertTrue(heap.validate(result, "hardcoded", []))

    def test_a_case_that_allocates_nothing_is_a_vacuous_marker(self):
        # BUCLE/HARN-10. The whole hole: this program is balanced, exited 0 and
        # reported nothing, and the marker on it proves nothing whatsoever.
        with mock.patch.object(heap, "run_process",
                               return_value=_completed(
                                   ["main.exe"], 0, "7\n" + _census(0, 0, 0))):
            result = heap.probe(["main.exe"])

        details = []
        self.assertTrue(result.observed)
        self.assertEqual("", result.findings)
        self.assertEqual(0, result.allocs)
        self.assertFalse(heap.validate(result, "hardcoded", details))
        self.assertIn("proves nothing", details[0])

    def test_a_missing_census_is_a_report_that_did_not_run(self):
        # Observation used to be inferred from exit 0; it is read now.
        with mock.patch.object(heap, "run_process",
                               return_value=_completed(["main.exe"], 0, "7\n")):
            result = heap.probe(["main.exe"])

        details = []
        self.assertIsNone(result.allocs)
        self.assertFalse(heap.validate(result, "hardcoded", details))
        self.assertIn("no --heaptrc census", details[0])

    def test_a_finding_outranks_a_missing_census(self):
        # A leaking case must be told it leaks, whatever else its output lacked.
        report = f"{heap.LEAK_PREFIX} 2 block(s) still allocated at exit\n"
        with mock.patch.object(heap, "run_process",
                               return_value=_completed(["main.exe"], 0, report)):
            result = heap.probe(["main.exe"])

        details = []
        self.assertFalse(heap.validate(result, "hardcoded", details))
        self.assertIn("heap finding", details[0])

    def test_failed_heaptrc_compilation_is_not_a_silent_pass(self):
        with mock.patch.object(heap, "run_process",
                               return_value=_completed(["bucle"], 9, "boom")):
            result = heap.probe(["main.exe"], compile_command=["bucle"])

        details = []
        self.assertFalse(result.observed)
        self.assertFalse(heap.validate(result, "hardcoded", details))
        self.assertIn("--heaptrc compilation failed", details[0])

    def test_a_case_that_never_ran_reports_the_marker_contract(self):
        details = []
        self.assertFalse(
            heap.validate(heap.HeapResult(requested=True), "hardcoded", details))
        self.assertIn(heap.MARKER, details[0])


class UnprobedTests(unittest.TestCase):
    """BUCLE/JIT-HEAP-PARALLEL: the arm that used to name nothing."""

    def test_a_timed_out_run_names_the_run_and_its_budget(self):
        result = heap.not_probed(timed_out=True, runtime_rc=None, output="",
                                 timeout=30)

        details = []
        self.assertFalse(result.observed)
        self.assertFalse(heap.validate(result, "hardcoded", details))
        # The finding is the case's own run, not a probe that never started.
        self.assertIn("the case's own execution timed out", details[0])
        self.assertIn("30s", details[0])
        self.assertNotIn("--heaptrc", details[0])

    def test_a_failed_run_names_its_status_and_its_output(self):
        result = heap.not_probed(timed_out=False, runtime_rc=3,
                                 output="runtime error: boom\n", timeout=5)

        details = []
        self.assertFalse(heap.validate(result, "hardcoded", details))
        self.assertIn("exited 3", details[0])
        self.assertIn("runtime error: boom", details[0])
        # The standing marker contract survives inside the richer message.
        self.assertIn(heap.MARKER, details[0])

    def test_it_never_reports_a_diagnostic_free_failure(self):
        # The whole defect: an empty diagnostic left validate() falling back to
        # a sentence that named neither the case nor what went wrong.
        for timed_out, rc in ((True, None), (False, 1), (False, -1)):
            with self.subTest(timed_out=timed_out, runtime_rc=rc):
                result = heap.not_probed(timed_out=timed_out, runtime_rc=rc,
                                         output="", timeout=5)
                self.assertTrue(result.requested)
                self.assertNotEqual("", result.diagnostic)

    def test_an_unmarked_case_is_not_checked(self):
        self.assertTrue(heap.validate(heap.HeapResult(), "hardcoded", []))


class HeapMarkerTests(unittest.TestCase):
    def test_commands_carry_the_flag_only_when_the_probe_asks(self):
        with mock.patch.object(buchar, "find_bucle", return_value="bucle"):
            plain = buchar._compile_command("hardcoded", pathlib.Path("main.bu"),
                                            pathlib.Path("out"))
            probed = buchar._compile_command("hardcoded", pathlib.Path("main.bu"),
                                             pathlib.Path("out"), heaptrc=True)
            jit = buchar._jit_command("hardcoded", pathlib.Path("main.bu"),
                                      heaptrc=True)

        self.assertNotIn("--heaptrc", plain)
        self.assertIn("--heaptrc", probed)
        self.assertIn("--heaptrc", jit)
        # The source stays last, so the flag never lands after the positional.
        self.assertEqual("main.bu", pathlib.Path(probed[-1]).name)
        self.assertEqual("main.bu", pathlib.Path(jit[-1]).name)

    def test_an_unmarked_case_runs_no_probe(self):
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

        self.assertFalse(result.heap_balance.requested)
        self.assertEqual(2, len(calls))


if __name__ == "__main__":
    unittest.main()
