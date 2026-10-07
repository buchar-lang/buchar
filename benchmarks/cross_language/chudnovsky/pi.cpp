// =============================================
// File: benchmarks\cross_language\chudnovsky\pi.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCHAR's Universal Computational Hammer for Analysis and Research

// pi.cpp - pi by the Chudnovsky series, the C++ lane.
//
// ONE PROGRAM, THREE LANGUAGES. pi.bu, pi.py and this file are the same
// algorithm over the same hand-written bignum, function for function and loop
// for loop; pi.py's docstring describes it. Nothing here reaches for a faster
// idiom the other lanes lack - no 128-bit product, no intrinsic, no library
// bignum - because the figure is meant to measure code generation.
//
// Usage: pi <digits> <trials>
// Prints `seconds <smallest trial>` and then the digits of
// floor(pi * 10^digits), nine per line after a first line holding `3`.

#include <algorithm>
#include <chrono>
#include <cmath>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <string>
#include <utility>
#include <vector>

namespace {

using limbs = std::vector<std::int64_t>;

const std::int64_t BASE = 1000000000;
const std::int64_t KARATSUBA_LIMBS = 32;
const std::int64_t GUARD_LIMBS = 3;
const double DIGITS_PER_TERM = 14.181647462725477;

// -- magnitudes ---------------------------------------------------------------

limbs trim(limbs a) {
  std::size_t n = a.size();
  while (n > 1 && a[n - 1] == 0)
    --n;
  a.resize(n);
  return a;
}

limbs from_int(std::int64_t v) {
  limbs r{v % BASE};
  v /= BASE;
  while (v > 0) {
    r.push_back(v % BASE);
    v /= BASE;
  }
  return r;
}

int compare(const limbs &a, const limbs &b) {
  if (a.size() != b.size())
    return a.size() > b.size() ? 1 : -1;
  for (std::int64_t i = std::int64_t(a.size()) - 1; i >= 0; --i)
    if (a[i] != b[i])
      return a[i] > b[i] ? 1 : -1;
  return 0;
}

limbs add(const limbs &x, const limbs &y) {
  const limbs &a = x.size() < y.size() ? y : x;
  const limbs &b = x.size() < y.size() ? x : y;
  const std::int64_t na = a.size();
  const std::int64_t nb = b.size();
  limbs r(na + 1, 0);
  std::int64_t carry = 0;
  for (std::int64_t i = 0; i < na; ++i) {
    std::int64_t s = a[i] + carry;
    if (i < nb)
      s += b[i];
    if (s >= BASE) {
      r[i] = s - BASE;
      carry = 1;
    } else {
      r[i] = s;
      carry = 0;
    }
  }
  r[na] = carry;
  return trim(std::move(r));
}

// a - b, for a >= b.
limbs subtract(const limbs &a, const limbs &b) {
  const std::int64_t na = a.size();
  const std::int64_t nb = b.size();
  limbs r(na, 0);
  std::int64_t borrow = 0;
  for (std::int64_t i = 0; i < na; ++i) {
    std::int64_t s = a[i] - borrow;
    if (i < nb)
      s -= b[i];
    if (s < 0) {
      r[i] = s + BASE;
      borrow = 1;
    } else {
      r[i] = s;
      borrow = 0;
    }
  }
  return trim(std::move(r));
}

// a * s, for 0 <= s < 9 * 10^9.
limbs multiply_small(const limbs &a, std::int64_t s) {
  const std::int64_t n = a.size();
  limbs r(n + 2, 0);
  std::int64_t carry = 0;
  for (std::int64_t i = 0; i < n; ++i) {
    const std::int64_t t = a[i] * s + carry;
    r[i] = t % BASE;
    carry = t / BASE;
  }
  r[n] = carry % BASE;
  r[n + 1] = carry / BASE;
  return trim(std::move(r));
}

// floor(a / d), for 0 < d < 9 * 10^9.
limbs divide_small(const limbs &a, std::int64_t d) {
  const std::int64_t n = a.size();
  limbs r(n, 0);
  std::int64_t rest = 0;
  for (std::int64_t i = n - 1; i >= 0; --i) {
    const std::int64_t t = rest * BASE + a[i];
    r[i] = t / d;
    rest = t % d;
  }
  return trim(std::move(r));
}

// Limbs [lo, hi) of a, as a magnitude.
limbs part(const limbs &a, std::int64_t lo, std::int64_t hi) {
  if (hi > std::int64_t(a.size()))
    hi = a.size();
  if (lo >= hi)
    return limbs{0};
  limbs r(hi - lo, 0);
  for (std::int64_t i = 0; i < hi - lo; ++i)
    r[i] = a[lo + i];
  return trim(std::move(r));
}

// a * BASE^k.
limbs shift_up(const limbs &a, std::int64_t k) {
  const std::int64_t n = a.size();
  limbs r(n + k, 0);
  for (std::int64_t i = 0; i < n; ++i)
    r[i + k] = a[i];
  return trim(std::move(r));
}

// floor(a / BASE^k).
limbs shift_down(const limbs &a, std::int64_t k) {
  return part(a, k, a.size());
}

// r += x * BASE^offset, in place; r is long enough to hold the sum.
void add_into(limbs &r, const limbs &x, std::int64_t offset) {
  const std::int64_t n = x.size();
  std::int64_t carry = 0;
  for (std::int64_t i = 0; i < n || carry > 0; ++i) {
    std::int64_t s = r[offset + i] + carry;
    if (i < n)
      s += x[i];
    if (s >= BASE) {
      r[offset + i] = s - BASE;
      carry = 1;
    } else {
      r[offset + i] = s;
      carry = 0;
    }
  }
}

limbs schoolbook(const limbs &a, const limbs &b) {
  const std::int64_t na = a.size();
  const std::int64_t nb = b.size();
  limbs r(na + nb, 0);
  for (std::int64_t i = 0; i < na; ++i) {
    std::int64_t carry = 0;
    const std::int64_t ai = a[i];
    for (std::int64_t j = 0; j < nb; ++j) {
      const std::int64_t t = r[i + j] + ai * b[j] + carry;
      r[i + j] = t % BASE;
      carry = t / BASE;
    }
    r[i + nb] = carry;
  }
  return trim(std::move(r));
}

limbs multiply(const limbs &x, const limbs &y) {
  const std::int64_t na = x.size();
  const std::int64_t nb = y.size();
  if (na < KARATSUBA_LIMBS || nb < KARATSUBA_LIMBS)
    return schoolbook(x, y);
  const std::int64_t m = std::max(na, nb) / 2;
  limbs r(na + nb, 0);
  if (na <= m || nb <= m) {
    // The shorter operand fits below the split, so only the longer splits.
    const limbs &a = na < nb ? y : x;
    const limbs &b = na < nb ? x : y;
    add_into(r, multiply(part(a, 0, m), b), 0);
    add_into(r, multiply(part(a, m, a.size()), b), m);
    return trim(std::move(r));
  }
  const limbs a0 = part(x, 0, m);
  const limbs a1 = part(x, m, na);
  const limbs b0 = part(y, 0, m);
  const limbs b1 = part(y, m, nb);
  const limbs z0 = multiply(a0, b0);
  const limbs z2 = multiply(a1, b1);
  const limbs z1 =
      subtract(subtract(multiply(add(a0, a1), add(b0, b1)), z0), z2);
  add_into(r, z0, 0);
  add_into(r, z1, m);
  add_into(r, z2, 2 * m);
  return trim(std::move(r));
}

// (sa a) + (sb b) into r and its sign; zero is positive.
void signed_add(const limbs &a, int sa, const limbs &b, int sb, limbs &r,
                int &sr) {
  if (sa == sb) {
    r = add(a, b);
    sr = sa;
  } else if (compare(a, b) >= 0) {
    r = subtract(a, b);
    sr = sa;
  } else {
    r = subtract(b, a);
    sr = sb;
  }
}

// -- the series ---------------------------------------------------------------

// P, Q, |T| and the sign of T, over the terms in [a, b).
void split(std::int64_t a, std::int64_t b, limbs &p, limbs &q, limbs &t,
           int &s) {
  if (b - a == 1) {
    if (a == 0) {
      p = limbs{1};
      q = limbs{1};
    } else {
      p = from_int((6 * a - 5) * (2 * a - 1) * (6 * a - 1));
      q = from_int(a * a * a);
      q = multiply_small(q, 640320);
      q = multiply_small(q, 640320);
      q = multiply_small(q, 26680);
    }
    t = multiply(p, from_int(13591409 + 545140134 * a));
    s = a % 2 == 1 ? -1 : 1;
    return;
  }
  const std::int64_t m = (a + b) / 2;
  limbs p_am, q_am, t_am, p_mb, q_mb, t_mb;
  int s_am = 1;
  int s_mb = 1;
  split(a, m, p_am, q_am, t_am, s_am);
  split(m, b, p_mb, q_mb, t_mb, s_mb);
  signed_add(multiply(q_mb, t_am), s_am, multiply(p_am, t_mb), s_mb, t, s);
  p = multiply(p_am, p_mb);
  q = multiply(q_am, q_mb);
}

// -- fixed point --------------------------------------------------------------

// Increasing precisions ending at w, each a little over half the next.
std::vector<std::int64_t> schedule(std::int64_t w) {
  std::vector<std::int64_t> steps{w};
  std::int64_t p = w;
  while (p > 4) {
    p = p / 2 + 2;
    steps.push_back(p);
  }
  steps.push_back(steps.back());
  steps.push_back(steps.back());
  std::reverse(steps.begin(), steps.end());
  return steps;
}

// f >= 0 to p fractional limbs; the float fixes about two of them.
limbs from_float(double f, std::int64_t p) {
  limbs r(p + 1, 0);
  const std::int64_t whole = std::int64_t(f);
  r[p] = whole;
  double rest = (f - double(whole)) * double(BASE);
  if (p >= 1) {
    r[p - 1] = std::int64_t(rest);
    rest = (rest - double(std::int64_t(rest))) * double(BASE);
  }
  if (p >= 2)
    r[p - 2] = std::int64_t(rest);
  return trim(std::move(r));
}

// a * BASE^k, for k of either sign.
limbs rescale(const limbs &a, std::int64_t k) {
  if (k >= 0)
    return shift_up(a, k);
  return shift_down(a, -k);
}

// BASE^top / t to w fractional limbs, top being len(t) - 1.
limbs reciprocal(const limbs &t, std::int64_t w) {
  const std::int64_t top = std::int64_t(t.size()) - 1;
  double lead = double(t[top]);
  if (top >= 1)
    lead += double(t[top - 1]) / double(BASE);
  const std::vector<std::int64_t> steps = schedule(w);
  std::int64_t p = steps[0];
  limbs x = from_float(1.0 / lead, p);
  for (const std::int64_t q : steps) {
    x = shift_up(x, q - p);
    p = q;
    const limbs v = rescale(t, p - top);
    const limbs two = shift_up(limbs{2}, p);
    x = shift_down(
        multiply(x, subtract(two, shift_down(multiply(v, x), p))), p);
  }
  return x;
}

// 1/sqrt(c) to w fractional limbs, for a small integer c.
limbs inverse_root(std::int64_t c, std::int64_t w) {
  const std::vector<std::int64_t> steps = schedule(w);
  std::int64_t p = steps[0];
  limbs y = from_float(1.0 / std::sqrt(double(c)), p);
  for (const std::int64_t q : steps) {
    y = shift_up(y, q - p);
    p = q;
    const limbs y2 = shift_down(multiply(y, y), p);
    const limbs three = shift_up(limbs{3}, p);
    y = divide_small(
        shift_down(multiply(y, subtract(three, multiply_small(y2, c))), p),
        2);
  }
  return y;
}

// floor(pi * BASE^f) with f = ceil(digits / 9), plus guard error.
limbs pi_limbs(std::int64_t digits) {
  const std::int64_t terms = std::int64_t(double(digits) / DIGITS_PER_TERM) + 1;
  limbs p, q, t;
  int s = 1;
  split(0, terms, p, q, t, s);
  const std::int64_t f = (digits + 8) / 9;
  const std::int64_t w = f + GUARD_LIMBS;
  const std::int64_t top = std::int64_t(t.size()) - 1;
  const limbs ratio =
      shift_down(multiply(rescale(q, w - top), reciprocal(t, w)), w);
  const limbs root = multiply_small(inverse_root(10005, w), 10005);
  const limbs scaled =
      multiply_small(shift_down(multiply(root, ratio), w), 426880);
  return shift_down(scaled, w - f);
}

} // namespace

int main(int argc, char **argv) {
  if (argc < 3) {
    std::fprintf(stderr, "usage: pi <digits> <trials>\n");
    return 2;
  }
  const std::int64_t digits = std::atoll(argv[1]);
  const std::int64_t trials = std::atoll(argv[2]);
  double best = HUGE_VAL;
  limbs scaled{0};
  for (std::int64_t trial = 0; trial < trials; ++trial) {
    const auto started = std::chrono::steady_clock::now();
    scaled = pi_limbs(digits);
    const std::chrono::duration<double> took =
        std::chrono::steady_clock::now() - started;
    best = std::min(best, took.count());
  }
  std::printf("seconds %.6g\n", best);
  const std::int64_t f = (digits + 8) / 9;
  std::printf("%lld\n", static_cast<long long>(scaled[f]));
  for (std::int64_t i = f - 1; i >= 0; --i) {
    char chunk[16];
    std::snprintf(chunk, sizeof chunk, "%09lld", static_cast<long long>(scaled[i]));
    std::string text(chunk);
    if (i == 0)
      text.resize(digits - 9 * (f - 1));
    std::printf("%s\n", text.c_str());
  }
  return 0;
}
