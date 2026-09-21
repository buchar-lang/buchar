#!/usr/bin/env python3
# SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
# SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception

import contextlib
import io
import pathlib
import sys
import unittest
from unittest import mock


HARNESS_ROOT = pathlib.Path(__file__).resolve().parents[1]
sys.path.insert(0, str(HARNESS_ROOT))

from bucle_harness.cli import build_parser, run_command
from bucle_harness.model import CaseResult, CaseSpec


class FakeAdapter:
    cases_root = pathlib.Path("cases")

    def __init__(self, outcomes: list[bool]):
        self.outcomes = iter(outcomes)
        self.runs = 0
        self.case = CaseSpec("buchar", "compile", "sample",
                             self.cases_root / "sample")

    def discover_cases(self, exact_cases: list[str], filters: list[str]):
        del exact_cases, filters
        return [self.case]

    def run_case(self, case_run):
        self.runs += 1
        passed = next(self.outcomes)
        return CaseResult(case_run.case, passed, " (fake)")


class CliTests(unittest.TestCase):
    def parse_run(self, *extra: str):
        return build_parser().parse_args([
            "run", "buchar", "compile", "--strategy", "hardcoded", *extra
        ])

    def test_stress_level_defaults_to_one(self):
        self.assertEqual(1, self.parse_run().stress_level)

    def test_progress_is_available_to_every_command(self):
        commands = (
            ["run", "buchar", "compile", "--show-progress"],
            ["update", "buchar", "compile", "--show-progress"],
            ["diagnose", "--show-progress"],
            ["idempotence", "--show-progress"],
        )
        for command in commands:
            with self.subTest(command=command[0]):
                self.assertTrue(build_parser().parse_args(command).show_progress)

    def test_stress_level_must_be_positive(self):
        with contextlib.redirect_stderr(io.StringIO()):
            with self.assertRaises(SystemExit):
                self.parse_run("--stress-level", "0")

    def test_stress_level_repeats_complete_run(self):
        adapter = FakeAdapter([True, True, True])
        output = io.StringIO()
        with mock.patch("bucle_harness.cli._suite_adapter",
                        return_value=adapter):
            with contextlib.redirect_stdout(output):
                result = run_command(self.parse_run("--stress-level", "3"))

        self.assertEqual(0, result)
        self.assertEqual(3, adapter.runs)
        self.assertIn("Stress iteration 2/3", output.getvalue())
        self.assertIn("OK stress (3 passed, 0 failed, 3/3 iterations completed)",
                      output.getvalue())

    def test_progress_reports_the_completed_case(self):
        adapter = FakeAdapter([True])
        output = io.StringIO()
        with mock.patch("bucle_harness.cli._suite_adapter",
                        return_value=adapter):
            with contextlib.redirect_stdout(output):
                result = run_command(self.parse_run("--show-progress"))

        self.assertEqual(0, result)
        self.assertIn("[########################] 1/1 100%", output.getvalue())
        self.assertIn("active 0 | complete", output.getvalue())
        self.assertIn("remaining 00:00:00", output.getvalue())

    def test_stress_fail_fast_stops_after_failed_iteration(self):
        adapter = FakeAdapter([True, False, True])
        output = io.StringIO()
        with mock.patch("bucle_harness.cli._suite_adapter",
                        return_value=adapter):
            with contextlib.redirect_stdout(output):
                result = run_command(self.parse_run(
                    "--stress-level", "3", "--fail-fast"))

        self.assertEqual(1, result)
        self.assertEqual(2, adapter.runs)
        self.assertIn("FAIL stress (1 passed, 1 failed, 2/3 iterations completed) "
                      "(stopped early)", output.getvalue())


if __name__ == "__main__":
    unittest.main()
