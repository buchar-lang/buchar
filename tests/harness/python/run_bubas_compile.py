#!/usr/bin/env python3
# SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
# SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception

"""Compatibility wrapper for BUBAS compile checks and golden updates."""

import argparse
import pathlib
import subprocess
import sys


ROOT = pathlib.Path(__file__).resolve().parents[3]


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument("pattern", nargs="?")
    parser.add_argument("--write-golden", action="store_true")
    args = parser.parse_args()
    command = [sys.executable, str(ROOT / "tests" / "harness" / "test.py"),
               "update" if args.write_golden else "run", "bubas", "compile"]
    if args.write_golden:
        command.append("--force")
    else:
        command += ["--strategy", "parity"]
    if args.pattern:
        command += ["--filter", args.pattern]
    return subprocess.run(command, cwd=ROOT).returncode


if __name__ == "__main__":
    sys.exit(main())
