#!/usr/bin/env python3
# SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
# SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception

"""The dense matrix product C = A B in NumPy - the reference row.

THIS IS THE REFERENCE ROW, NOT A LANE. The product is NumPy's `a @ b`, which
hands the matrices to the BLAS NumPy was built with - a tuned, blocked,
vectorized and possibly multi-threaded routine - so its time says where a
tuned library stands. It is not the program the lanes run, and the driver
never ranks it with them. Its other job is correctness: every lane's checksum
is compared with this one.

THE SAME ANSWER IN ANOTHER ORDER. A BLAS sums each entry of C in an order of
its own, not the lanes' p = 0, 1, ..., n - 1. Every entry is an integer no
larger than 100 n and every partial sum is exact, so the order does not change
a bit of C, and the checksum, computed by matmul.py's plain loop, is equal.

Usage: matmul_reference.py <n> <trials>
Prints what matmul.py prints.
"""

import math
import sys
import time

import numpy


def fill(n, seed):
    i = numpy.arange(n, dtype=numpy.int64)[:, None]
    j = numpy.arange(n, dtype=numpy.int64)[None, :]
    return ((7 * i + 3 * j + seed) % 10 + 1).astype(numpy.float64)


def checksum(m, n):
    rows = m.tolist()
    total = 0.0
    for i in range(n):
        for j in range(n):
            total += rows[i][j] * float((i + 2 * j) % 5 + 1)
    return total


def main():
    n = int(sys.argv[1])
    trials = int(sys.argv[2])
    a = fill(n, 1)
    b = fill(n, 4)
    best = math.inf
    c = None
    for _ in range(trials):
        started = time.perf_counter()
        c = a @ b
        best = min(best, time.perf_counter() - started)
    print("seconds %.6g" % best)
    print(int(checksum(c, n)))


if __name__ == "__main__":
    main()
