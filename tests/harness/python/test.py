#!/usr/bin/env python3
# SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
# SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception

"""Compatibility wrapper for the unified language-test control panel."""

import argparse
import pathlib
import subprocess
import sys


ROOT = pathlib.Path(__file__).resolve().parents[3]
CONTROL_PANEL = ROOT / "tests" / "harness" / "test.py"


def main() -> int:
    parser = argparse.ArgumentParser(
        description="Compatibility entry point; prefer tests/harness/test.py."
    )
    parser.add_argument("language", choices=("pascalli", "bubas"))
    parser.add_argument("suite", choices=("frontend", "sem", "compile", "all"))
    parser.add_argument("--update", action="store_true")
    parser.add_argument("--write-missing", action="store_true")
    parser.add_argument("--force", action="store_true")
    parser.add_argument("--filter")
    parser.add_argument("--path")
    args = parser.parse_args()

    suite = "compile" if args.suite == "sem" else args.suite
    suites = ("frontend", "compile") if suite == "all" else (suite,)
    ok = True
    for selected_suite in suites:
        command = [sys.executable, str(CONTROL_PANEL),
                   "update" if args.update else "run",
                   args.language, selected_suite]
        if args.update:
            if args.write_missing:
                command.append("--write-missing")
            if args.force:
                command.append("--force")
            if args.path:
                command += ["--case", pathlib.Path(args.path).resolve().name]
        else:
            command += ["--strategy", "parity"]
            if args.filter:
                command += ["--filter", args.filter]
        if args.language == "pascalli" and selected_suite == "compile":
            command.append("--deep")
        ok = subprocess.run(command, cwd=ROOT).returncode == 0 and ok
    return 0 if ok else 1


if __name__ == "__main__":
    sys.exit(main())
