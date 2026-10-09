#!/usr/bin/env python3
# SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
# SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception

"""The 2-D heat equation by an explicit stencil - the Python lane.

ONE PROGRAM, SEVERAL LANGUAGES. heat.bu, heat_units.bu, heat.cpp and this file
are the same algorithm, loop for loop, so the figure measures how each language
executes it. heat_reference.py is the same step written as NumPy slices, a
labelled reference row.

THE PROBLEM. The unit square, n x n nodes, dx = 1 / (n - 1) metres, thermal
diffusivity alpha = 1e-4 m^2/s, and the time step dt = 0.2 dx^2 / alpha - the
explicit scheme is stable while alpha dt / dx^2 stays at or below 1/4. Every
node starts at 300 K and the edge i = 0 is held at 400 K; the other edges stay
at 300 K. Each of the 100 steps writes every interior node of a second grid
from the first,

    v[i][j] = u[i][j] + alpha * dt / (dx * dx)
              * (u[i-1][j] + u[i+1][j] + u[i][j-1] + u[i][j+1] - 4 u[i][j])

with the operands in that order in every lane, and then the two grids swap.

THE ANSWER. The mean temperature and the nodes (1, n/2), (5, n/2), (20, n/2)
and (1, 1), each printed as int(kelvin * 10^9): BUCHAR prints a float with six
significant digits and has no format with more. Heat spreads one node a step,
so a node more than 100 rows from the hot edge never changes; the nodes are
chosen to be reached. n must be at least 22.

Usage: heat.py <n> <trials>
Prints `seconds <smallest trial>` and then the five values, one a line.
"""

import math
import sys
import time

STEPS = 100


def initialise(u):
    n = len(u)
    for i in range(n):
        for j in range(n):
            u[i][j] = 300.0
    for j in range(n):
        u[0][j] = 400.0


def step(u, v, alpha, dt, dx):
    n = len(u)
    for i in range(1, n - 1):
        for j in range(1, n - 1):
            v[i][j] = u[i][j] + alpha * dt / (dx * dx) \
                * (u[i - 1][j] + u[i + 1][j] + u[i][j - 1] + u[i][j + 1]
                   - 4.0 * u[i][j])


def simulate(n):
    alpha = 1.0e-4
    dx = 1.0 / (n - 1)
    dt = 0.2 * dx * dx / alpha
    u = [[0.0] * n for _ in range(n)]
    initialise(u)
    v = [row[:] for row in u]
    for _ in range(STEPS):
        step(u, v, alpha, dt, dx)
        u, v = v, u
    return u


def main():
    n = int(sys.argv[1])
    trials = int(sys.argv[2])
    best = math.inf
    u = [[0.0]]
    for _ in range(trials):
        started = time.perf_counter()
        u = simulate(n)
        best = min(best, time.perf_counter() - started)
    print("seconds %.6g" % best)
    total = 0.0
    for row in u:
        for x in row:
            total += x
    print(int(total / (n * n) * 1.0e9))
    print(int(u[1][n // 2] * 1.0e9))
    print(int(u[5][n // 2] * 1.0e9))
    print(int(u[20][n // 2] * 1.0e9))
    print(int(u[1][1] * 1.0e9))


if __name__ == "__main__":
    main()
