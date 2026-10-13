#!/usr/bin/env python3
# SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
# SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception

"""LU factorisation without pivoting in NumPy - the reference row.

THIS IS THE REFERENCE ROW, NOT A LANE. Each step k is two array operations: the
column below the pivot is divided by it, and the outer product of that column
and row k of U is subtracted from the trailing block. That is how a NumPy
programmer writes elimination without pivoting, and its time says where the
library stands. It is not the program the lanes run - they update one row at a
time - and the driver never ranks it with them. Its other job is correctness:
every lane's checksum is compared with this one (DG-BENCHMARK-6-A).

THE SAME BITS. numpy.outer forms each product l * a[k, j] exactly as the lanes
do, and the subtraction is the lanes' subtraction; nothing is fused. An entry
of the factored matrix therefore goes through the same operations in the same
order of k as in the loops, and the checksum, computed by lu.py's plain loop,
is equal to the last bit. LAPACK's factorisation would not do: it pivots, and
its blocked updates add the products in another order.

TUNED AS A NUMPY PROGRAMMER WOULD TUNE IT. The outer product is written into
one buffer allocated per factorisation, through numpy.outer's `out`, rather
than into a new array at every step. On the reference machine that ran 1.3x
to 1.4x faster at n = 300 and 1000, and 10% slower at n = 100; broadcasting
the product instead fell between the two.

Usage: lu_reference.py <n> <trials>
Prints what lu.py prints.
"""

import math
import sys
import time

import numpy


def fill(n, seed):
    i = numpy.arange(n, dtype=numpy.int64)[:, None]
    j = numpy.arange(n, dtype=numpy.int64)[None, :]
    return ((7 * i + 3 * j + seed) % 10 + 1).astype(numpy.float64)


def dominant(n):
    m = fill(n, 2)
    rows = m.tolist()
    for i in range(n):
        row = 0.0
        for j in range(n):
            row += abs(rows[i][j])
        m[i, i] = row + 1.0
    return m


def factor_inplace(a, n):
    product = numpy.empty((n, n))
    for k in range(n - 1):
        a[k + 1:, k] /= a[k, k]
        update = product[:n - k - 1, :n - k - 1]
        numpy.outer(a[k + 1:, k], a[k, k + 1:], out=update)
        a[k + 1:, k + 1:] -= update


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
    a = dominant(n)
    best = math.inf
    factors = None
    for _ in range(trials):
        started = time.perf_counter()
        factors = a.copy()
        factor_inplace(factors, n)
        best = min(best, time.perf_counter() - started)
    print("seconds %.6g" % best)
    print(int(checksum(factors, n) * 1.0e6))


if __name__ == "__main__":
    main()
