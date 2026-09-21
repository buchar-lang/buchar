#!/usr/bin/env python3
# SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
# SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception

"""Compatibility wrapper for BUBAS frontend checks and golden updates."""

import argparse
import pathlib
import subprocess
import sys


ROOT = pathlib.Path(__file__).resolve().parents[3]


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument("path_or_filter", nargs="?")
    parser.add_argument("--update", action="store_true")
    parser.add_argument("--write-missing", action="store_true")
    parser.add_argument("--force", action="store_true")
    args = parser.parse_args()
    command = [sys.executable, str(ROOT / "tests" / "harness" / "test.py"),
               "update" if args.update else "run", "bubas", "frontend"]
    if args.update:
        if args.path_or_filter:
            command += ["--case", pathlib.Path(args.path_or_filter).resolve().name]
        if args.write_missing:
            command.append("--write-missing")
        if args.force:
            command.append("--force")
    else:
        command += ["--strategy", "parity"]
        if args.path_or_filter:
            command += ["--filter", args.path_or_filter]
    return subprocess.run(command, cwd=ROOT).returncode


if __name__ == "__main__":
    sys.exit(main())
