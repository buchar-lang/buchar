"""Stable console reporting for structured harness results."""

from .model import RunSummary


def print_summary(summary: RunSummary, show_timings: bool) -> None:
    for result in summary.results:
        status = "OK" if result.passed else "FAIL"
        print(f"[{status:<4}] {result.case.name}{result.summary}")
        for detail in result.details:
            print(f"       {detail}")

    passed = sum(result.passed for result in summary.results)
    failed = len(summary.results) - passed
    if show_timings:
        timing_totals: dict[str, float] = {}
        operation_totals: dict[str, int] = {}
        for result in summary.results:
            for phase, seconds in result.timings.items():
                timing_totals[phase] = timing_totals.get(phase, 0.0) + seconds
            for phase, count in result.operations.items():
                operation_totals[phase] = operation_totals.get(phase, 0) + count
        print("\nTiming diagnostics")
        print("| Phase | Operations | Seconds |")
        print("|---|---:|---:|")
        for phase, seconds in timing_totals.items():
            print(f"| {phase} | {operation_totals.get(phase, 0)} | {seconds:.3f} |")
        print(f"| wall-clock total | - | {summary.elapsed:.3f} |")

    suffix = " (stopped early)" if summary.stopped_early else ""
    print(f"\n{'OK' if failed == 0 else 'FAIL'} ({passed} passed, {failed} failed){suffix}")
