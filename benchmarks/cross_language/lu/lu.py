#!/usr/bin/env python3
# SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
# SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception

"""LU factorisation without pivoting - the Python lane.

ONE PROGRAM, SEVERAL LANGUAGES. lu.bu, lu.cpp and this file are the same
triple loop, so the figure measures how each language executes it.
lu_reference.py is the same factorisation as NumPy row and rank-1 updates, a
labelled reference row.

THE MATRIX. It is n x n, filled by matmul's rule with seed 2,

    fill(n, 2)[i, j] = float((7 i + 3 j + 2) % 10 + 1)

and then each diagonal entry is replaced by the sum of the absolute values of
its row, the diagonal entry included, plus 1. That makes it strictly
diagonally dominant by rows, so Gaussian elimination needs no pivoting and
every pivot is far from zero. It is built before the timed trials.

THE FACTORISATION. A trial copies the matrix and factors the copy in place,
right looking: for each k, every row i below k first divides its entry in
column k by the pivot a[k][k], which becomes L's multiplier l, and then
subtracts l times row k of U from the rest of row i, j > k. Afterwards the
strict lower triangle holds L, whose unit diagonal is not stored, and the
upper triangle U. The innermost loop walks two rows with unit stride, and its
length shrinks with k: the work is about 2 n^3 / 3 operations, a third of a
product's.

THE ANSWER is one integer, a checksum of the factored matrix computed after
the timed trials, outside the bracket, in index order:

    sum over i, j of LU[i, j] * float((i + 2 j) % 5 + 1)

printed as int(sum * 10^6). Every entry goes through the same divisions and
subtractions in the same order in every lane, NumPy's included, so the
checksum is the same to the last bit.

Usage: lu.py <n> <trials>
Prints `seconds <smallest trial>` and then the checksum.
"""

import math
import sys
import time


def fill(n, seed):
    return [[float((7 * i + 3 * j + seed) % 10 + 1) for j in range(n)]
            for i in range(n)]


def dominant(n):
    m = fill(n, 2)
    for i in range(n):
        row = 0.0
        for j in range(n):
            row += abs(m[i][j])
        m[i][i] = row + 1.0
    return m


def factor_inplace(a, n):
    for k in range(n):
        for i in range(k + 1, n):
            a[i][k] = a[i][k] / a[k][k]
            l = a[i][k]
            for j in range(k + 1, n):
                a[i][j] = a[i][j] - l * a[k][j]


def checksum(m, n):
    total = 0.0
    for i in range(n):
        for j in range(n):
            total += m[i][j] * float((i + 2 * j) % 5 + 1)
    return total


def main():
    n = int(sys.argv[1])
    trials = int(sys.argv[2])
    a = dominant(n)
    best = math.inf
    factors = []
    for _ in range(trials):
        started = time.perf_counter()
        factors = [row[:] for row in a]
        factor_inplace(factors, n)
        best = min(best, time.perf_counter() - started)
    print("seconds %.6g" % best)
    print(int(checksum(factors, n) * 1.0e6))


if __name__ == "__main__":
    main()
