# SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
# SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception

"""Compatibility bridge to harnesses not yet migrated to the shared runner."""

import pathlib
import subprocess
import sys

from .progress import ProgressDisplay


ROOT = pathlib.Path(__file__).resolve().parents[3]
OLD_HARNESS = ROOT / "tests" / "harness" / "python"


def run_language_suite(language: str, suite: str, case_filter: str | None) -> int:
    if language == "buchar":
        command = [sys.executable, str(ROOT / "tests" / "buchar" / "harness"
                                      / "run_compile.py")]
        if suite not in ("compile", "all"):
            print(f"BUCHAR has no '{suite}' suite yet.", file=sys.stderr)
            return 2
        if case_filter:
            command.append(case_filter)
    else:
        legacy_suite = "sem" if language == "pascalli" and suite == "compile" else suite
        command = [sys.executable, str(OLD_HARNESS / "test.py"), language,
                   legacy_suite]
        if case_filter:
            command += ["--filter", case_filter]
    return subprocess.run(command, cwd=ROOT).returncode


def run_idempotence(languages: list[str], show_progress: bool = False) -> int:
    command = [sys.executable, str(OLD_HARNESS / "check_regen_idempotence.py")]
    for language in languages:
        command += ["--language", language]
    if not show_progress:
        return subprocess.run(command, cwd=ROOT).returncode

    with ProgressDisplay(1) as progress:
        progress.start("idempotence", "regeneration idempotence")
        completed = subprocess.run(command, cwd=ROOT, capture_output=True,
                                   text=True)
        progress.finish("idempotence")
    sys.stdout.write(completed.stdout)
    sys.stderr.write(completed.stderr)
    return completed.returncode


def run_diagnostics(suites: list[str]) -> int:
    command = [sys.executable, str(OLD_HARNESS / "diagnose_timings.py")]
    for suite in suites:
        command += ["--suite", suite]
    return subprocess.run(command, cwd=ROOT).returncode
