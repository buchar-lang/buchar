#!/usr/bin/env python3
# SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
# SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception

"""Drive the cross-language symbolic-Jacobian benchmark: build, run, check, tabulate.

THE LANES ARE ONE PROGRAM. jacobian_symbolic.bu, jacobian_hand.bu,
jacobian.cpp and jacobian.py are the same Newton iteration from the same
lattice of starts, so the figures compare code generation for a loop of
transcendental calls and a 3 x 3 elimination. The two BUCHAR lanes differ only
in where the Jacobian comes from: jacobian_symbolic.bu has `@d` derive it from
the system while compiling, jacobian_hand.bu writes it out. Set beside each
other, they answer whether a derived Jacobian costs anything at run time.

THERE IS NO REFERENCE ROW. No library has a tuned equivalent (DG-BENCHMARK-8-A):
SymPy's `lambdify` would answer how Python's own symbolic route performs, a
different question. The C++ lane is the oracle instead: it runs first at every
size, the root it reaches from Burden and Faires' start must be the published
(1/2, 0, -pi/6), and every other lane is compared with it. It stays a ranked
lane.

THE CHECK. Every program prints the number of converged starts, the sum of
x + y + z over their roots and the root from the textbook start, each real as
int(value * 10^9). The count must agree exactly, the sum to a relative 1e-9,
and each root component to one unit of 10^-9, the most a truncation can move
two roots that agree to 10^-12. The lanes call the same C library's sin, cos
and exp, and agree exactly today.

The build, the run, the timing protocol and the table are the shared driver's,
../driver.py, which states them.

Usage:
    python benchmarks/cross_language/symbolic_jacobian/run.py --build dev
    python benchmarks/cross_language/symbolic_jacobian/run.py --build dev --sides 22,47
    python benchmarks/cross_language/symbolic_jacobian/run.py --build dev --json r.json
"""

import argparse
import math
import pathlib
import sys

HERE = pathlib.Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parent))
import driver  # noqa: E402  (needs the path above)

WORK = driver.work_dir("symbolic_jacobian")
TOLERANCE = 1.0e-9
SCALE = 1.0e9

# Burden and Faires' published root, which their start (0.1, 0.1, -0.1) reaches.
PUBLISHED_ROOT = (0.5, 0.0, -math.pi / 6.0)


def agrees(got: list[str], expected: list[str]) -> bool:
    """The count exactly, the sum relatively, the root to one printed unit."""
    if len(got) != 5 or len(expected) != 5:
        return False
    try:
        values = [int(token) for token in got]
        wanted = [int(token) for token in expected]
    except ValueError:
        return False
    if values[0] != wanted[0]:
        return False
    if not driver.within(TOLERANCE)(got[1:2], expected[1:2]):
        return False
    return all(abs(a - b) <= 1 for a, b in zip(values[2:], wanted[2:]))


def oracle_is_published(side: int, tokens: list[str]) -> str | None:
    if len(tokens) != 5:
        return f"the C++ oracle printed {len(tokens)} values, not 5"
    converged = int(tokens[0])
    if not 0 < converged <= side ** 3:
        return (f"the C++ oracle counts {converged} converged starts of "
                f"{side ** 3}")
    root = [int(token) / SCALE for token in tokens[2:]]
    if any(abs(got - want) > 2. / SCALE
           for got, want in zip(root, PUBLISHED_ROOT)):
        return (f"the C++ oracle reaches {root} from (0.1, 0.1, -0.1), not "
                f"the published root {PUBLISHED_ROOT}")
    return None


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__.split("\n")[0])
    driver.add_common_arguments(parser)
    parser.add_argument("--sides", default="22,47,100",
                        help="comma-separated lattice sides; a trial is "
                             "Newton from side^3 starting points")
    parser.add_argument("--python-max-side", type=int, default=47,
                        help="largest side the pure-Python lane runs")
    args = parser.parse_args()

    toolchain = driver.resolve_toolchain(args)
    lanes = [
        driver.Lane("BUCHAR", [str(driver.build_buchar(
            toolchain, HERE / "jacobian_symbolic.bu", WORK / "buchar"))],
            source=HERE / "jacobian_symbolic.bu"),
        driver.Lane("BUCHAR (hand-written)", [str(driver.build_buchar(
            toolchain, HERE / "jacobian_hand.bu", WORK / "buchar"))],
            source=HERE / "jacobian_hand.bu"),
        driver.Lane("C++", [str(driver.build_cpp(
            toolchain, HERE / "jacobian.cpp", WORK / "cpp"))],
            source=HERE / "jacobian.cpp"),
        driver.Lane("Python", [sys.executable, str(HERE / "jacobian.py")],
                    max_size=args.python_max_side,
                    source=HERE / "jacobian.py"),
    ]
    run = driver.sweep(
        sizes=driver.parse_sizes(args.sides), size_key="side",
        size_label=lambda size: f"side = {size}, {size ** 3} starts",
        lanes=lanes, reference=None,
        reference_label="the published root from Burden and Faires' start",
        check=agrees, trials=args.trials, timeout=args.timeout,
        validate_reference=oracle_is_published, oracle="C++")
    return driver.finish(args, toolchain, run, HERE)


if __name__ == "__main__":
    sys.exit(main())
