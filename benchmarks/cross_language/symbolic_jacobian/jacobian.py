#!/usr/bin/env python3
# SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
# SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception

"""Newton's method from a lattice of starts - the Python lane.

ONE PROGRAM, SEVERAL LANGUAGES. jacobian_symbolic.bu, jacobian_hand.bu,
jacobian.cpp and this file are the same algorithm, loop for loop. The BUCHAR
lanes differ only in where the Jacobian comes from: jacobian_symbolic.bu has
`@d` derive it while compiling, and the other three write it out by hand, as
this file does. There is no reference row: no library has a tuned equivalent.
The C++ lane is the oracle, checked against the published root.

THE SYSTEM is Burden and Faires' example for Newton's method in three
unknowns,

    f0 = 3x - cos(yz) - 1/2
    f1 = x^2 - 81 (y + 0.1)^2 + sin z + 1.06
    f2 = e^(-xy) + 20 z + (10 pi - 3) / 3

whose published root is (1/2, 0, -pi/6). Its Jacobian is

    3            z sin(yz)       y sin(yz)
    2x           -162 (y + 0.1)  cos z
    -y e^(-xy)   -x e^(-xy)      20

and the hand-written lanes compute sin(yz) and e^(-xy) once each.

A NEWTON STEP solves J d = F by Gaussian elimination with partial pivoting -
the first largest pivot of a column, rows swapped whole - and back
substitution, and moves to x - d. Newton stops after 50 steps; when an iterate
leaves [-10, 10]^3, counted as diverged, which also keeps e^(-xy) finite; when
a pivot is exactly zero, also diverged; or when every component of d is
smaller than 10^-12 in magnitude, converged.

A TRIAL starts Newton from every point of a cubic lattice of side^3 points in
[-2, 2]^3, coordinate q of a point at -2 + 4 (q + 1/2) / side, with z in the
outer loop and x in the inner.

THE ANSWER is the number of converged starts, the sum of x + y + z over their
roots, and the root reached from Burden and Faires' own start
(0.1, 0.1, -0.1), each real as int(value * 10^9), because BUCHAR prints a
float with six significant digits. The last start is taken once, outside the
timed trials.

Usage: jacobian.py <side> <trials>
Prints `seconds <smallest trial>` and then the five values, one a line.
"""

import math
import sys
import time

STEPS = 50
BOUND = 10.0
TOLERANCE = 1.0e-12


def residual(x, y, z, f):
    f[0] = 3.0 * x - math.cos(y * z) - 0.5
    f[1] = x * x - 81.0 * (y + 0.1) * (y + 0.1) + math.sin(z) + 1.06
    f[2] = math.exp(-x * y) + 20.0 * z + (10.0 * math.pi - 3.0) / 3.0


def jacobian(x, y, z, j):
    s = math.sin(y * z)
    ex = math.exp(-x * y)
    j[0][0] = 3.0
    j[0][1] = z * s
    j[0][2] = y * s
    j[1][0] = 2.0 * x
    j[1][1] = -162.0 * (y + 0.1)
    j[1][2] = math.cos(z)
    j[2][0] = -y * ex
    j[2][1] = -x * ex
    j[2][2] = 20.0


def solve(a, b, d):
    """Solve a d = b in place; False when a pivot is exactly zero."""
    for k in range(3):
        p = k
        for r in range(k + 1, 3):
            if abs(a[r][k]) > abs(a[p][k]):
                p = r
        if a[p][k] == 0.0:
            return False
        if p != k:
            a[k], a[p] = a[p], a[k]
            b[k], b[p] = b[p], b[k]
        for i in range(k + 1, 3):
            m = a[i][k] / a[k][k]
            for c in range(k, 3):
                a[i][c] -= m * a[k][c]
            b[i] -= m * b[k]
    for i in range(2, -1, -1):
        s = 0.0
        for c in range(i + 1, 3):
            s += a[i][c] * d[c]
        d[i] = (b[i] - s) / a[i][i]
    return True


def newton(x, y, z, root):
    """Newton from (x, y, z); True, with the root in `root`, if it converged."""
    f = [0.0] * 3
    j = [[0.0] * 3 for _ in range(3)]
    d = [0.0] * 3
    for _ in range(STEPS):
        residual(x, y, z, f)
        jacobian(x, y, z, j)
        if not solve(j, f, d):
            return False
        x -= d[0]
        y -= d[1]
        z -= d[2]
        if abs(x) > BOUND or abs(y) > BOUND or abs(z) > BOUND:
            return False
        if abs(d[0]) < TOLERANCE and abs(d[1]) < TOLERANCE \
                and abs(d[2]) < TOLERANCE:
            root[0] = x
            root[1] = y
            root[2] = z
            return True
    return False


def lattice(side):
    """Newton from every lattice point: converged starts, sum of their roots."""
    converged = 0
    total = 0.0
    root = [0.0] * 3
    for l in range(side):
        z = -2.0 + 4.0 * (l + 0.5) / side
        for jj in range(side):
            y = -2.0 + 4.0 * (jj + 0.5) / side
            for i in range(side):
                x = -2.0 + 4.0 * (i + 0.5) / side
                if newton(x, y, z, root):
                    converged += 1
                    total += root[0] + root[1] + root[2]
    return converged, total


def main():
    side = int(sys.argv[1])
    trials = int(sys.argv[2])
    best = math.inf
    converged = 0
    total = 0.0
    for _ in range(trials):
        started = time.perf_counter()
        converged, total = lattice(side)
        best = min(best, time.perf_counter() - started)
    root = [0.0] * 3
    newton(0.1, 0.1, -0.1, root)
    print("seconds %.6g" % best)
    print(converged)
    print(int(total * 1.0e9))
    print(int(root[0] * 1.0e9))
    print(int(root[1] * 1.0e9))
    print(int(root[2] * 1.0e9))


if __name__ == "__main__":
    main()
