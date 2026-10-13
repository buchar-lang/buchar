#!/usr/bin/env python3
# SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
# SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception

"""The dense matrix product C = A B - the Python lane.

ONE PROGRAM, SEVERAL LANGUAGES. matmul.bu, matmul.cpp and this file are the
same triple loop, so the figure measures how each language executes it.
matmul_operator.bu is BUCHAR's own product, `a * b`, as a second BUCHAR lane,
and matmul_reference.py is NumPy's `a @ b`, a labelled reference row.

THE MATRICES. Both factors are n x n and filled by one rule,

    fill(n, seed)[i, j] = float((7 i + 3 j + seed) % 10 + 1)

with A = fill(n, 1) and B = fill(n, 4): the values 1 to 10, never zero, so no
product skips a row because an entry is zero. Every entry of C is an integer
no larger than 100 n, so every lane computes it exactly, in any order.

THE PRODUCT. A trial is one call that allocates C, zeroed, and fills it in
i-k-j order: for each row i and each p, a[i][p] is read once and its multiple
of row p of B is added to row i of C. The innermost loop walks a row of B and a
row of C with unit stride, the order in which a compiler can vectorize it.

THE ANSWER is one integer, a checksum of C computed after the timed trials,
outside the bracket, in index order:

    sum over i, j of C[i, j] * float((i + 2 j) % 5 + 1)

printed with int(). It is exact - every term and every partial sum is an
integer below 2^53 at n = 1000 - so a lane agrees with the reference or it
does not.

Usage: matmul.py <n> <trials>
Prints `seconds <smallest trial>` and then the checksum.
"""

import math
import sys
import time


def fill(n, seed):
    return [[float((7 * i + 3 * j + seed) % 10 + 1) for j in range(n)]
            for i in range(n)]


def multiply(a, b, n):
    c = [[0.0] * n for _ in range(n)]
    for i in range(n):
        for p in range(n):
            aip = a[i][p]
            for j in range(n):
                c[i][j] += aip * b[p][j]
    return c


def checksum(m, n):
    total = 0.0
    for i in range(n):
        for j in range(n):
            total += m[i][j] * float((i + 2 * j) % 5 + 1)
    return total


def main():
    n = int(sys.argv[1])
    trials = int(sys.argv[2])
    a = fill(n, 1)
    b = fill(n, 4)
    best = math.inf
    c = []
    for _ in range(trials):
        started = time.perf_counter()
        c = multiply(a, b, n)
        best = min(best, time.perf_counter() - started)
    print("seconds %.6g" % best)
    print(int(checksum(c, n)))


if __name__ == "__main__":
    main()
