#!/usr/bin/env python3
# SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
# SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception

"""Compatibility wrapper for the unified BUCHAR compile harness."""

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
    parser.add_argument("pattern", nargs="?", help="case-name fragment")
    parser.add_argument("--write-golden", action="store_true")
    parser.add_argument("--timings", action="store_true")
    args = parser.parse_args()

    command = [sys.executable, str(CONTROL_PANEL),
               "update" if args.write_golden else "run",
               "buchar", "compile"]
    if args.write_golden:
        command.append("--force")
    else:
        command += ["--strategy", "parity"]
    if args.pattern:
        command += ["--filter", args.pattern]
    if args.timings:
        command.append("--timings")
    return subprocess.run(command, cwd=ROOT).returncode


if __name__ == "__main__":
    sys.exit(main())
