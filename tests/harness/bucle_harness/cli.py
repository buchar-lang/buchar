# SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
# SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception

"""Command-line interface for the unified test control panel."""

import argparse
import copy
import os
import sys

from bucle_locator import PRESETS, resolve_or_exit

from .commands.diagnose import SUITES as DIAGNOSTIC_SUITES, run as run_diagnostics
from .legacy import run_idempotence
from .model import CaseRun, RunSummary
from .progress import ProgressDisplay
from .reporting import print_summary
from .scheduler import CaseRunner, resolve_jobs, run_cases


LANGUAGES = ("pascalli", "bubas", "buchar")
SUITES = ("frontend", "compile", "all")


def _positive_int(value: str) -> int:
    try:
        parsed = int(value)
    except ValueError as exc:
        raise argparse.ArgumentTypeError("must be a positive integer") from exc
    if parsed < 1:
        raise argparse.ArgumentTypeError("must be a positive integer")
    return parsed


def _add_build_option(parser: argparse.ArgumentParser) -> None:
    """Which release tree's bucle executable this invocation tests.

    Building a preset does not select it: the choice is made here, once, and
    published to every child process as BUCLE.
    """
    parser.add_argument(
        "--build", choices=PRESETS, default=None,
        help="release tree to test: 'dev' (out/build/llvm-mingw-release-dev-win)"
             " or 'stable' (...-stable-win). Required when both are built.")


def _add_progress_option(parser: argparse.ArgumentParser) -> None:
    parser.add_argument(
        "--show-progress", action="store_true",
        help="show a live progress bar, current test, elapsed time, and ETA")


def build_parser() -> argparse.ArgumentParser:
    parser = argparse.ArgumentParser(
        description="Unified control panel for BUCLE language tests."
    )
    commands = parser.add_subparsers(dest="command", required=True)

    run = commands.add_parser("run", help="run language test suites")
    run.add_argument("language", choices=(*LANGUAGES, "all"))
    run.add_argument("suite", choices=SUITES)
    run.add_argument("--strategy", choices=("parity", "hardcoded", "dynamic",
                                              "campaign"), default="parity")
    run.add_argument("--case", action="append", default=[],
                     help="exact case name or suite-relative path; repeatable")
    run.add_argument("--filter", action="append", default=[],
                     help="case-path substring; repeatable")
    run.add_argument("--parity-case", action="append", default=[],
                     help="exact parity case for campaign strategy; repeatable")
    run.add_argument("--jobs", default="1",
                     help="parallel case jobs: positive integer or 'auto'")
    run.add_argument("--fail-fast", action="store_true")
    run.add_argument("--timings", action="store_true")
    run.add_argument("--deep", action="store_true",
                     help="also compare semantic, BIR, and LLVM artifacts")
    run.add_argument("--execution", choices=("exe", "jit"), default="exe",
                     help="execute programs as emitted executables or through "
                          "'bucle run' ORC/LLJIT (default: exe)")
    run.add_argument("--lto", choices=("thin", "full"), default=None,
                     help="build and run every program with --lto=<mode> "
                          "against the existing goldens; the heap-balance and "
                          "allocation-fault lanes do not run, because --lto "
                          "rejects their diagnostic flags (BUCLE/RUNTIME-14)")
    run.add_argument("--stress-level", type=_positive_int, default=1, metavar="N",
                     help="repeat the complete selected run sequentially N times")
    _add_progress_option(run)
    _add_build_option(run)

    update = commands.add_parser("update", help="update language golden files")
    update.add_argument("language", choices=LANGUAGES)
    update.add_argument("suite", choices=("frontend", "compile"))
    update.add_argument("--case", action="append", default=[],
                        help="exact case name or suite-relative path; repeatable")
    update.add_argument("--filter", action="append", default=[],
                        help="case-path substring; repeatable")
    update.add_argument("--write-missing", action="store_true",
                        help="create missing golden files")
    update.add_argument("--force", action="store_true",
                        help="overwrite existing golden files")
    update.add_argument("--jobs", default="1",
                        help="parallel case jobs: positive integer or 'auto'")
    update.add_argument("--fail-fast", action="store_true")
    update.add_argument("--timings", action="store_true")
    update.add_argument("--deep", action="store_true",
                        help="also update semantic, BIR, and LLVM goldens")
    _add_progress_option(update)
    _add_build_option(update)

    diagnose = commands.add_parser("diagnose", help="measure test harness time")
    diagnose.add_argument(
        "suite",
        nargs="*",
        choices=tuple(DIAGNOSTIC_SUITES),
    )
    _add_progress_option(diagnose)
    _add_build_option(diagnose)

    idempotence = commands.add_parser(
        "idempotence", help="check generation idempotence and Dev/Stable parity"
    )
    idempotence.add_argument(
        "--language", action="append", choices=LANGUAGES, dest="languages"
    )
    _add_progress_option(idempotence)
    _add_build_option(idempotence)
    return parser


def run_command(args: argparse.Namespace) -> int:
    if args.language == "all" and (args.case or args.filter or args.parity_case):
        print("Case selection requires one language; run each selected language "
              "explicitly.", file=sys.stderr)
        return 2

    languages = LANGUAGES if args.language == "all" else (args.language,)
    ok = True
    completed_iterations = 0
    passed_iterations = 0
    for iteration in range(1, args.stress_level + 1):
        if args.stress_level > 1:
            print(f"\n--- Stress iteration {iteration}/{args.stress_level} ---")
        iteration_ok = True
        for language in languages:
            suites = (("frontend", "compile")
                      if args.suite == "all" else (args.suite,))
            for suite in suites:
                adapter = _suite_adapter(language, suite)
                if adapter is None:
                    continue
                suite_args = copy.copy(args)
                suite_args.language = language
                suite_args.suite = suite
                result = run_migrated(suite_args, adapter)
                iteration_ok = result == 0 and iteration_ok
        completed_iterations += 1
        if iteration_ok:
            passed_iterations += 1
        ok = iteration_ok and ok
        if args.fail_fast and not iteration_ok:
            break

    if args.stress_level > 1:
        failed_iterations = completed_iterations - passed_iterations
        status = "OK" if ok and completed_iterations == args.stress_level else "FAIL"
        suffix = (" (stopped early)"
                  if completed_iterations < args.stress_level else "")
        print(f"\n{status} stress ({passed_iterations} passed, "
              f"{failed_iterations} failed, {completed_iterations}/"
              f"{args.stress_level} iterations completed){suffix}")
    return 0 if ok else 1


def _suite_adapter(language: str, suite: str):
    if suite == "frontend":
        if language == "buchar":
            from .languages.buchar_frontend import ADAPTER
        elif language == "bubas":
            from .languages.bubas_frontend import ADAPTER
        else:
            from .languages.pascalli_frontend import ADAPTER
        return ADAPTER
    if language == "buchar":
        from .languages.buchar import ADAPTER
    elif language == "bubas":
        from .languages.bubas import ADAPTER
    else:
        from .languages.pascalli import ADAPTER
    return ADAPTER


def _run_scheduled(runs: list[CaseRun], runner: CaseRunner, jobs: int,
                   fail_fast: bool, show_progress: bool) -> RunSummary:
    if show_progress:
        with ProgressDisplay(len(runs)) as progress:
            return run_cases(runs, runner, jobs, fail_fast, progress)
    return run_cases(runs, runner, jobs, fail_fast)


def run_migrated(args: argparse.Namespace, adapter) -> int:

    if args.strategy != "campaign" and args.parity_case:
        print("--parity-case requires --strategy campaign", file=sys.stderr)
        return 2
    if args.strategy == "campaign" and (args.case or args.filter):
        print("campaign strategy always runs the full hardcoded suite; use "
              "--parity-case to select its focused parity cases", file=sys.stderr)
        return 2
    if args.strategy == "campaign" and not args.parity_case:
        print("campaign strategy requires at least one --parity-case",
              file=sys.stderr)
        return 2

    exact_cases = [] if args.strategy == "campaign" else args.case
    filters = [] if args.strategy == "campaign" else args.filter
    cases = adapter.discover_cases(exact_cases, filters)
    if not cases:
        print(f"No {args.language.upper()} {args.suite} cases selected.",
              file=sys.stderr)
        return 1

    found = {case.name for case in cases}
    found.update(case.path.relative_to(adapter.cases_root).as_posix()
                 for case in cases)
    missing = sorted(set(exact_cases) - found)
    if missing:
        print(f"Unknown {args.language.upper()} cases: {', '.join(missing)}",
              file=sys.stderr)
        return 2

    parity_cases = set(args.parity_case)
    if args.strategy == "campaign":
        missing_parity = sorted(parity_cases - found)
        if missing_parity:
            print(f"Unknown {args.language.upper()} parity cases: "
                  f"{', '.join(missing_parity)}",
                  file=sys.stderr)
            return 2

    runs = []
    for case in cases:
        relative = case.path.relative_to(adapter.cases_root).as_posix()
        if args.strategy == "parity":
            modes = ("hardcoded", "dynamic")
        elif args.strategy == "hardcoded":
            modes = ("hardcoded",)
        elif args.strategy == "dynamic":
            modes = ("dynamic",)
        else:
            modes = (("hardcoded", "dynamic")
                     if case.name in parity_cases or relative in parity_cases
                     else ("hardcoded",))
        runs.append(CaseRun(case, modes, args.deep and args.suite == "compile",
                            args.execution,
                            args.lto if args.suite == "compile" else None))

    try:
        jobs = resolve_jobs(args.jobs)
    except ValueError as exc:
        print(str(exc), file=sys.stderr)
        return 2
    summary = _run_scheduled(runs, adapter.run_case, jobs, args.fail_fast,
                             args.show_progress)
    print_summary(summary, args.timings)
    return 0 if summary.passed else 1


def update_command(args: argparse.Namespace) -> int:
    if not args.write_missing and not args.force:
        print("update requires --write-missing or --force", file=sys.stderr)
        return 2
    adapter = _suite_adapter(args.language, args.suite)
    if adapter is None:
        print(f"{args.language.upper()} has no {args.suite} suite.",
              file=sys.stderr)
        return 2
    if not hasattr(adapter, "update_case"):
        print(f"{args.language.upper()} {args.suite} does not support updates.",
              file=sys.stderr)
        return 2
    cases = adapter.discover_cases(args.case, args.filter)
    if not cases:
        print(f"No {args.language.upper()} {args.suite} cases selected.",
              file=sys.stderr)
        return 1
    found = {case.name for case in cases}
    found.update(case.path.relative_to(adapter.cases_root).as_posix()
                 for case in cases)
    missing = sorted(set(args.case) - found)
    if missing:
        print(f"Unknown {args.language.upper()} cases: {', '.join(missing)}",
              file=sys.stderr)
        return 2
    try:
        jobs = resolve_jobs(args.jobs)
    except ValueError as exc:
        print(str(exc), file=sys.stderr)
        return 2
    runs = [CaseRun(case, ("hardcoded", "dynamic"), args.deep)
            for case in cases]

    def update_one(case_run: CaseRun):
        return adapter.update_case(case_run, args.write_missing, args.force)

    summary = _run_scheduled(runs, update_one, jobs, args.fail_fast,
                             args.show_progress)
    print_summary(summary, args.timings)
    return 0 if summary.passed else 1


def main(argv: list[str] | None = None) -> int:
    parser = build_parser()
    args = parser.parse_args(argv)

    # Resolve once, here, and pin every child process to the same executable.
    # Each subprocess hop - diagnose to run, idempotence to its checker - would
    # otherwise re-resolve on its own and could answer differently.
    os.environ["BUCLE"] = resolve_or_exit(getattr(args, "build", None),
                                          announce=True)

    if args.command == "run":
        return run_command(args)
    if args.command == "update":
        return update_command(args)
    if args.command == "diagnose":
        return run_diagnostics(args.suite, args.show_progress)
    if args.command == "idempotence":
        return run_idempotence(args.languages or list(LANGUAGES),
                               args.show_progress)
    parser.error(f"unknown command: {args.command}")
    return 2


if __name__ == "__main__":
    sys.exit(main())
