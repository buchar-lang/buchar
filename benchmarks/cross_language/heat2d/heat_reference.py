#!/usr/bin/env python3
# SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
# SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception

"""The 2-D heat equation as NumPy slices - the reference row.

THIS IS THE REFERENCE ROW, NOT A LANE. Each step is one whole-array expression
over shifted slices, evaluated by NumPy's compiled loops, so its time says where
a tuned array library stands. It is not the program the lanes run, and the
driver never ranks it with them. Its other job is correctness: every lane's
values are compared with these.

The step is heat.py's, with the operands in the same order, so each node is
computed by the same floating-point operations as in the lanes; only the mean
differs in its last bits, because NumPy sums pairwise. The driver's tolerance
absorbs that.

Usage: heat_reference.py <n> <trials>
Prints what heat.py prints.
"""

import math
import sys
import time

import numpy

STEPS = 100


def simulate(n):
    alpha = 1.0e-4
    dx = 1.0 / (n - 1)
    dt = 0.2 * dx * dx / alpha
    u = numpy.full((n, n), 300.0)
    u[0, :] = 400.0
    v = u.copy()
    for _ in range(STEPS):
        v[1:-1, 1:-1] = u[1:-1, 1:-1] + alpha * dt / (dx * dx) \
            * (u[:-2, 1:-1] + u[2:, 1:-1] + u[1:-1, :-2] + u[1:-1, 2:]
               - 4.0 * u[1:-1, 1:-1])
        u, v = v, u
    return u


def main():
    n = int(sys.argv[1])
    trials = int(sys.argv[2])
    best = math.inf
    u = numpy.zeros((1, 1))
    for _ in range(trials):
        started = time.perf_counter()
        u = simulate(n)
        best = min(best, time.perf_counter() - started)
    print("seconds %.6g" % best)
    print(int(u.mean() * 1.0e9))
    print(int(u[1, n // 2] * 1.0e9))
    print(int(u[5, n // 2] * 1.0e9))
    print(int(u[20, n // 2] * 1.0e9))
    print(int(u[1, 1] * 1.0e9))


if __name__ == "__main__":
    main()
