#!/usr/bin/env python3
# SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
# SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception

"""The spectral norm of an infinite matrix - the Python lane.

ONE PROGRAM, SEVERAL LANGUAGES. spectralnorm.bu, spectralnorm.cpp and this file
are the same algorithm, loop for loop, so the figure measures how each language
executes it. spectralnorm_reference.py is the same iteration with the matrix
held by NumPy and multiplied by its BLAS, a labelled reference row.

THE PROBLEM. The Computer Language Benchmarks Game's spectral-norm: the largest
singular value of the infinite matrix

    A[i][j] = 1 / ((i + j) (i + j + 1) / 2 + i + 1)

truncated to n x n. The matrix is never stored: eval_a computes one element,
and is called for every element of every product - which is what the benchmark
measures, since a compiler that inlines it removes the call from the hot loop.
The denominator is an integer, computed exactly, and divided into 1.0 once.

THE ITERATION. u starts as all ones. Each of the 10 steps computes
v = A^T A u and then u = A^T A v, each product as A times the vector followed
by A^T times the result, every sum taken in index order. The answer is
sqrt(u.v / v.v).

THE ANSWER is printed as int(x * 10^15): BUCHAR prints a float with six
significant digits and has no format with more. The published value at
n = 100 is 1.274219991.

Usage: spectralnorm.py <n> <trials>
Prints `seconds <smallest trial>` and then the answer.
"""

import math
import sys
import time

STEPS = 10


def eval_a(i, j):
    return 1.0 / (((i + j) * (i + j + 1) >> 1) + i + 1)


def multiply_av(u, v):
    n = len(u)
    for i in range(n):
        s = 0.0
        for j in range(n):
            s += eval_a(i, j) * u[j]
        v[i] = s


def multiply_atv(u, v):
    n = len(u)
    for i in range(n):
        s = 0.0
        for j in range(n):
            s += eval_a(j, i) * u[j]
        v[i] = s


def multiply_atav(u, v, tmp):
    multiply_av(u, tmp)
    multiply_atv(tmp, v)


def spectral_norm(n):
    u = [1.0] * n
    v = [0.0] * n
    tmp = [0.0] * n
    for _ in range(STEPS):
        multiply_atav(u, v, tmp)
        multiply_atav(v, u, tmp)
    vbv = 0.0
    vv = 0.0
    for i in range(n):
        vbv += u[i] * v[i]
        vv += v[i] * v[i]
    return math.sqrt(vbv / vv)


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
