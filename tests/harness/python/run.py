#!/usr/bin/env python3
"""Compatibility wrapper for PASCALLI frontend checks."""

import pathlib
import subprocess
import sys


ROOT = pathlib.Path(__file__).resolve().parents[3]


if __name__ == "__main__":
    command = [sys.executable, str(ROOT / "tests" / "harness" / "test.py"),
               "run", "pascalli", "frontend", "--strategy", "parity"]
    if len(sys.argv) > 1:
        command += ["--filter", sys.argv[1]]
    sys.exit(subprocess.run(command, cwd=ROOT).returncode)
