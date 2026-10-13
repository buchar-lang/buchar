#!/usr/bin/env python3
# SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
# SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception

"""Drive the cross-language interpreter benchmark: build, run, check, tabulate.

THE LANES ARE ONE PROGRAM. interpreter.bu, interpreter.cpp and interpreter.py
are the same stack-machine interpreter running the same bytecode, which sums
the primes below n by trial division, so the figures compare what each
language's dispatch over an enumeration - `match` or `switch` - and the
handlers around it compile to.

THERE IS NO REFERENCE ROW (DG-BENCHMARK-5-A). No library interprets this
bytecode, so the rule for a benchmark without a tuned library applies
(DG-BENCHMARK-3-A): the C++ lane is the oracle. It runs first at every size,
the driver stops unless its sum is the published one wherever a size has it,
and every other lane must print the C++ lane's sum exactly. It stays a ranked
lane.

THE CHECK IS EXACT. The answer is an integer, and the sums of the primes below
10^4, 10^5 and 10^6 are published (OEIS A046731).

The build, the run, the timing protocol and the table are the shared driver's,
../driver.py, which states them.

Usage:
    python benchmarks/cross_language/interpreter/run.py --build dev
    python benchmarks/cross_language/interpreter/run.py --build dev --sizes 10000,100000
    python benchmarks/cross_language/interpreter/run.py --build dev --json r.json
"""

import argparse
import pathlib
import sys

HERE = pathlib.Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parent))
import driver  # noqa: E402  (needs the path above)

WORK = driver.work_dir("interpreter")

# The sum of the primes below n, from OEIS A046731.
PUBLISHED = {10_000: 5_736_396, 100_000: 454_396_537,
             1_000_000: 37_550_402_023}


def oracle_is_published(size: int, tokens: list[str]) -> str | None:
    if size not in PUBLISHED:
        return None
    if tokens == [str(PUBLISHED[size])]:
        return None
    return (f"the C++ oracle sums the primes below {size} to {tokens}, not the "
            f"published {PUBLISHED[size]}")


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__.split("\n")[0])
    driver.add_common_arguments(parser)
    parser.add_argument("--sizes", default="10000,100000,1000000",
                        help="comma-separated n; a trial interprets the whole "
                             "bytecode program summing the primes below n")
    parser.add_argument("--python-max-size", type=int, default=100_000,
                        help="largest n the pure-Python lane runs")
    args = parser.parse_args()

    toolchain = driver.resolve_toolchain(args)
    lanes = [
        driver.Lane("BUCHAR", [str(driver.build_buchar(
            toolchain, HERE / "interpreter.bu", WORK / "buchar"))],
            source=HERE / "interpreter.bu"),
        driver.Lane("C++", [str(driver.build_cpp(
            toolchain, HERE / "interpreter.cpp", WORK / "cpp"))],
            source=HERE / "interpreter.cpp"),
        driver.Lane("Python", [sys.executable, str(HERE / "interpreter.py")],
                    max_size=args.python_max_size,
                    source=HERE / "interpreter.py"),
    ]
    run = driver.sweep(
        sizes=driver.parse_sizes(args.sizes), size_key="n",
        size_label=lambda size: f"primes below n = {size}",
        lanes=lanes, reference=None,
        reference_label="published sums where the size has them",
        check=driver.exact, trials=args.trials, timeout=args.timeout,
        validate_reference=oracle_is_published, oracle="C++")
    return driver.finish(args, toolchain, run, HERE)


if __name__ == "__main__":
    sys.exit(main())
