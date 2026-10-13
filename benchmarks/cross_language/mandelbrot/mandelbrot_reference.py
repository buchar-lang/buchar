#!/usr/bin/env python3
# SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
# SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception

"""The Mandelbrot set over NumPy complex arrays - the reference row.

THIS IS THE REFERENCE ROW, NOT A LANE. The grid is a NumPy complex array and
every iteration is one array expression, z * z + c, over the points that have
not escaped, so its time says where a tuned library stands. It is not the
program the lanes run - they visit one point at a time and stop it at its own
escape - and the driver never ranks it with them. Its other job is
correctness: every lane's counts are compared with these.

THE SAME ARITHMETIC. A point's c is mandelbrot.py's, each coordinate computed as
(2.0 * x) / n and then offset, and z * z + c is NumPy's complex multiply and
add, which perform the lanes' operations in their order and fuse none. An
iteration squares and adds the components to test |z|^2 > 4, and keeps only
the points that stay inside, so a point that has escaped is never iterated
again.

TUNED AS A NUMPY PROGRAMMER WOULD TUNE IT. The multiply and the add write into
z in place, and the grid is swept in blocks of whole rows of about 2^14 points,
so each array is 256 KB and stays in cache across the 50 iterations. On the
reference machine that block ran 3x faster than 2^18 points and 1.4x faster
than 2^12 or 2^16; without blocks, the arrays at n = 4000 would be 256 MB each.

Usage: mandelbrot_reference.py <n> <trials>
Prints what mandelbrot.py prints.
"""

import math
import sys
import time

import numpy

ITERATIONS = 50
LIMIT = 4.0
BLOCK = 1 << 14


def mandelbrot(n):
    columns = 2.0 * numpy.arange(n, dtype=numpy.float64) / n - 1.5
    rows = 2.0 * numpy.arange(n, dtype=numpy.float64) / n - 1.0
    step = max(1, BLOCK // n)
    inside = 0
    escapes = 0
    for first in range(0, n, step):
        block = rows[first:first + step]
        c = numpy.empty((block.size, n), dtype=numpy.complex128)
        c.real = columns[None, :]
        c.imag = block[:, None]
        c = c.ravel()
        z = numpy.zeros_like(c)
        for k in range(1, ITERATIONS + 1):
            numpy.multiply(z, z, out=z)
            z += c
            zr = z.real
            zi = z.imag
            magnitude = zr * zr
            magnitude += zi * zi
            escaped = magnitude > LIMIT
            count = int(numpy.count_nonzero(escaped))
            if count:
                escapes += k * count
                stay = ~escaped
                z = z[stay]
                c = c[stay]
        inside += z.size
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
