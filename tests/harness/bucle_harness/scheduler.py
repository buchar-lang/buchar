"""Deterministic parallel scheduler with exclusive-case support."""

from concurrent.futures import FIRST_COMPLETED, Future, ThreadPoolExecutor, wait
import os
import pathlib
import time
from typing import Callable

from .model import CaseResult, CaseRun, RunSummary


CaseRunner = Callable[[CaseRun], CaseResult]


def resolve_jobs(value: str) -> int:
    if value == "auto":
        return max(1, min(os.cpu_count() or 1, 8))
    jobs = int(value)
    if jobs < 1:
        raise ValueError("--jobs must be 'auto' or a positive integer")
    return jobs


def _result_or_failure(future: Future[CaseResult], case_run: CaseRun) -> CaseResult:
    try:
        return future.result()
    except Exception as exc:  # A harness defect must be reported as a case failure.
        return CaseResult(case_run.case, False, " (harness exception)",
                          [f"{type(exc).__name__}: {exc}"])


def _run_parallel(runs: list[CaseRun], runner: CaseRunner, jobs: int,
                  fail_fast: bool) -> tuple[dict[pathlib.Path, CaseResult], bool]:
    results: dict[pathlib.Path, CaseResult] = {}
    stopped = False
    iterator = iter(runs)

    with ThreadPoolExecutor(max_workers=jobs) as executor:
        pending: dict[Future[CaseResult], CaseRun] = {}

        def submit_next() -> bool:
            try:
                case_run = next(iterator)
            except StopIteration:
                return False
            pending[executor.submit(runner, case_run)] = case_run
            return True

        for _ in range(min(jobs, len(runs))):
            submit_next()

        while pending:
            completed, _ = wait(pending, return_when=FIRST_COMPLETED)
            for future in completed:
                case_run = pending.pop(future)
                result = _result_or_failure(future, case_run)
                results[case_run.case.path] = result
                if fail_fast and not (result.passed or result.skipped):
                    stopped = True
                if not stopped:
                    submit_next()
            if stopped:
                for future in pending:
                    future.cancel()
                for future, case_run in list(pending.items()):
                    if not future.cancelled():
                        results[case_run.case.path] = _result_or_failure(future, case_run)
                pending.clear()
    return results, stopped


def run_cases(runs: list[CaseRun], runner: CaseRunner, jobs: int,
              fail_fast: bool) -> RunSummary:
    started = time.perf_counter()
    ordinary = [case_run for case_run in runs if not case_run.case.exclusive]
    exclusive = [case_run for case_run in runs if case_run.case.exclusive]

    collected, stopped = _run_parallel(ordinary, runner, jobs, fail_fast)
    if not stopped:
        for case_run in exclusive:
            result = runner(case_run)
            collected[case_run.case.path] = result
            if fail_fast and not (result.passed or result.skipped):
                stopped = True
                break

    ordered = [collected[case_run.case.path] for case_run in runs
               if case_run.case.path in collected]
    return RunSummary(ordered, time.perf_counter() - started, stopped)
