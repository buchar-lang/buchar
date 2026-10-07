#!/usr/bin/env python3
# SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
# SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception

"""Pi by the Chudnovsky series - the Python lane.

ONE PROGRAM, THREE LANGUAGES. pi.bu, pi.cpp and this file are the same
algorithm over the same hand-written bignum, function for function and loop for
loop, so the figure measures how each language executes it rather than which
bignum library it called. Python's own `int` is deliberately unused for the
arithmetic; pi_reference.py is where it runs, as a labelled reference row.

THE BIGNUM. A magnitude is a list of base-10^9 limbs, least significant first,
never empty and with no leading zero limb except for zero itself. Two limbs
multiply to less than 10^18, which fits a signed 64-bit integer, so the C++ and
BUCHAR lanes need no 128-bit product and no shift - BUCHAR has neither - and the
decimal digits fall straight out of the limbs. A sign is carried beside a
magnitude only where one can be negative, which is T alone.

THE FINAL STEP DIVIDES BY NOTHING. pi = 426880 sqrt(10005) Q / T, T already
holding the 13591409 of the first term, is evaluated in fixed point: a value x
is held as x * 10^(9 W) for W fractional limbs, so rescaling is dropping or
prepending whole limbs. Both 1/sqrt(10005) and 1/T come from Newton iterations
that double their precision each step, which use multiplication only.

Usage: pi.py <digits> <trials>
Prints `seconds <smallest trial>` and then the digits of floor(pi * 10^digits),
nine per line after a first line holding `3`.
"""

import math
import sys
import time

BASE = 1000000000
KARATSUBA_LIMBS = 32
GUARD_LIMBS = 3
DIGITS_PER_TERM = 14.181647462725477


# -- magnitudes ---------------------------------------------------------------

def trim(a):
    n = len(a)
    while n > 1 and a[n - 1] == 0:
        n -= 1
    del a[n:]
    return a


def from_int(v):
    r = [v % BASE]
    v //= BASE
    while v > 0:
        r.append(v % BASE)
        v //= BASE
    return r


def compare(a, b):
    if len(a) != len(b):
        return 1 if len(a) > len(b) else -1
    i = len(a) - 1
    while i >= 0:
        if a[i] != b[i]:
            return 1 if a[i] > b[i] else -1
        i -= 1
    return 0


def add(a, b):
    if len(a) < len(b):
        a, b = b, a
    na = len(a)
    nb = len(b)
    r = [0] * (na + 1)
    carry = 0
    for i in range(na):
        s = a[i] + carry
        if i < nb:
            s += b[i]
        if s >= BASE:
            r[i] = s - BASE
            carry = 1
        else:
            r[i] = s
            carry = 0
    r[na] = carry
    return trim(r)


def subtract(a, b):
    """a - b, for a >= b."""
    na = len(a)
    nb = len(b)
    r = [0] * na
    borrow = 0
    for i in range(na):
        s = a[i] - borrow
        if i < nb:
            s -= b[i]
        if s < 0:
            r[i] = s + BASE
            borrow = 1
        else:
            r[i] = s
            borrow = 0
    return trim(r)


def multiply_small(a, s):
    """a * s, for 0 <= s < 9 * 10^9."""
    n = len(a)
    r = [0] * (n + 2)
    carry = 0
    for i in range(n):
        t = a[i] * s + carry
        r[i] = t % BASE
        carry = t // BASE
    r[n] = carry % BASE
    r[n + 1] = carry // BASE
    return trim(r)


def divide_small(a, d):
    """floor(a / d), for 0 < d < 9 * 10^9."""
    n = len(a)
    r = [0] * n
    rest = 0
    i = n - 1
    while i >= 0:
        t = rest * BASE + a[i]
        r[i] = t // d
        rest = t % d
        i -= 1
    return trim(r)


def part(a, lo, hi):
    """Limbs [lo, hi) of a, as a magnitude."""
    if hi > len(a):
        hi = len(a)
    if lo >= hi:
        return [0]
    r = [0] * (hi - lo)
    for i in range(hi - lo):
        r[i] = a[lo + i]
    return trim(r)


def shift_up(a, k):
    """a * BASE^k."""
    n = len(a)
    r = [0] * (n + k)
    for i in range(n):
        r[i + k] = a[i]
    return trim(r)


def shift_down(a, k):
    """floor(a / BASE^k)."""
    return part(a, k, len(a))


def add_into(r, x, offset):
    """r += x * BASE^offset, in place; r is long enough to hold the sum."""
    n = len(x)
    carry = 0
    i = 0
    while i < n or carry > 0:
        s = r[offset + i] + carry
        if i < n:
            s += x[i]
        if s >= BASE:
            r[offset + i] = s - BASE
            carry = 1
        else:
            r[offset + i] = s
            carry = 0
        i += 1


def schoolbook(a, b):
    na = len(a)
    nb = len(b)
    r = [0] * (na + nb)
    for i in range(na):
        carry = 0
        ai = a[i]
        for j in range(nb):
            t = r[i + j] + ai * b[j] + carry
            r[i + j] = t % BASE
            carry = t // BASE
        r[i + nb] = carry
    return trim(r)


def multiply(a, b):
    na = len(a)
    nb = len(b)
    if na < KARATSUBA_LIMBS or nb < KARATSUBA_LIMBS:
        return schoolbook(a, b)
    m = max(na, nb) // 2
    r = [0] * (na + nb)
    if na <= m or nb <= m:
        # The shorter operand fits below the split, so only the longer splits.
        if na < nb:
            a, b = b, a
        add_into(r, multiply(part(a, 0, m), b), 0)
        add_into(r, multiply(part(a, m, len(a)), b), m)
        return trim(r)
    a0 = part(a, 0, m)
    a1 = part(a, m, na)
    b0 = part(b, 0, m)
    b1 = part(b, m, nb)
    z0 = multiply(a0, b0)
    z2 = multiply(a1, b1)
    z1 = subtract(subtract(multiply(add(a0, a1), add(b0, b1)), z0), z2)
    add_into(r, z0, 0)
    add_into(r, z1, m)
    add_into(r, z2, 2 * m)
    return trim(r)


def signed_add(a, sa, b, sb):
    """(sa a) + (sb b) as a magnitude and a sign; zero is positive."""
    if sa == sb:
        return add(a, b), sa
    if compare(a, b) >= 0:
        return subtract(a, b), sa
    return subtract(b, a), sb


# -- the series ---------------------------------------------------------------

def split(a, b):
    """P, Q, |T| and the sign of T, over the terms in [a, b)."""
    if b - a == 1:
        if a == 0:
            p = [1]
            q = [1]
        else:
            p = from_int((6 * a - 5) * (2 * a - 1) * (6 * a - 1))
            q = from_int(a * a * a)
            q = multiply_small(q, 640320)
            q = multiply_small(q, 640320)
            q = multiply_small(q, 26680)
        t = multiply(p, from_int(13591409 + 545140134 * a))
        return p, q, t, (-1 if a % 2 == 1 else 1)
    m = (a + b) // 2
    p_am, q_am, t_am, s_am = split(a, m)
    p_mb, q_mb, t_mb, s_mb = split(m, b)
    t, s = signed_add(multiply(q_mb, t_am), s_am, multiply(p_am, t_mb), s_mb)
    return multiply(p_am, p_mb), multiply(q_am, q_mb), t, s


# -- fixed point --------------------------------------------------------------

def schedule(w):
    """Increasing precisions ending at w, each a little over half the next."""
    steps = [w]
    p = w
    while p > 4:
        p = p // 2 + 2
        steps.append(p)
    steps.append(steps[-1])
    steps.append(steps[-1])
    steps.reverse()
    return steps


def from_float(f, p):
    """f >= 0 to p fractional limbs; the float fixes about two of them."""
    r = [0] * (p + 1)
    whole = int(f)
    r[p] = whole
    rest = (f - whole) * BASE
    if p >= 1:
        r[p - 1] = int(rest)
        rest = (rest - int(rest)) * BASE
    if p >= 2:
        r[p - 2] = int(rest)
    return trim(r)


def rescale(a, k):
    """a * BASE^k, for k of either sign."""
    if k >= 0:
        return shift_up(a, k)
    return shift_down(a, -k)


def reciprocal(t, w):
    """BASE^top / t to w fractional limbs, top being len(t) - 1."""
    top = len(t) - 1
    lead = t[top]
    if top >= 1:
        lead += t[top - 1] / BASE
    steps = schedule(w)
    p = steps[0]
    x = from_float(1.0 / lead, p)
    for q in steps:
        x = shift_up(x, q - p)
        p = q
        v = rescale(t, p - top)
        two = shift_up([2], p)
        x = shift_down(multiply(x, subtract(two, shift_down(multiply(v, x), p))), p)
    return x


def inverse_root(c, w):
    """1/sqrt(c) to w fractional limbs, for a small integer c."""
    steps = schedule(w)
    p = steps[0]
    y = from_float(1.0 / math.sqrt(c), p)
    for q in steps:
        y = shift_up(y, q - p)
        p = q
        y2 = shift_down(multiply(y, y), p)
        three = shift_up([3], p)
        y = divide_small(shift_down(multiply(y, subtract(three, multiply_small(y2, c))), p), 2)
    return y


def pi_limbs(digits):
    """floor(pi * BASE^f) with f = ceil(digits / 9), plus guard error."""
    terms = int(digits / DIGITS_PER_TERM) + 1
    _, q, t, _ = split(0, terms)
    f = (digits + 8) // 9
    w = f + GUARD_LIMBS
    top = len(t) - 1
    ratio = shift_down(multiply(rescale(q, w - top), reciprocal(t, w)), w)
    root = multiply_small(inverse_root(10005, w), 10005)
    scaled = multiply_small(shift_down(multiply(root, ratio), w), 426880)
    return shift_down(scaled, w - f)


def main():
    digits = int(sys.argv[1])
    trials = int(sys.argv[2])
    best = math.inf
    scaled = [0]
    for _ in range(trials):
        started = time.perf_counter()
        scaled = pi_limbs(digits)
        best = min(best, time.perf_counter() - started)
    print("seconds %.6g" % best)
    f = (digits + 8) // 9
    print(scaled[f])
    i = f - 1
    while i >= 0:
        chunk = str(scaled[i]).rjust(9, "0")
        if i == 0:
            chunk = chunk[:digits - 9 * (f - 1)]
        print(chunk)
        i -= 1


if __name__ == "__main__":
    main()
