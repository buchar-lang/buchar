#!/usr/bin/env python3
# SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
# SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception

"""The spectral norm with the matrix in NumPy - the reference row.

THIS IS THE REFERENCE ROW, NOT A LANE. The matrix is built once per trial as a
NumPy array and every product is A @ x or A.T @ x, evaluated by NumPy's BLAS,
so its time says where a tuned library stands. It is not the program the lanes
run - they compute each element when they need it and store none - and the
driver never ranks it with them. Its other job is correctness: every lane's
answer is compared with this one.

The elements are spectralnorm.py's, with the integer denominator computed
exactly, but a BLAS product sums in its own order, so the answer differs from
the lanes' in its last bits. The driver's tolerance absorbs that.

Usage: spectralnorm_reference.py <n> <trials>
Prints what spectralnorm.py prints.
"""

import math
import sys
import time

import numpy

STEPS = 10


def spectral_norm(n):
    i = numpy.arange(n, dtype=numpy.int64)[:, None]
    j = numpy.arange(n, dtype=numpy.int64)[None, :]
    a = 1.0 / ((i + j) * (i + j + 1) // 2 + i + 1)
    u = numpy.ones(n)
    v = u
    for _ in range(STEPS):
        v = a.T @ (a @ u)
        u = a.T @ (a @ v)
    return math.sqrt(float(u @ v) / float(v @ v))


def main():
    n = int(sys.argv[1])
    trials = int(sys.argv[2])
    best = math.inf
    answer = 0.0
    for _ in range(trials):
        started = time.perf_counter()
        answer = spectral_norm(n)
        best = min(best, time.perf_counter() - started)
    print("seconds %.6g" % best)
    print(int(answer * 1.0e15))


if __name__ == "__main__":
    main()
