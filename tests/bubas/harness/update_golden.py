#!/usr/bin/env python3
# SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
# SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception

import argparse
import subprocess
import sys
from pathlib import Path


ROOT = Path(__file__).resolve().parents[3]
RUNNER = ROOT / "tests" / "harness" / "python" / "test.py"


def run_update(path_or_filter: str | None, write_missing: bool, force: bool) -> int:
    cmd = [sys.executable, str(RUNNER), "bubas", "frontend", "--update"]
    if path_or_filter:
        candidate = ROOT / "tests" / "bubas" / "cases" / "smoke" / path_or_filter
        cmd += ["--path", str(candidate if candidate.exists() else path_or_filter)]
    if write_missing:
        cmd.append("--write-missing")
    if force:
        cmd.append("--force")
    return subprocess.run(cmd, cwd=ROOT).returncode


def main() -> int:
    parser = argparse.ArgumentParser(description="Compatibility wrapper for BUBAS frontend golden updates.")
    parser.add_argument("patterns", nargs="*")
    parser.add_argument("--write-missing", action="store_true")
    parser.add_argument("--force", action="store_true")
    args = parser.parse_args()

    force = args.force or not args.write_missing
    if not args.patterns:
        return run_update(None, args.write_missing, force)

    ok = True
    for pattern in args.patterns:
        completed = run_update(pattern, args.write_missing, force)
        ok = completed == 0 and ok
    return 0 if ok else 1


if __name__ == "__main__":
    sys.exit(main())
