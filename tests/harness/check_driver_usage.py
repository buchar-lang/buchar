#!/usr/bin/env python3
# SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
# SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception

"""
check_driver_usage.py - every driver answers the usage screen the same way
(CLI/HELP-FIX-1).

The fused CLI, the three language cut CLIs and the grammar lab are run from one
build tree, and each must answer:

  --help, -h     the usage text on standard output, nothing on standard error,
                 exit 0 - it is what was asked for;
  no argument    the banner and the usage text on standard error, nothing on
                 standard output, exit 0 (CLI/BANNER-1);
  unknown word   `Unknown command: <word>` and the usage text on standard
                 error, nothing on standard output, exit 2.

The compile drivers' `compile --help` and `run --help` must also list
`-I, --module-path`, which the cut CLIs share with `bucle`. Which module that
option finds is `tests/buchar/check_module_path.py`'s subject.

  python tests/harness/check_driver_usage.py --build dev

A driver the tree does not hold is a visible SKIP. Exit code: 0 when every
check passes, 1 when any fails, 2 when no tree can be chosen.
"""

import argparse
import pathlib
import subprocess
import sys


SCRIPT_DIR = pathlib.Path(__file__).parent.resolve()

sys.path.insert(0, str(SCRIPT_DIR))
import bucle_locator  # noqa: E402  (needs the path above)


DRIVERS = ("bucle", "buchar", "pascalli", "bubas", "bglab")
# The drivers whose compile and run take a module search root.
COMPILE_DRIVERS = ("bucle", "buchar", "pascalli", "bubas")
UNKNOWN = "no-such-command"
TIMEOUT = 60


def run(executable: pathlib.Path, args: list[str]) -> subprocess.CompletedProcess:
    return subprocess.run([str(executable)] + args, capture_output=True,
                          text=True, timeout=TIMEOUT)


class Audit:
    def __init__(self) -> None:
        self.failures: list[str] = []
        self.skips = 0

    def check(self, label: str, ok: bool, result: subprocess.CompletedProcess) -> None:
        print(f"[{'OK' if ok else 'FAIL'}] {label}")
        if not ok:
            print(f"       | exit {result.returncode}")
            for name, text in (("stdout", result.stdout), ("stderr", result.stderr)):
                for line in text.strip().splitlines()[:8]:
                    print(f"       | {name}: {line}")
            self.failures.append(label)

    def skip(self, label: str, reason: str) -> None:
        print(f"[SKIP] {label}: {reason}")
        self.skips += 1


def check_driver(audit: Audit, name: str, executable: pathlib.Path) -> None:
    usage = f"Usage: {name} <command>"

    for flag in ("--help", "-h"):
        result = run(executable, [flag])
        audit.check(f"{name} {flag}: usage on stdout, exit 0",
                    result.returncode == 0
                    and result.stdout.startswith(usage)
                    and result.stderr == "", result)

    result = run(executable, [])
    audit.check(f"{name} (no argument): banner and usage on stderr, exit 0",
                result.returncode == 0
                and result.stdout == ""
                and usage in result.stderr
                and not result.stderr.startswith(usage), result)

    result = run(executable, [UNKNOWN])
    audit.check(f"{name} {UNKNOWN}: refusal and usage on stderr, exit 2",
                result.returncode == 2
                and result.stdout == ""
                and result.stderr.startswith(f"Unknown command: {UNKNOWN}")
                and usage in result.stderr, result)

    if name in COMPILE_DRIVERS:
        for command in ("compile", "run"):
            result = run(executable, [command, "--help"])
            audit.check(f"{name} {command} --help lists -I, --module-path",
                        result.returncode == 0
                        and "-I, --module-path" in result.stdout, result)


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__.strip().splitlines()[0])
    parser.add_argument("--build", choices=bucle_locator.PRESETS,
                        help="the tree whose drivers are checked")
    args = parser.parse_args()
    bindir = bucle_locator.resolve_dir(args.build)

    audit = Audit()
    for name in DRIVERS:
        executable = bindir / f"{name}.exe"
        if not executable.is_file():
            executable = bindir / name
        if not executable.is_file():
            audit.skip(name, f"not built in {bindir}")
            continue
        check_driver(audit, name, executable)

    if audit.failures:
        print(f"\nFAIL: {len(audit.failures)} check(s) failed")
        return 1
    print(f"\nOK: every driver answers its usage screen"
          + (f" ({audit.skips} skipped)" if audit.skips else ""))
    return 0


if __name__ == "__main__":
    sys.exit(main())
