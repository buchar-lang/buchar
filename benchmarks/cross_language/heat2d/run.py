#!/usr/bin/env python3
# SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
# SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception

"""Drive the cross-language heat-stencil benchmark: build, run, check, tabulate.

THE LANES ARE ONE PROGRAM. heat.bu, heat_units.bu, heat.cpp and heat.py are the
same explicit stencil over the same grid, so the figures compare code
generation for floating-point loops over a 2-D array. heat_units.bu is heat.bu
with its quantities typed; set beside the BUCHAR row, it is the measured cost of
units. heat_reference.py is the step as NumPy slices - a tuned array library -
and is printed as a labelled reference row, never ranked with the lanes.

NUMPY IS REQUIRED. It is the reference row and the oracle at every size, and
the standard library has no tuned array kernel to stand in for it
(DG-BENCHMARK-2-A). Without it this driver stops before building anything.

THE CHECK IS A TOLERANCE. Every lane prints five values as int(kelvin * 10^9);
each must agree with the reference's to a relative 1e-9. The nodes are computed
by the same operations in every lane, and the C++ lane is built without
floating-point contraction to keep them so, but the reference's mean is summed
pairwise and the lanes' in order.

The build, the run, the timing protocol and the table are the shared driver's,
../driver.py, which states them.

Usage:
    python benchmarks/cross_language/heat2d/run.py --build dev
    python benchmarks/cross_language/heat2d/run.py --build dev --sizes 100,300
    python benchmarks/cross_language/heat2d/run.py --build dev --json r.json
"""

import argparse
import importlib.util
import pathlib
import sys

HERE = pathlib.Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parent))
import driver  # noqa: E402  (needs the path above)

WORK = driver.work_dir("heat2d")
SMALLEST = 22
TOLERANCE = 1.0e-9


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__.split("\n")[0])
    driver.add_common_arguments(parser)
    parser.add_argument("--sizes", default="100,300,1000",
                        help="comma-separated grid edges n, each at least "
                             f"{SMALLEST}; a trial is 100 steps over n x n nodes")
    parser.add_argument("--python-max-size", type=int, default=300,
                        help="largest n the pure-Python lane runs")
    args = parser.parse_args()

    sizes = driver.parse_sizes(args.sizes)
    if any(size < SMALLEST for size in sizes):
        sys.exit(f"error: every size must be at least {SMALLEST}, because node "
                 "(20, n/2) is one of the values checked")
    if importlib.util.find_spec("numpy") is None:
        sys.exit("error: heat2d needs NumPy for its reference row and its "
                 f"correctness oracle; install it for {sys.executable}")

    toolchain = driver.resolve_toolchain(args)
    lanes = [
        driver.Lane("BUCHAR", [str(driver.build_buchar(
            toolchain, HERE / "heat.bu", WORK / "buchar"))],
            source=HERE / "heat.bu"),
        driver.Lane("BUCHAR (units)", [str(driver.build_buchar(
            toolchain, HERE / "heat_units.bu", WORK / "buchar"))],
            source=HERE / "heat_units.bu"),
        driver.Lane("C++", [str(driver.build_cpp(
            toolchain, HERE / "heat.cpp", WORK / "cpp"))],
            source=HERE / "heat.cpp"),
        driver.Lane("Python", [sys.executable, str(HERE / "heat.py")],
                    max_size=args.python_max_size,
                    source=HERE / "heat.py"),
    ]
    run = driver.sweep(
        sizes=sizes, size_key="n",
        size_label=lambda size: f"n = {size}, {size * size} nodes x 100 steps",
        lanes=lanes,
        reference=[sys.executable, str(HERE / "heat_reference.py")],
        reference_label="NumPy",
        check=driver.within(TOLERANCE), trials=args.trials,
        timeout=args.timeout)
    return driver.finish(args, toolchain, run, HERE, libraries=("numpy",))


if __name__ == "__main__":
    sys.exit(main())
