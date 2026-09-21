#!/usr/bin/env python3
# SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
# SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception

"""Compatibility wrapper for PASCALLI compile golden updates."""

import argparse
import pathlib
import subprocess
import sys


ROOT = pathlib.Path(__file__).resolve().parents[3]


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument("path", nargs="?")
    parser.add_argument("--write-missing", action="store_true")
    parser.add_argument("--force", action="store_true")
    args = parser.parse_args()
    command = [sys.executable, str(ROOT / "tests" / "harness" / "test.py"),
               "update", "pascalli", "compile", "--deep"]
    if args.path:
        command += ["--case", pathlib.Path(args.path).resolve().name]
    if args.write_missing:
        command.append("--write-missing")
    if args.force:
        command.append("--force")
    return subprocess.run(command, cwd=ROOT).returncode


if __name__ == "__main__":
    sys.exit(main())
