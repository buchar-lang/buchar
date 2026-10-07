#!/usr/bin/env python3
# SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
# SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception

"""Pi by the Chudnovsky series over Python's built-in integers.

THIS IS THE REFERENCE ROW, NOT A LANE. Python's `int` is a C library with
Karatsuba multiplication and subquadratic conversions, so its time says where a
tuned bignum stands. It is not the program the lanes run, and the driver never
ranks it with them. Its other job is correctness: every lane's digits are
compared with these, and these are checked against a constant.

It computes GUARD extra digits and truncates them, so the last reported digit
is a floor rather than whatever rounding error lands there.

Usage: pi_reference.py <digits> <trials>
Prints `seconds <smallest trial>` and then the digits of floor(pi * 10^digits).
"""

import math
import sys
import time

GUARD = 20
C3_OVER_24 = 640320 ** 3 // 24
DIGITS_PER_TERM = 14.181647462725477


def split(a, b):
    """P, Q, T of the terms in [a, b)."""
    if b - a == 1:
        if a == 0:
            p = q = 1
        else:
            p = (6 * a - 5) * (2 * a - 1) * (6 * a - 1)
            q = a * a * a * C3_OVER_24
        t = p * (13591409 + 545140134 * a)
        if a % 2 == 1:
            t = -t
        return p, q, t
    m = (a + b) // 2
    p_am, q_am, t_am = split(a, m)
    p_mb, q_mb, t_mb = split(m, b)
    return p_am * p_mb, q_am * q_mb, q_mb * t_am + p_am * t_mb


def pi_scaled(digits):
    """floor(pi * 10^digits)."""
    work = digits + GUARD
    terms = int(work / DIGITS_PER_TERM) + 1
    _, q, t = split(0, terms)
    one = 10 ** work
    root = math.isqrt(10005 * one * one)
    return (q * 426880 * root) // t // 10 ** GUARD


def main():
    digits = int(sys.argv[1])
    trials = int(sys.argv[2])
    sys.set_int_max_str_digits(0)
    best = math.inf
    value = 0
    for _ in range(trials):
        started = time.perf_counter()
        value = pi_scaled(digits)
        best = min(best, time.perf_counter() - started)
    print("seconds %.6g" % best)
    print(value)


if __name__ == "__main__":
    main()
