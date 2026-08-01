#!/usr/bin/env python3
"""Compatibility wrapper for unified harness timing diagnostics."""

import argparse
import pathlib
import subprocess
import sys


ROOT = pathlib.Path(__file__).resolve().parents[3]
ALIASES = {
    "pascalli-frontend": "pascalli-frontend",
    "pascalli-sem": "pascalli-compile",
    "pascalli-compile": "pascalli-compile",
    "bubas-frontend": "bubas-frontend",
    "bubas-compile": "bubas-compile",
    "buchar": "buchar-compile",
    "buchar-frontend": "buchar-frontend",
    "buchar-compile": "buchar-compile",
    "idempotence": "idempotence",
}


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument("--suite", action="append", choices=tuple(ALIASES))
    args = parser.parse_args()
    command = [sys.executable, str(ROOT / "tests" / "harness" / "test.py"),
               "diagnose"]
    command += [ALIASES[value] for value in (args.suite or [])]
    return subprocess.run(command, cwd=ROOT).returncode


if __name__ == "__main__":
    sys.exit(main())
