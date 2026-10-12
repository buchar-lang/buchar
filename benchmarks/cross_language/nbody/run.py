#!/usr/bin/env python3
# SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
# SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception

"""Drive the cross-language n-body benchmark: build, run, check, tabulate.

THE LANES ARE ONE PROGRAM. nbody.bu, nbody.cpp and nbody.py are the same
symplectic integrator over the same five bodies, each a record of seven floats,
so the figures compare code generation for field access through an array of
records and a loop of floating-point arithmetic that allocates nothing.

THERE IS NO REFERENCE ROW. No library has a tuned equivalent, and NumPy over
five bodies would be slower than the loop it replaced. The C++ lane is the
oracle instead: it runs first at every size, its energies are compared with
the published ones wherever the size has them, and every other lane is compared
with it. It stays a ranked lane.

THE CHECK IS A TOLERANCE. Every program prints the energy before and after as
int(energy * 10^12); each lane must agree with C++ to a relative 1e-12. Every
lane performs the same operations - the C++ lane is built without
floating-point contraction to keep them so - and agrees exactly today. At a
published size, C++'s energies rounded to nine places must equal the published
ones; before the first step they always must.

The build, the run, the timing protocol and the table are the shared driver's,
../driver.py, which states them.

Usage:
    python benchmarks/cross_language/nbody/run.py --build dev
    python benchmarks/cross_language/nbody/run.py --build dev --steps 1000,1000000
    python benchmarks/cross_language/nbody/run.py --build dev --json r.json
"""

import argparse
import pathlib
import sys

HERE = pathlib.Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parent))
import driver  # noqa: E402  (needs the path above)

WORK = driver.work_dir("nbody")
TOLERANCE = 1.0e-12

# The Computer Language Benchmarks Game's published energies, to nine places.
PUBLISHED_BEFORE = -0.169075164
PUBLISHED_AFTER = {1000: -0.169087605, 50000000: -0.169059907}


def oracle_is_published(steps: int, tokens: list[str]) -> str | None:
    before, after = (int(token) / 1.0e12 for token in tokens[:2])
    if round(before, 9) != PUBLISHED_BEFORE:
        return (f"the C++ oracle's initial energy is {before:.12f}, not the "
                f"published {PUBLISHED_BEFORE}")
    if steps in PUBLISHED_AFTER and round(after, 9) != PUBLISHED_AFTER[steps]:
        return (f"the C++ oracle's energy after {steps} steps is {after:.12f}, "
                f"not the published {PUBLISHED_AFTER[steps]}")
    return None


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__.split("\n")[0])
    driver.add_common_arguments(parser)
    parser.add_argument("--steps", default="1000,1000000,50000000",
                        help="comma-separated step counts; a trial is that "
                             "many steps of dt = 0.01")
    parser.add_argument("--python-max-steps", type=int, default=1000000,
                        help="largest step count the pure-Python lane runs")
    args = parser.parse_args()

    toolchain = driver.resolve_toolchain(args)
    lanes = [
        driver.Lane("BUCHAR", [str(driver.build_buchar(
            toolchain, HERE / "nbody.bu", WORK / "buchar"))],
            source=HERE / "nbody.bu"),
        driver.Lane("C++", [str(driver.build_cpp(
            toolchain, HERE / "nbody.cpp", WORK / "cpp"))],
            source=HERE / "nbody.cpp"),
        driver.Lane("Python", [sys.executable, str(HERE / "nbody.py")],
                    max_size=args.python_max_steps,
                    source=HERE / "nbody.py"),
    ]
    run = driver.sweep(
        sizes=driver.parse_sizes(args.steps), size_key="steps",
        size_label=lambda size: f"{size} steps",
        lanes=lanes, reference=None,
        reference_label="published energies where the size has them",
        check=driver.within(TOLERANCE), trials=args.trials,
        timeout=args.timeout, validate_reference=oracle_is_published,
        oracle="C++")
    return driver.finish(args, toolchain, run, HERE)


if __name__ == "__main__":
    sys.exit(main())
