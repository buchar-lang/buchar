#!/usr/bin/env python3
# SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
# SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception

"""The Mandelbrot set on a grid - the Python lane.

ONE PROGRAM, SEVERAL LANGUAGES. mandelbrot.bu, mandelbrot.cpp and this file are
the same algorithm, loop for loop, so the figure measures how each language
executes it. mandelbrot_reference.py is the same iteration over NumPy complex
arrays, a labelled reference row.

THE PROBLEM. The Computer Language Benchmarks Game's mandelbrot without its bit
packing: an n x n grid over [-1.5, 0.5] x [-1, 1], the point in column x and
row y being

    c = (2 x / n - 1.5) + (2 y / n - 1) i

each coordinate computed as (2.0 * x) / n, then the offset. From z = 0, each
of at most 50 iterations computes z = z * z + c with the language's own complex
type, and the point escapes at the first iteration k, counted from 1, after
which |z|^2 > 4. The test is the squared magnitude, re * re + im * im, never
abs(z) > 2: a square root rounds, and a point on the boundary would escape one
iteration earlier in one lane than in another.

THE ANSWER is two integers: the number of points that never escape, and the sum
of k over the points that do. The second is the stricter check - one point
escaping an iteration early changes it, where it may leave the first alone.

Usage: mandelbrot.py <n> <trials>
Prints `seconds <smallest trial>` and then the two counts.
"""

import math
import sys
import time

ITERATIONS = 50
LIMIT = 4.0


def mandelbrot(n):
    inside = 0
    escapes = 0
    for y in range(n):
        ci = 2.0 * y / n - 1.0
        for x in range(n):
            c = complex(2.0 * x / n - 1.5, ci)
            z = 0j
            escaped = False
            for k in range(1, ITERATIONS + 1):
                z = z * z + c
                if z.real * z.real + z.imag * z.imag > LIMIT:
                    escapes += k
                    escaped = True
                    break
            if not escaped:
                inside += 1
    return inside, escapes


def main():
    n = int(sys.argv[1])
    trials = int(sys.argv[2])
    best = math.inf
    inside, escapes = 0, 0
    for _ in range(trials):
        started = time.perf_counter()
        inside, escapes = mandelbrot(n)
        best = min(best, time.perf_counter() - started)
    print("seconds %.6g" % best)
    print(inside, escapes)


if __name__ == "__main__":
    main()
