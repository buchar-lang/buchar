#!/usr/bin/env python3
# SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
# SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception

"""Drive the cross-language Chudnovsky benchmark: build, run, check, tabulate.

THE LANES ARE ONE PROGRAM. pi.bu, pi.cpp and pi.py are the same algorithm over
the same hand-written base-10^9 bignum, so the figures compare code generation.
pi_reference.py is Python's built-in `int` - a tuned C bignum - and is printed
as a labelled reference row, never ranked with the lanes. pi_bigint.bu is the
same program over BUCHAR's builtin `bigint`, a second reference row beside it.

The build, the run, the timing protocol and the table are the shared driver's,
../driver.py, which states them. What is this benchmark's own is the check: the
reference's leading digits are compared with a constant before it is trusted,
and every lane's complete digit string with the reference's.

The pure-Python lane is roughly two orders of magnitude slower than the
compiled ones, so it runs only up to `--python-max-digits`; a size it skips is
shown as skipped rather than left out.

Usage:
    python benchmarks/cross_language/chudnovsky/run.py --build dev
    python benchmarks/cross_language/chudnovsky/run.py --build dev --digits 1000,10000
    python benchmarks/cross_language/chudnovsky/run.py --build dev --json r.json
"""

import argparse
import pathlib
import sys

HERE = pathlib.Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parent))
import driver  # noqa: E402  (needs the path above)

WORK = driver.work_dir("chudnovsky")

# The first 64 digits of pi, written out independently of every program here.
PI_PREFIX = "3141592653589793238462643383279502884197169399375105820974944592"


def same_digits(got: list[str], expected: list[str]) -> bool:
    """The lanes print nine digits a line and the reference one line."""
    return "".join(got) == "".join(expected)


def reference_is_pi(size: int, tokens: list[str]) -> str | None:
    if "".join(tokens).startswith(PI_PREFIX[:size + 1]):
        return None
    return f"the reference disagrees with pi at {size} digits"


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__.split("\n")[0])
    driver.add_common_arguments(parser)
    parser.add_argument("--digits", default="1000,10000,100000",
                        help="comma-separated digit counts")
    parser.add_argument("--python-max-digits", type=int, default=10000,
                        help="largest size the pure-Python lane runs")
    args = parser.parse_args()

    toolchain = driver.resolve_toolchain(args)
    lanes = [
        driver.Lane("BUCHAR", [str(driver.build_buchar(
            toolchain, HERE / "pi.bu", WORK / "buchar"))],
            source=HERE / "pi.bu"),
        driver.Lane("C++", [str(driver.build_cpp(
            toolchain, HERE / "pi.cpp", WORK / "cpp"))],
            source=HERE / "pi.cpp"),
        driver.Lane("Python", [sys.executable, str(HERE / "pi.py")],
                    max_size=args.python_max_digits,
                    source=HERE / "pi.py"),
    ]
    run = driver.sweep(
        sizes=driver.parse_sizes(args.digits), size_key="digits",
        size_label=lambda size: f"{size} digits",
        lanes=lanes,
        reference=[sys.executable, str(HERE / "pi_reference.py")],
        reference_label="Python int",
        check=same_digits, trials=args.trials, timeout=args.timeout,
        validate_reference=reference_is_pi,
        extra_references=[driver.Lane(
            "BUCHAR bigint", [str(driver.build_buchar(
                toolchain, HERE / "pi_bigint.bu", WORK / "buchar_bigint"))],
            source=HERE / "pi_bigint.bu")])
    return driver.finish(args, toolchain, run, HERE)


if __name__ == "__main__":
    sys.exit(main())
