#!/usr/bin/env python3
# SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
# SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception

import pathlib
import sys
import threading
import time
import unittest


HARNESS_ROOT = pathlib.Path(__file__).resolve().parents[1]
sys.path.insert(0, str(HARNESS_ROOT))

from bucle_harness.model import CaseResult, CaseRun, CaseSpec
from bucle_harness.scheduler import resolve_jobs, run_cases


class SchedulerTests(unittest.TestCase):
    def make_run(self, name: str, *, exclusive: bool = False) -> CaseRun:
        case = CaseSpec("test", "compile", name, pathlib.Path(name), exclusive)
        return CaseRun(case, ("hardcoded",))

    def test_results_remain_in_discovery_order(self):
        runs = [self.make_run("slow"), self.make_run("fast")]

        def runner(case_run: CaseRun) -> CaseResult:
            if case_run.case.name == "slow":
                time.sleep(0.03)
            return CaseResult(case_run.case, True, "")

        summary = run_cases(runs, runner, jobs=2, fail_fast=False)
        self.assertEqual(["slow", "fast"],
                         [result.case.name for result in summary.results])

    def test_progress_tracks_started_and_completed_cases(self):
        runs = [self.make_run("one"), self.make_run("two")]
        events = []

        class ProgressRecorder:
            def start(self, key, label):
                events.append(("start", key, label))

            def finish(self, key):
                events.append(("finish", key))

            def abandon(self, key):
                events.append(("abandon", key))

        def runner(case_run: CaseRun) -> CaseResult:
            return CaseResult(case_run.case, True, "")

        run_cases(runs, runner, jobs=1, fail_fast=False,
                  progress=ProgressRecorder())

        self.assertEqual(
            [
                ("start", pathlib.Path("one"), "one"),
                ("finish", pathlib.Path("one")),
                ("start", pathlib.Path("two"), "two"),
                ("finish", pathlib.Path("two")),
            ],
            events,
        )

    def test_exclusive_case_never_overlaps_parallel_cases(self):
        runs = [self.make_run("ordinary-a"), self.make_run("exclusive", exclusive=True),
                self.make_run("ordinary-b")]
        active = 0
        overlap = False
        lock = threading.Lock()

        def runner(case_run: CaseRun) -> CaseResult:
            nonlocal active, overlap
            with lock:
                if case_run.case.exclusive and active:
                    overlap = True
                active += 1
            time.sleep(0.01)
            with lock:
                active -= 1
            return CaseResult(case_run.case, True, "")

        run_cases(runs, runner, jobs=2, fail_fast=False)
        self.assertFalse(overlap)

    def test_runner_exception_becomes_failure(self):
        run = self.make_run("broken")

        def runner(case_run: CaseRun) -> CaseResult:
            raise RuntimeError("boom")

        summary = run_cases([run], runner, jobs=1, fail_fast=False)
        self.assertFalse(summary.passed)
        self.assertIn("RuntimeError: boom", summary.results[0].details)

    def test_skipped_case_does_not_trigger_fail_fast(self):
        runs = [self.make_run("exe-only"), self.make_run("ordinary")]
        executed = []

        def runner(case_run: CaseRun) -> CaseResult:
            executed.append(case_run.case.name)
            if case_run.case.name == "exe-only":
                return CaseResult(case_run.case, False, "", skipped=True)
            return CaseResult(case_run.case, True, "")

        summary = run_cases(runs, runner, jobs=1, fail_fast=True)
        self.assertTrue(summary.passed)
        self.assertEqual(["exe-only", "ordinary"], executed)

    def test_job_validation(self):
        self.assertGreaterEqual(resolve_jobs("auto"), 1)
        self.assertEqual(3, resolve_jobs("3"))
        with self.assertRaises(ValueError):
            resolve_jobs("0")


if __name__ == "__main__":
    unittest.main()
