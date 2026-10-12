#!/usr/bin/env python3
# SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
# SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception

"""Drive the cross-language spectral-norm benchmark: build, run, check, tabulate.

THE LANES ARE ONE PROGRAM. spectralnorm.bu, spectralnorm.cpp and
spectralnorm.py are the same power iteration, each calling a small function for
every matrix element, so the figures compare code generation for a
floating-point loop behind a call. spectralnorm_reference.py holds the matrix in
NumPy and multiplies by its BLAS - a tuned library - and is printed as a
labelled reference row, never ranked with the lanes.

NUMPY IS REQUIRED. It is the reference row and the oracle at every size, and
the standard library has no tuned matrix product to stand in for it
(DG-BENCHMARK-2-A). Without it this driver stops before building anything.

THE CHECK IS A TOLERANCE. Every program prints the answer as int(x * 10^15);
each lane must agree with the reference's to a relative 1e-12. The lanes sum in
index order and the BLAS in its own, so they differ in the last bits. Before it
is trusted, the reference itself is compared with the published answers - to
nine decimal places at n = 100 and n = 5500.

The build, the run, the timing protocol and the table are the shared driver's,
../driver.py, which states them.

Usage:
    python benchmarks/cross_language/spectralnorm/run.py --build dev
    python benchmarks/cross_language/spectralnorm/run.py --build dev --sizes 100,1000
    python benchmarks/cross_language/spectralnorm/run.py --build dev --json r.json
"""

import argparse
import importlib.util
import pathlib
import sys

HERE = pathlib.Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parent))
import driver  # noqa: E402  (needs the path above)

WORK = driver.work_dir("spectralnorm")
TOLERANCE = 1.0e-12

# The Computer Language Benchmarks Game's published answers, to nine places.
PUBLISHED = {100: 1.274219991, 5500: 1.274224153}


def reference_is_published(size: int, tokens: list[str]) -> str | None:
    if size not in PUBLISHED:
        return None
    answer = int(tokens[0]) / 1.0e15
    if round(answer, 9) == PUBLISHED[size]:
        return None
    return (f"the reference answers {answer:.12f} at n = {size}, not the "
            f"published {PUBLISHED[size]}")


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__.split("\n")[0])
    driver.add_common_arguments(parser)
    parser.add_argument("--sizes", default="100,1000,5500",
                        help="comma-separated matrix orders n; a trial is 10 "
                             "power iterations over an n x n matrix")
    parser.add_argument("--python-max-size", type=int, default=1000,
                        help="largest n the pure-Python lane runs")
    args = parser.parse_args()

    if importlib.util.find_spec("numpy") is None:
        sys.exit("error: spectralnorm needs NumPy for its reference row and "
                 f"its correctness oracle; install it for {sys.executable}")

    toolchain = driver.resolve_toolchain(args)
    lanes = [
        driver.Lane("BUCHAR", [str(driver.build_buchar(
            toolchain, HERE / "spectralnorm.bu", WORK / "buchar"))],
            source=HERE / "spectralnorm.bu"),
        driver.Lane("C++", [str(driver.build_cpp(
            toolchain, HERE / "spectralnorm.cpp", WORK / "cpp"))],
            source=HERE / "spectralnorm.cpp"),
        driver.Lane("Python", [sys.executable, str(HERE / "spectralnorm.py")],
                    max_size=args.python_max_size,
                    source=HERE / "spectralnorm.py"),
    ]
    run = driver.sweep(
        sizes=driver.parse_sizes(args.sizes), size_key="n",
        size_label=lambda size: f"n = {size}, 10 iterations",
        lanes=lanes,
        reference=[sys.executable, str(HERE / "spectralnorm_reference.py")],
        reference_label="NumPy",
        check=driver.within(TOLERANCE), trials=args.trials,
        timeout=args.timeout, validate_reference=reference_is_published)
    return driver.finish(args, toolchain, run, HERE, libraries=("numpy",))


if __name__ == "__main__":
    sys.exit(main())
