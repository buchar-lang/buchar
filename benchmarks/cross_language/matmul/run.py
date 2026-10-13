#!/usr/bin/env python3
# SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
# SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception

"""Drive the cross-language matrix product benchmark: build, run, check, tabulate.

THE LANES ARE ONE PROGRAM. matmul.bu, matmul.cpp and matmul.py are the same
triple loop in i-k-j order over two n x n matrices, so the figures compare what
that loop compiles to. matmul_reference.py is NumPy's `a @ b` - a tuned BLAS -
and is printed as a labelled reference row, never ranked with the lanes.

A SECOND BUCHAR LANE. "BUCHAR (operator)" is matmul_operator.bu, the same
program with the loop replaced by BUCHAR's own product, `a * b`, which the
runtime computes. It answers whether a BUCHAR programmer should write the loop
at all, and it is drawn as a variant of the BUCHAR lane.

NUMPY IS REQUIRED. It is the reference row and the oracle at every size, and
the standard library has no matrix type to stand in for it (DG-BENCHMARK-2-A).
Without it this driver stops before building anything.

THE CHECK IS EXACT. Every program prints one integer, a weighted sum of C's
entries in index order. Every entry is an integer small enough to be exact in
a double whatever order its products are added in, NumPy's included, so every
lane must print the reference's checksum.

The build, the run, the timing protocol and the table are the shared driver's,
../driver.py, which states them.

Usage:
    python benchmarks/cross_language/matmul/run.py --build dev
    python benchmarks/cross_language/matmul/run.py --build dev --sizes 100,300
    python benchmarks/cross_language/matmul/run.py --build dev --json r.json
"""

import argparse
import importlib.util
import pathlib
import sys

HERE = pathlib.Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parent))
import driver  # noqa: E402  (needs the path above)

WORK = driver.work_dir("matmul")


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__.split("\n")[0])
    driver.add_common_arguments(parser)
    parser.add_argument("--sizes", default="100,300,1000",
                        help="comma-separated matrix orders n; a trial is one "
                             "product of two n x n matrices")
    parser.add_argument("--python-max-size", type=int, default=300,
                        help="largest n the pure-Python lane runs")
    args = parser.parse_args()

    if importlib.util.find_spec("numpy") is None:
        sys.exit("error: matmul needs NumPy for its reference row and its "
                 f"correctness oracle; install it for {sys.executable}")

    toolchain = driver.resolve_toolchain(args)
    lanes = [
        driver.Lane("BUCHAR", [str(driver.build_buchar(
            toolchain, HERE / "matmul.bu", WORK / "buchar"))],
            source=HERE / "matmul.bu"),
        driver.Lane("BUCHAR (operator)", [str(driver.build_buchar(
            toolchain, HERE / "matmul_operator.bu", WORK / "buchar"))],
            source=HERE / "matmul_operator.bu"),
        driver.Lane("C++", [str(driver.build_cpp(
            toolchain, HERE / "matmul.cpp", WORK / "cpp"))],
            source=HERE / "matmul.cpp"),
        driver.Lane("Python", [sys.executable, str(HERE / "matmul.py")],
                    max_size=args.python_max_size,
                    source=HERE / "matmul.py"),
    ]
    run = driver.sweep(
        sizes=driver.parse_sizes(args.sizes), size_key="n",
        size_label=lambda size: f"n = {size}",
        lanes=lanes,
        reference=[sys.executable, str(HERE / "matmul_reference.py")],
        reference_label="NumPy",
        check=driver.exact, trials=args.trials, timeout=args.timeout)
    return driver.finish(args, toolchain, run, HERE, libraries=("numpy",))


if __name__ == "__main__":
    sys.exit(main())
