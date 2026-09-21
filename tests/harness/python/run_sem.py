#!/usr/bin/env python3
# SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
# SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception

"""Compatibility wrapper for PASCALLI compile checks."""

import pathlib
import subprocess
import sys


ROOT = pathlib.Path(__file__).resolve().parents[3]


if __name__ == "__main__":
    command = [sys.executable, str(ROOT / "tests" / "harness" / "test.py"),
               "run", "pascalli", "compile", "--strategy", "parity", "--deep"]
    if len(sys.argv) > 1:
        command += ["--filter", sys.argv[1]]
    sys.exit(subprocess.run(command, cwd=ROOT).returncode)
