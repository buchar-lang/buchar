#!/usr/bin/env python3
# SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
# SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception

"""Drive the cross-language grid search benchmark: build, run, check, tabulate.

THE LANES ARE ONE PROGRAM. dijkstra.bu, dijkstra.cpp and dijkstra.py are the
same Dijkstra over a hand-written binary heap and the same breadth-first
search over a growing queue, on an n x n grid with generated weights, so the
figures compare what those loops compile to. dijkstra_reference.py runs the
same searches over heapq and collections.deque, and is printed as a labelled
reference row, never ranked with the lanes (DG-BENCHMARK-1-A).

THE CHECK IS EXACT. Every program prints two integers, the sum of the shortest
distances and the sum of the breadth-first depths, and every lane must print
the reference's. Neither sum depends on how a heap breaks ties. The reference
is itself held to the depth sum's closed form: on a grid the depth of (r, c)
is r + c, so the sum is n^2 (n - 1).

The build, the run, the timing protocol and the table are the shared driver's,
../driver.py, which states them.

Usage:
    python benchmarks/cross_language/dijkstra/run.py --build dev
    python benchmarks/cross_language/dijkstra/run.py --build dev --sizes 100,500
    python benchmarks/cross_language/dijkstra/run.py --build dev --json r.json
"""

import argparse
import pathlib
import sys

HERE = pathlib.Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parent))
import driver  # noqa: E402  (needs the path above)

WORK = driver.work_dir("dijkstra")


def depth_sum_holds(n: int, tokens: list[str]) -> str | None:
    """The reference's depth sum against its closed form, n^2 (n - 1)."""
    expected = n * n * (n - 1)
    if len(tokens) != 2 or tokens[1] != str(expected):
        return (f"the reference printed {' '.join(tokens)} at n = {n}; its "
                f"depth sum must be n^2 (n - 1) = {expected}")
    return None


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__.split("\n")[0])
    driver.add_common_arguments(parser)
    parser.add_argument("--sizes", default="100,500,2000",
                        help="comma-separated grid sides n; a trial searches "
                             "an n x n grid twice from its corner")
    parser.add_argument("--python-max-size", type=int, default=500,
                        help="largest n the pure-Python lane runs")
    args = parser.parse_args()

    toolchain = driver.resolve_toolchain(args)
    lanes = [
        driver.Lane("BUCHAR", [str(driver.build_buchar(
            toolchain, HERE / "dijkstra.bu", WORK / "buchar"))],
            source=HERE / "dijkstra.bu"),
        driver.Lane("C++", [str(driver.build_cpp(
            toolchain, HERE / "dijkstra.cpp", WORK / "cpp"))],
            source=HERE / "dijkstra.cpp"),
        driver.Lane("Python", [sys.executable, str(HERE / "dijkstra.py")],
                    max_size=args.python_max_size,
                    source=HERE / "dijkstra.py"),
    ]
    run = driver.sweep(
        sizes=driver.parse_sizes(args.sizes), size_key="n",
        size_label=lambda size: f"n = {size}",
        lanes=lanes,
        reference=[sys.executable, str(HERE / "dijkstra_reference.py")],
        reference_label="heapq",
        check=driver.exact, trials=args.trials, timeout=args.timeout,
        validate_reference=depth_sum_holds)
    return driver.finish(args, toolchain, run, HERE)


if __name__ == "__main__":
    sys.exit(main())
