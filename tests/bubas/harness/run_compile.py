#!/usr/bin/env python3
# SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
# SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception

import argparse
import subprocess
import sys
from pathlib import Path


ROOT = Path(__file__).resolve().parents[3]
RUNNER = ROOT / "tests" / "harness" / "python" / "test.py"


def main() -> int:
    parser = argparse.ArgumentParser(description="Compatibility wrapper for BUBAS compile parity checks.")
    parser.add_argument("pattern", nargs="?")
    parser.add_argument("--write-golden", action="store_true")
    args = parser.parse_args()

    cmd = [sys.executable, str(RUNNER), "bubas", "compile"]
    if args.write_golden:
        cmd.append("--update")
    if args.pattern:
        cmd += ["--filter", args.pattern]
    return subprocess.run(cmd, cwd=ROOT).returncode


if __name__ == "__main__":
    sys.exit(main())
