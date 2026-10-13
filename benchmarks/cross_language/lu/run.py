#!/usr/bin/env python3
# SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
# SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception

"""Drive the cross-language LU factorisation benchmark: build, run, check, tabulate.

THE LANES ARE ONE PROGRAM. lu.bu, lu.cpp and lu.py are the same right-looking
elimination without pivoting over a diagonally dominant n x n matrix, so the
figures compare what that loop compiles to. lu_reference.py is the same
elimination as NumPy column and rank-1 updates, and is printed as a labelled
reference row, never ranked with the lanes (DG-BENCHMARK-6-A).

NUMPY IS REQUIRED. It is the reference row and the oracle at every size, and
the standard library has no matrix type to stand in for it (DG-BENCHMARK-2-A).
Without it this driver stops before building anything.

THE CHECK IS EXACT. Every program prints one integer, a weighted sum of the
factored matrix's entries scaled by 10^6. Every entry goes through the same
divisions and subtractions in the same order of k in every lane and in NumPy,
with nothing fused, so every lane must print the reference's checksum.

The build, the run, the timing protocol and the table are the shared driver's,
../driver.py, which states them.

Usage:
    python benchmarks/cross_language/lu/run.py --build dev
    python benchmarks/cross_language/lu/run.py --build dev --sizes 100,300
    python benchmarks/cross_language/lu/run.py --build dev --json r.json
"""

import argparse
import importlib.util
import pathlib
import sys

HERE = pathlib.Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parent))
import driver  # noqa: E402  (needs the path above)

WORK = driver.work_dir("lu")


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__.split("\n")[0])
    driver.add_common_arguments(parser)
    parser.add_argument("--sizes", default="100,300,1000",
                        help="comma-separated matrix orders n; a trial copies "
                             "an n x n matrix and factors the copy")
    parser.add_argument("--python-max-size", type=int, default=300,
                        help="largest n the pure-Python lane runs")
    args = parser.parse_args()

    if importlib.util.find_spec("numpy") is None:
        sys.exit("error: lu needs NumPy for its reference row and its "
                 f"correctness oracle; install it for {sys.executable}")

    toolchain = driver.resolve_toolchain(args)
    lanes = [
        driver.Lane("BUCHAR", [str(driver.build_buchar(
            toolchain, HERE / "lu.bu", WORK / "buchar"))],
            source=HERE / "lu.bu"),
        driver.Lane("C++", [str(driver.build_cpp(
            toolchain, HERE / "lu.cpp", WORK / "cpp"))],
            source=HERE / "lu.cpp"),
        driver.Lane("Python", [sys.executable, str(HERE / "lu.py")],
                    max_size=args.python_max_size,
                    source=HERE / "lu.py"),
    ]
    run = driver.sweep(
        sizes=driver.parse_sizes(args.sizes), size_key="n",
        size_label=lambda size: f"n = {size}",
        lanes=lanes,
        reference=[sys.executable, str(HERE / "lu_reference.py")],
        reference_label="NumPy",
        check=driver.exact, trials=args.trials, timeout=args.timeout)
    return driver.finish(args, toolchain, run, HERE, libraries=("numpy",))


if __name__ == "__main__":
    sys.exit(main())
