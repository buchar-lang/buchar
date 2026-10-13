#!/usr/bin/env python3
# SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
# SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception

"""Drive the cross-language Mandelbrot benchmark: build, run, check, tabulate.

THE LANES ARE ONE PROGRAM. mandelbrot.bu, mandelbrot.cpp and mandelbrot.py are
the same escape-time iteration, z = z * z + c in each language's own complex
type, so the figures compare what that type compiles to.
mandelbrot_reference.py iterates the whole grid as NumPy complex arrays - a
tuned library - and is printed as a labelled reference row, never ranked with
the lanes.

TWO C++ LANES (DG-BENCHMARK-4-A). "C++" is the program as a C++ programmer
writes it, and the baseline every ratio is drawn against. Its complex multiply
carries C99 Annex G's NaN recovery and its std::norm tests for infinity; BUCHAR
gives neither guarantee. "C++ (unguarded)" is mandelbrot_unguarded.cpp, the
same program built with -fcx-limited-range and with the squared magnitude
written out, so that the difference between the two C++ lanes is what the
guards cost and the difference between it and BUCHAR is code generation alone.

NUMPY IS REQUIRED. It is the reference row and the oracle at every size, and
the standard library has no array type to stand in for it (DG-BENCHMARK-2-A).
Without it this driver stops before building anything.

THE CHECK IS EXACT. Every program prints the number of points that never escape
and the sum of the escape iterations of those that do; every lane must print
the reference's two integers. Every lane and NumPy perform the same operations
in the same order with nothing fused, so a boundary point escapes at the same
iteration everywhere. The Benchmarks Game publishes a bitmap rather than these
counts, so there is no published value to check the reference against.

The build, the run, the timing protocol and the table are the shared driver's,
../driver.py, which states them.

Usage:
    python benchmarks/cross_language/mandelbrot/run.py --build dev
    python benchmarks/cross_language/mandelbrot/run.py --build dev --sizes 200,1000
    python benchmarks/cross_language/mandelbrot/run.py --build dev --json r.json
"""

import argparse
import importlib.util
import pathlib
import sys

HERE = pathlib.Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parent))
import driver  # noqa: E402  (needs the path above)

WORK = driver.work_dir("mandelbrot")

# What holds the unguarded C++ lane's multiply to BUCHAR's: no NaN recovery.
UNGUARDED_FLAGS = ("-fcx-limited-range",)


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__.split("\n")[0])
    driver.add_common_arguments(parser)
    parser.add_argument("--sizes", default="200,1000,4000",
                        help="comma-separated grid sizes n; a trial is every "
                             "point of an n x n grid, 50 iterations at most")
    parser.add_argument("--python-max-size", type=int, default=1000,
                        help="largest n the pure-Python lane runs")
    args = parser.parse_args()

    if importlib.util.find_spec("numpy") is None:
        sys.exit("error: mandelbrot needs NumPy for its reference row and its "
                 f"correctness oracle; install it for {sys.executable}")

    toolchain = driver.resolve_toolchain(args)
    lanes = [
        driver.Lane("BUCHAR", [str(driver.build_buchar(
            toolchain, HERE / "mandelbrot.bu", WORK / "buchar"))],
            source=HERE / "mandelbrot.bu"),
        driver.Lane("C++", [str(driver.build_cpp(
            toolchain, HERE / "mandelbrot.cpp", WORK / "cpp"))],
            source=HERE / "mandelbrot.cpp"),
        driver.Lane("C++ (unguarded)", [str(driver.build_cpp(
            toolchain, HERE / "mandelbrot_unguarded.cpp", WORK / "cpp",
            UNGUARDED_FLAGS))],
            source=HERE / "mandelbrot_unguarded.cpp", flags=UNGUARDED_FLAGS),
        driver.Lane("Python", [sys.executable, str(HERE / "mandelbrot.py")],
                    max_size=args.python_max_size,
                    source=HERE / "mandelbrot.py"),
    ]
    run = driver.sweep(
        sizes=driver.parse_sizes(args.sizes), size_key="n",
        size_label=lambda size: f"n = {size}, {size * size} points",
        lanes=lanes,
        reference=[sys.executable, str(HERE / "mandelbrot_reference.py")],
        reference_label="NumPy",
        check=driver.exact, trials=args.trials, timeout=args.timeout)
    return driver.finish(args, toolchain, run, HERE, libraries=("numpy",))


if __name__ == "__main__":
    sys.exit(main())
