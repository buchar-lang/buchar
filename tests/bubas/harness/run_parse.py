#!/usr/bin/env python3
# SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
# SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception

import subprocess
import sys
from pathlib import Path


ROOT = Path(__file__).resolve().parents[3]
RUNNER = ROOT / "tests" / "harness" / "python" / "test.py"


def main() -> int:
    args = sys.argv[1:]
    if not args:
        return subprocess.run([sys.executable, str(RUNNER), "bubas", "frontend"], cwd=ROOT).returncode

    ok = True
    for pattern in args:
        completed = subprocess.run(
            [sys.executable, str(RUNNER), "bubas", "frontend", "--filter", pattern],
            cwd=ROOT,
        )
        ok = completed.returncode == 0 and ok
    return 0 if ok else 1


if __name__ == "__main__":
    sys.exit(main())
