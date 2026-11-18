/* =============================================
 * File: languages\buchar\runtime\buchar_bigint_rt.c
 * =============================================
 * This file is part of the Buchar and Bucle Project.
 * SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
 * SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
 * BUCHAR's Universal Computational Hammer for Analysis and Research
 *
 * Derivation: derived from Hacker's Delight's divmnu64 (H. S. Warren), for
 * divide_knuth alone: its names, its qhat correction loop and its
 * shift-by-zero cast are that routine's. The book's site published its code
 * under "You are free to use, copy, and distribute any of the code on this
 * web site, whether modified by you or not. You need not give attribution."
 * (hackersdelight.org/permissions.htm, read in the Wayback Machine's copy of
 * the site of 2019-09-16 on 2026-11-18; the domain has since changed hands).
 * Karatsuba multiplication and Burnikel and Ziegler's recursive division
 * (1998) are written from their published descriptions, and the rest is
 * original (re-audited for OTHER/IP-1).
 *
 * BUCHAR/5-38 - the arbitrary-precision integer `bigint`, as a runtime fragment.
 *
 * The arithmetic is this file's own (DG-5-38-A): a compiled program embeds its
 * runtime, and NOTICE-COMPILED-PROGRAM.txt promises the program's author no
 * obligation from this project, which a vendored LGPL or attribution-licensed
 * library would break.
 *
 * Representation (DG-5-38-B). A value is always one ARC object whose payload
 * is a signed limb count followed by the magnitude's limbs, least significant
 * first, 32 bits each:
 *
 *     { int64_t size; uint32_t limb[|size|]; }
 *
 * `size` carries the sign: zero has size 0, a negative value a negative size,
 * and the top limb of a non-zero value is never zero. 32-bit limbs keep every
 * product and every quotient digit inside uint64_t, so nothing here needs a
 * 128-bit type or a compiler-rt division helper.
 *
 * A value is immutable once built. Every operation returns a fresh object at
 * a reference count of one and never writes its operands, which is what lets a
 * copy be a retain, exactly as for `string`. A NULL handle is the value zero:
 * an ARC local the program declared without an initializer is zero-filled, and
 * reading one must mean something.
 *
 * Division truncates toward zero and the remainder takes the dividend's sign
 * (DG-5-38-D), as the 64-bit integer types do, so `a == (a // b) * b + a % b`.
 * Multiplication is schoolbook below KARATSUBA_LIMBS limbs and Karatsuba above
 * it. Division is Knuth's algorithm D up to BURNIKEL_ZIEGLER_LIMBS divisor
 * limbs and Burnikel and Ziegler's recursive division above (BUCHAR/5-45),
 * which costs a few Karatsuba products where algorithm D is quadratic.
 * Conversion to and from decimal text is quadratic, a base-10^9 digit at a
 * time.
 */

#include "bucle_rt_platform.h"
#include "bucle_rt_arc.h"
#include "bucle_rt_alloc.h"
#include "buchar_rt_abi.h"

typedef struct BigPayload {
  int64_t size;
  uint32_t limb[];
} BigPayload;

/* Below this many limbs in the shorter operand, schoolbook multiplication
 * beats Karatsuba's extra additions. */
#define KARATSUBA_LIMBS 40

/* Algorithm D divides a divisor of at most this many limbs, and is the
 * recursion's base case. Above it, Burnikel-Ziegler takes over unless the
 * quotient is shorter than BURNIKEL_ZIEGLER_QUOTIENT_LIMBS, where algorithm
 * D's cost, quotient limbs times divisor limbs, is already near linear. */
#define BURNIKEL_ZIEGLER_LIMBS 80
#define BURNIKEL_ZIEGLER_QUOTIENT_LIMBS 40

/* The magnitude of one decimal chunk: nine digits per 32-bit limb operation. */
#define DECIMAL_CHUNK 1000000000u
#define DECIMAL_CHUNK_DIGITS 9

/* ── ARC type registration ──────────────────────────────────────────────── */

/* The payload owns no sub-buffer, so the descriptor carries no destructor:
 * ARC frees the one block. */
static const BucleArcTypeDesc kBucharBigIntDesc = {
  "bigint",
  sizeof(int64_t),
  0, 0, 0, 0
};

static uint32_t kBucharBigIntTypeId = BUCLE_RT_ARC_UNREGISTERED;

void buchar_bigint_init(void) {
  if (kBucharBigIntTypeId != BUCLE_RT_ARC_UNREGISTERED) return;
  kBucharBigIntTypeId = bucle_arc_register_type((void*)&kBucharBigIntDesc);
}

/* ── payload access ─────────────────────────────────────────────────────── */

static int64_t abs_size(int64_t size) { return size < 0 ? -size : size; }

static int64_t value_size(const BucharBigInt* h) {
  return h ? ((const BigPayload*)h)->size : 0;
}

static const uint32_t* value_limbs(const BucharBigInt* h) {
  return h ? ((const BigPayload*)h)->limb : 0;
}

/* A fresh value with room for `limbs` limbs. Its size is set by `finish`. */
static BigPayload* new_value(int64_t limbs) {
  buchar_bigint_init();
  if (limbs < 0 || limbs > (INT64_C(1) << 40))
    bucle_rt_out_of_memory("bigint");
  BigPayload* p = (BigPayload*)bucle_arc_alloc_sized_checked(
      kBucharBigIntTypeId,
      (int64_t)sizeof(BigPayload) + limbs * (int64_t)sizeof(uint32_t),
      "bigint");
  p->size = 0;
  return p;
}

/* Drop leading zero limbs and stamp the sign. */
static BucharBigInt* finish(BigPayload* p, int64_t limbs, int negative) {
  while (limbs > 0 && p->limb[limbs - 1] == 0) --limbs;
  p->size = (negative && limbs > 0) ? -limbs : limbs;
  return (BucharBigInt*)p;
}

static int64_t normalized_length(const uint32_t* a, int64_t n) {
  while (n > 0 && a[n - 1] == 0) --n;
  return n;
}

static uint32_t* scratch(int64_t limbs) {
  return (uint32_t*)bucle_rt_alloc_n_checked(limbs > 0 ? limbs : 1,
                                             sizeof(uint32_t), "bigint");
}

static void copy_limbs(uint32_t* dst, const uint32_t* src, int64_t n) {
  if (n > 0) bucle_rt_copy(dst, src, (size_t)n * sizeof(uint32_t));
}

static void zero_limbs(uint32_t* dst, int64_t n) {
  if (n > 0) bucle_rt_zero(dst, (size_t)n * sizeof(uint32_t));
}

/* ── magnitude arithmetic ───────────────────────────────────────────────── */

static int magnitude_compare(const uint32_t* a, int64_t an,
                             const uint32_t* b, int64_t bn) {
  if (an != bn) return an < bn ? -1 : 1;
  for (int64_t i = an - 1; i >= 0; --i)
    if (a[i] != b[i]) return a[i] < b[i] ? -1 : 1;
  return 0;
}

/* r = a + b, with an >= bn; r holds an + 1 limbs. Returns the length. */
static int64_t magnitude_add(uint32_t* r, const uint32_t* a, int64_t an,
                             const uint32_t* b, int64_t bn) {
  uint64_t carry = 0;
  int64_t i = 0;
  for (; i < bn; ++i) {
    carry += (uint64_t)a[i] + b[i];
    r[i] = (uint32_t)carry;
    carry >>= 32;
  }
  for (; i < an; ++i) {
    carry += a[i];
    r[i] = (uint32_t)carry;
    carry >>= 32;
  }
  r[an] = (uint32_t)carry;
  return an + 1;
}

/* r = a - b, with a >= b in magnitude; r holds an limbs. */
static void magnitude_sub(uint32_t* r, const uint32_t* a, int64_t an,
                          const uint32_t* b, int64_t bn) {
  int64_t borrow = 0;
  int64_t i = 0;
  for (; i < bn; ++i) {
    const int64_t d = (int64_t)a[i] - (int64_t)b[i] - borrow;
    r[i] = (uint32_t)d;
    borrow = d < 0;
  }
  for (; i < an; ++i) {
    const int64_t d = (int64_t)a[i] - borrow;
    r[i] = (uint32_t)d;
    borrow = d < 0;
  }
}

/* a += b in place over an limbs, b of bn <= an limbs; returns the carry out. */
static uint32_t add_into(uint32_t* a, int64_t an, const uint32_t* b,
                         int64_t bn) {
  uint64_t carry = 0;
  int64_t i = 0;
  for (; i < bn; ++i) {
    carry += (uint64_t)a[i] + b[i];
    a[i] = (uint32_t)carry;
    carry >>= 32;
  }
  for (; carry && i < an; ++i) {
    carry += a[i];
    a[i] = (uint32_t)carry;
    carry >>= 32;
  }
  return (uint32_t)carry;
}

/* a -= b in place, a >= b; b of bn <= an limbs. */
static void sub_from(uint32_t* a, int64_t an, const uint32_t* b, int64_t bn) {
  int64_t borrow = 0;
  int64_t i = 0;
  for (; i < bn; ++i) {
    const int64_t d = (int64_t)a[i] - (int64_t)b[i] - borrow;
    a[i] = (uint32_t)d;
    borrow = d < 0;
  }
  for (; borrow && i < an; ++i) {
    const int64_t d = (int64_t)a[i] - borrow;
    a[i] = (uint32_t)d;
    borrow = d < 0;
  }
}

/* r = a * b over an + bn limbs, schoolbook. r must not alias a or b. */
static void multiply_schoolbook(uint32_t* r, const uint32_t* a, int64_t an,
                                const uint32_t* b, int64_t bn) {
  zero_limbs(r, an + bn);
  for (int64_t i = 0; i < an; ++i) {
    const uint64_t ai = a[i];
    if (ai == 0) continue;
    uint64_t carry = 0;
    for (int64_t j = 0; j < bn; ++j) {
      carry += ai * b[j] + r[i + j];
      r[i + j] = (uint32_t)carry;
      carry >>= 32;
    }
    r[i + bn] = (uint32_t)carry;
  }
}

static void multiply_magnitudes(uint32_t* r, const uint32_t* a, int64_t an,
                                const uint32_t* b, int64_t bn);

/* r = a * b for two operands of n limbs each, over 2n limbs (Karatsuba). */
static void multiply_karatsuba(uint32_t* r, const uint32_t* a,
                               const uint32_t* b, int64_t n) {
  if (n < KARATSUBA_LIMBS) {
    multiply_schoolbook(r, a, n, b, n);
    return;
  }
  const int64_t lo = n / 2;
  const int64_t hi = n - lo;
  /* z0 = a0 b0 into r[0, 2lo); z2 = a1 b1 into r[2lo, 2n). */
  multiply_karatsuba(r, a, b, lo);
  multiply_karatsuba(r + 2 * lo, a + lo, b + lo, hi);
  /* z1 = (a0 + a1)(b0 + b1) - z0 - z2, added at offset lo. */
  uint32_t* sa = scratch(hi + 1);
  uint32_t* sb = scratch(hi + 1);
  uint32_t* z1 = scratch(2 * hi + 2);
  copy_limbs(sa, a + lo, hi);
  sa[hi] = add_into(sa, hi, a, lo);
  copy_limbs(sb, b + lo, hi);
  sb[hi] = add_into(sb, hi, b, lo);
  multiply_magnitudes(z1, sa, hi + 1, sb, hi + 1);
  sub_from(z1, 2 * hi + 2, r, 2 * lo);
  sub_from(z1, 2 * hi + 2, r + 2 * lo, 2 * hi);
  (void)add_into(r + lo, 2 * n - lo, z1,
                 normalized_length(z1, 2 * hi + 2));
  bucle_rt_free(z1);
  bucle_rt_free(sb);
  bucle_rt_free(sa);
}

/* r = a * b over an + bn limbs, choosing the method. An unbalanced product is
 * cut into slices of the shorter operand's length, so Karatsuba always sees
 * two operands of one length. */
static void multiply_magnitudes(uint32_t* r, const uint32_t* a, int64_t an,
                                const uint32_t* b, int64_t bn) {
  if (an < bn) {
    const uint32_t* t = a; a = b; b = t;
    const int64_t tn = an; an = bn; bn = tn;
  }
  if (bn < KARATSUBA_LIMBS) {
    multiply_schoolbook(r, a, an, b, bn);
    return;
  }
  if (an == bn) {
    multiply_karatsuba(r, a, b, an);
    return;
  }
  zero_limbs(r, an + bn);
  uint32_t* part = scratch(2 * bn);
  for (int64_t offset = 0; offset < an; offset += bn) {
    const int64_t len = an - offset < bn ? an - offset : bn;
    if (len == bn)
      multiply_karatsuba(part, a + offset, b, bn);
    else
      multiply_magnitudes(part, b, bn, a + offset, len);
    (void)add_into(r + offset, an + bn - offset, part, len + bn);
  }
  bucle_rt_free(part);
}

/* q = a / d, returning a % d, for a one-limb divisor. q may alias a. */
static uint32_t divide_by_limb(uint32_t* q, const uint32_t* a, int64_t an,
                               uint32_t d) {
  uint64_t rem = 0;
  for (int64_t i = an - 1; i >= 0; --i) {
    const uint64_t cur = (rem << 32) | a[i];
    q[i] = (uint32_t)(cur / d);
    rem = cur % d;
  }
  return (uint32_t)rem;
}

static int leading_zeros(uint32_t x) {
  int n = 0;
  if (x == 0) return 32;
  while (!(x & 0x80000000u)) {
    x <<= 1;
    ++n;
  }
  return n;
}

/* Knuth's algorithm D. q = u / v over m - n + 1 limbs and r = u % v over n
 * limbs, for m >= n >= 2 and v[n - 1] != 0. Either output may be null. */
static void divide_knuth(uint32_t* q, uint32_t* r, const uint32_t* u,
                         int64_t m, const uint32_t* v, int64_t n) {
  const uint64_t base = UINT64_C(1) << 32;
  const int s = leading_zeros(v[n - 1]);
  uint32_t* vn = scratch(n);
  uint32_t* un = scratch(m + 1);
  for (int64_t i = n - 1; i > 0; --i)
    vn[i] = (uint32_t)(((uint64_t)v[i] << s) | ((uint64_t)v[i - 1] >> (32 - s)));
  vn[0] = (uint32_t)((uint64_t)v[0] << s);
  un[m] = (uint32_t)((uint64_t)u[m - 1] >> (32 - s));
  for (int64_t i = m - 1; i > 0; --i)
    un[i] = (uint32_t)(((uint64_t)u[i] << s) | ((uint64_t)u[i - 1] >> (32 - s)));
  un[0] = (uint32_t)((uint64_t)u[0] << s);

  for (int64_t j = m - n; j >= 0; --j) {
    const uint64_t numerator = ((uint64_t)un[j + n] << 32) | un[j + n - 1];
    uint64_t qhat = numerator / vn[n - 1];
    uint64_t rhat = numerator - qhat * vn[n - 1];
    while (qhat >= base
           || qhat * vn[n - 2] > ((rhat << 32) | un[j + n - 2])) {
      --qhat;
      rhat += vn[n - 1];
      if (rhat >= base) break;
    }
    /* Multiply and subtract. */
    int64_t borrow = 0;
    int64_t t = 0;
    for (int64_t i = 0; i < n; ++i) {
      const uint64_t p = qhat * vn[i];
      t = (int64_t)un[i + j] - borrow - (int64_t)(p & 0xFFFFFFFFu);
      un[i + j] = (uint32_t)t;
      borrow = (int64_t)(p >> 32) - (t >> 32);
    }
    t = (int64_t)un[j + n] - borrow;
    un[j + n] = (uint32_t)t;
    if (t < 0) {
      /* qhat was one too large: add the divisor back. */
      --qhat;
      uint64_t carry = 0;
      for (int64_t i = 0; i < n; ++i) {
        carry += (uint64_t)un[i + j] + vn[i];
        un[i + j] = (uint32_t)carry;
        carry >>= 32;
      }
      un[j + n] = (uint32_t)((uint64_t)un[j + n] + carry);
    }
    if (q) q[j] = (uint32_t)qhat;
  }
  if (r) {
    for (int64_t i = 0; i < n - 1; ++i)
      r[i] = (uint32_t)(((uint64_t)un[i] >> s)
                        | (((uint64_t)un[i + 1] << (32 - s)) & 0xFFFFFFFFu));
    r[n - 1] = (uint32_t)((uint64_t)un[n - 1] >> s);
  }
  bucle_rt_free(un);
  bucle_rt_free(vn);
}

/* ── Burnikel-Ziegler division ──────────────────────────────────────────── */

/* r = a << s over n limbs, for s in [0, 32); returns the bits shifted out. */
static uint32_t shift_left(uint32_t* r, const uint32_t* a, int64_t n, int s) {
  if (s == 0) {
    copy_limbs(r, a, n);
    return 0;
  }
  uint32_t carry = 0;
  for (int64_t i = 0; i < n; ++i) {
    const uint32_t x = a[i];
    r[i] = (x << s) | carry;
    carry = x >> (32 - s);
  }
  return carry;
}

/* r = a >> s over n limbs, for s in [0, 32). */
static void shift_right(uint32_t* r, const uint32_t* a, int64_t n, int s) {
  if (s == 0) {
    copy_limbs(r, a, n);
    return;
  }
  for (int64_t i = 0; i < n - 1; ++i)
    r[i] = (a[i] >> s) | (a[i + 1] << (32 - s));
  r[n - 1] = a[n - 1] >> s;
}

/* a -= 1 over n limbs, a > 0. */
static void decrement(uint32_t* a, int64_t n) {
  for (int64_t i = 0; i < n; ++i)
    if (a[i]-- != 0) break;
}

/* magnitude_compare over two buffers that may carry leading zero limbs. */
static int compare_padded(const uint32_t* a, int64_t an, const uint32_t* b,
                          int64_t bn) {
  return magnitude_compare(a, normalized_length(a, an), b,
                           normalized_length(b, bn));
}

static void divide_2n1n(uint32_t* q, uint32_t* r, const uint32_t* a,
                        const uint32_t* b, int64_t n);

/* q = a / b over n limbs and r = a % b over 2n limbs, for a of 3n limbs, b of
 * 2n limbs with its top bit set, and a < b * B^n. The quotient is estimated
 * from b's top half, and one multiplication by its bottom half corrects it;
 * because b is normalized the estimate is at most two too large. */
static void divide_3n2n(uint32_t* q, uint32_t* r, const uint32_t* a,
                        const uint32_t* b, int64_t n) {
  const uint32_t* b1 = b + n;
  /* rem = (a's top 2n limbs mod b1) * B^n + a's bottom n limbs. */
  uint32_t* rem = scratch(2 * n + 1);
  copy_limbs(rem, a, n);
  if (magnitude_compare(a + 2 * n, n, b1, n) == 0) {
    /* The estimate a / b1 would be B^n, one past what n limbs hold, so take
     * B^n - 1, whose remainder against b1 is a's middle n limbs plus b1. */
    for (int64_t i = 0; i < n; ++i) q[i] = 0xFFFFFFFFu;
    copy_limbs(rem + n, a + n, n);
    rem[2 * n] = add_into(rem + n, n, b1, n);
  } else {
    divide_2n1n(q, rem + n, a + n, b1, n);
    rem[2 * n] = 0;
  }
  /* r = rem - q * b0, adding b back while that is negative. */
  uint32_t* d = scratch(2 * n);
  zero_limbs(d, 2 * n);
  const int64_t qn = normalized_length(q, n);
  const int64_t b0n = normalized_length(b, n);
  if (qn > 0 && b0n > 0) multiply_magnitudes(d, q, qn, b, b0n);
  if (compare_padded(rem, 2 * n + 1, d, 2 * n) >= 0) {
    sub_from(rem, 2 * n + 1, d, 2 * n);
  } else {
    /* d becomes the deficit d - rem, then r = b - deficit once it fits. */
    sub_from(d, 2 * n, rem, 2 * n);
    decrement(q, n);
    while (compare_padded(d, 2 * n, b, 2 * n) > 0) {
      sub_from(d, 2 * n, b, 2 * n);
      decrement(q, n);
    }
    copy_limbs(rem, b, 2 * n);
    sub_from(rem, 2 * n, d, 2 * n);
  }
  copy_limbs(r, rem, 2 * n);
  bucle_rt_free(d);
  bucle_rt_free(rem);
}

/* q = a / b and r = a % b over n limbs each, for a of 2n limbs, b of n limbs
 * with its top bit set, and a < b * B^n. Two half-size divide_3n2n steps,
 * down to algorithm D at an odd or short length. Neither output may alias an
 * input. */
static void divide_2n1n(uint32_t* q, uint32_t* r, const uint32_t* a,
                        const uint32_t* b, int64_t n) {
  if ((n & 1) || n <= BURNIKEL_ZIEGLER_LIMBS) {
    const int64_t an = normalized_length(a, 2 * n);
    zero_limbs(q, n);
    if (magnitude_compare(a, an, b, n) < 0) {
      copy_limbs(r, a, an);
      zero_limbs(r + an, n - an);
      return;
    }
    /* a < b * B^n, so the quotient's limb n, if algorithm D writes one, is
     * zero. */
    uint32_t* qt = scratch(an - n + 1);
    divide_knuth(qt, r, a, an, b, n);
    copy_limbs(q, qt, an - n + 1 < n ? an - n + 1 : n);
    bucle_rt_free(qt);
    return;
  }
  const int64_t h = n / 2;
  uint32_t* mid = scratch(n);
  uint32_t* low = scratch(3 * h);
  divide_3n2n(q + h, mid, a + h, b, h);
  copy_limbs(low, a, h);
  copy_limbs(low + h, mid, n);
  divide_3n2n(q, r, low, b, h);
  bucle_rt_free(low);
  bucle_rt_free(mid);
}

/* q = u / v over m - n + 1 limbs and r = u % v over n limbs, as divide_knuth,
 * in O(M(n) log n) for M(n) the cost of an n-limb product. v is scaled to a
 * block of j * 2^k limbs with j <= BURNIKEL_ZIEGLER_LIMBS and its top bit
 * set, so every halving is exact; u is scaled alike and divided a block at a
 * time, long division in base B^block. */
static void divide_burnikel_ziegler(uint32_t* q, uint32_t* r,
                                    const uint32_t* u, int64_t m,
                                    const uint32_t* v, int64_t n) {
  int64_t block = n;
  int levels = 0;
  while (block > BURNIKEL_ZIEGLER_LIMBS) {
    block = (block + 1) / 2;
    ++levels;
  }
  block <<= levels;
  const int64_t pad = block - n;
  const int s = leading_zeros(v[n - 1]);
  uint32_t* vs = scratch(block);
  zero_limbs(vs, pad);
  (void)shift_left(vs + pad, v, n, s);
  const int64_t blocks = (pad + m + 1 + block - 1) / block;
  uint32_t* us = scratch(blocks * block);
  zero_limbs(us, blocks * block);
  us[pad + m] = shift_left(us + pad, u, m, s);
  uint32_t* qs = scratch(blocks * block);
  uint32_t* window = scratch(2 * block);
  uint32_t* rem = scratch(block);
  zero_limbs(window + block, block);
  for (int64_t i = blocks - 1; i >= 0; --i) {
    copy_limbs(window, us + i * block, block);
    divide_2n1n(qs + i * block, rem, window, vs, block);
    copy_limbs(window + block, rem, block);
  }
  copy_limbs(q, qs, m - n + 1);
  shift_right(r, rem + pad, n, s);
  bucle_rt_free(rem);
  bucle_rt_free(window);
  bucle_rt_free(qs);
  bucle_rt_free(us);
  bucle_rt_free(vs);
}

/* ── run-time errors ────────────────────────────────────────────────────── */

/* The 64-bit integer types' wording, so a program reads one message whichever
 * integer type divided. */
static _Noreturn void divide_by_zero(const char* op) {
  bucle_rt_print_cstr("runtime error: '");
  bucle_rt_print_cstr(op);
  bucle_rt_print_cstr("' divisor is zero\n");
  bucle_rt_exit(1);
}

/* ── construction ───────────────────────────────────────────────────────── */

BucharBigInt* buchar_bigint_from_u64(uint64_t value) {
  BigPayload* p = new_value(2);
  p->limb[0] = (uint32_t)value;
  p->limb[1] = (uint32_t)(value >> 32);
  return finish(p, 2, 0);
}

BucharBigInt* buchar_bigint_from_i64(int64_t value) {
  const uint64_t magnitude =
      value < 0 ? UINT64_C(0) - (uint64_t)value : (uint64_t)value;
  BigPayload* p = new_value(2);
  p->limb[0] = (uint32_t)magnitude;
  p->limb[1] = (uint32_t)(magnitude >> 32);
  return finish(p, 2, value < 0);
}

/* Digits of one decimal number, already validated: an optional sign, then at
 * least one digit, and nothing else. Quadratic, nine digits per pass. */
static BucharBigInt* from_digits(const char* text, int64_t length) {
  int negative = 0;
  int64_t i = 0;
  if (i < length && (text[i] == '-' || text[i] == '+')) {
    negative = text[i] == '-';
    ++i;
  }
  while (i < length - 1 && text[i] == '0') ++i;
  const int64_t digits = length - i;
  /* 9.63 decimal digits per limb; one limb of slack for the last chunk. */
  const int64_t cap = digits / 9 + 2;
  BigPayload* p = new_value(cap);
  int64_t n = 0;
  int64_t first = digits % DECIMAL_CHUNK_DIGITS;
  if (first == 0) first = DECIMAL_CHUNK_DIGITS;
  for (int64_t at = i; at < length;) {
    const int64_t take = at == i ? first : DECIMAL_CHUNK_DIGITS;
    uint32_t chunk = 0;
    for (int64_t k = 0; k < take; ++k)
      chunk = chunk * 10u + (uint32_t)(text[at + k] - '0');
    at += take;
    uint64_t carry = chunk;
    uint64_t scale = 1;
    for (int64_t k = 0; k < take; ++k) scale *= 10u;
    for (int64_t k = 0; k < n; ++k) {
      carry += (uint64_t)p->limb[k] * scale;
      p->limb[k] = (uint32_t)carry;
      carry >>= 32;
    }
    if (carry) p->limb[n++] = (uint32_t)carry;
  }
  return finish(p, n, negative);
}

/* An integer literal past int64, from its exact source digits. Lowering
 * passes only what the lexer accepted as a literal, with a leading `-` when
 * the literal was negated in place. */
BucharBigInt* buchar_bigint_from_decimal(const char* bytes, int64_t length) {
  return from_digits(bytes, length);
}

static int is_space(char c) {
  return c == ' ' || c == '\t' || c == '\n' || c == '\r' || c == '\v'
         || c == '\f';
}

static _Noreturn void parse_error(const char* text, int64_t length) {
  bucle_rt_print_cstr("runtime error: \"");
  for (int64_t i = 0; i < length; ++i) {
    char one[2] = {text[i], 0};
    bucle_rt_print_cstr(one);
  }
  bucle_rt_print_cstr("\" is not an integer\n");
  bucle_rt_exit(1);
}

/* bigint(s): the whole string as one base-10 integer, surrounding whitespace
 * allowed, as int(s) reads one - and no range to overflow. */
BucharBigInt* buchar_bigint_from_string(void* s) {
  const char* text = (const char*)bucle_string_arc_data(s);
  const int64_t length = bucle_string_arc_length(s);
  int64_t begin = 0;
  int64_t end = length;
  while (begin < end && is_space(text[begin])) ++begin;
  while (end > begin && is_space(text[end - 1])) --end;
  int64_t digit = begin;
  if (digit < end && (text[digit] == '-' || text[digit] == '+')) ++digit;
  if (digit == end) parse_error(text, length);
  for (int64_t i = digit; i < end; ++i)
    if (text[i] < '0' || text[i] > '9') parse_error(text, length);
  return from_digits(text + begin, end - begin);
}

/* ── arithmetic ─────────────────────────────────────────────────────────── */

/* a + b with signs; `negate_b` turns it into a - b. */
static BucharBigInt* add_signed(const BucharBigInt* a, const BucharBigInt* b,
                                int negate_b) {
  const int64_t as = value_size(a);
  int64_t bs = value_size(b);
  if (negate_b) bs = -bs;
  const int64_t an = abs_size(as);
  const int64_t bn = abs_size(bs);
  const uint32_t* al = value_limbs(a);
  const uint32_t* bl = value_limbs(b);
  const int aneg = as < 0;
  const int bneg = bs < 0;
  if (aneg == bneg) {
    BigPayload* p = new_value((an > bn ? an : bn) + 1);
    const int64_t n = an >= bn ? magnitude_add(p->limb, al, an, bl, bn)
                               : magnitude_add(p->limb, bl, bn, al, an);
    return finish(p, n, aneg);
  }
  const int order = magnitude_compare(al, an, bl, bn);
  if (order == 0) return finish(new_value(0), 0, 0);
  if (order > 0) {
    BigPayload* p = new_value(an);
    magnitude_sub(p->limb, al, an, bl, bn);
    return finish(p, an, aneg);
  }
  BigPayload* p = new_value(bn);
  magnitude_sub(p->limb, bl, bn, al, an);
  return finish(p, bn, bneg);
}

BucharBigInt* buchar_bigint_add(BucharBigInt* a, BucharBigInt* b) {
  return add_signed(a, b, 0);
}

BucharBigInt* buchar_bigint_sub(BucharBigInt* a, BucharBigInt* b) {
  return add_signed(a, b, 1);
}

BucharBigInt* buchar_bigint_neg(BucharBigInt* a) {
  const int64_t n = abs_size(value_size(a));
  BigPayload* p = new_value(n);
  copy_limbs(p->limb, value_limbs(a), n);
  return finish(p, n, value_size(a) > 0);
}

BucharBigInt* buchar_bigint_mul(BucharBigInt* a, BucharBigInt* b) {
  const int64_t an = abs_size(value_size(a));
  const int64_t bn = abs_size(value_size(b));
  if (an == 0 || bn == 0) return finish(new_value(0), 0, 0);
  BigPayload* p = new_value(an + bn);
  multiply_magnitudes(p->limb, value_limbs(a), an, value_limbs(b), bn);
  return finish(p, an + bn, (value_size(a) < 0) != (value_size(b) < 0));
}

/* Quotient and remainder magnitudes, truncating; either output may be null. */
static void divide_signed(const BucharBigInt* a, const BucharBigInt* b,
                          const char* op, BucharBigInt** quotient,
                          BucharBigInt** remainder) {
  const int64_t as = value_size(a);
  const int64_t bs = value_size(b);
  const int64_t an = abs_size(as);
  const int64_t bn = abs_size(bs);
  if (bn == 0) divide_by_zero(op);
  const uint32_t* al = value_limbs(a);
  const uint32_t* bl = value_limbs(b);
  const int qneg = (as < 0) != (bs < 0);
  const int rneg = as < 0;
  if (magnitude_compare(al, an, bl, bn) < 0) {
    if (quotient) *quotient = finish(new_value(0), 0, 0);
    if (remainder) {
      BigPayload* r = new_value(an);
      copy_limbs(r->limb, al, an);
      *remainder = finish(r, an, rneg);
    }
    return;
  }
  BigPayload* q = new_value(an - bn + 1);
  BigPayload* r = new_value(bn);
  if (bn == 1) {
    r->limb[0] = divide_by_limb(q->limb, al, an, bl[0]);
  } else if (bn <= BURNIKEL_ZIEGLER_LIMBS
             || an - bn < BURNIKEL_ZIEGLER_QUOTIENT_LIMBS) {
    divide_knuth(q->limb, r->limb, al, an, bl, bn);
  } else {
    divide_burnikel_ziegler(q->limb, r->limb, al, an, bl, bn);
  }
  if (quotient) {
    *quotient = finish(q, an - bn + 1, qneg);
  } else {
    bucle_arc_release(q);
  }
  if (remainder) {
    *remainder = finish(r, bn, rneg);
  } else {
    bucle_arc_release(r);
  }
}

BucharBigInt* buchar_bigint_div(BucharBigInt* a, BucharBigInt* b) {
  BucharBigInt* q = 0;
  divide_signed(a, b, "//", &q, 0);
  return q;
}

BucharBigInt* buchar_bigint_mod(BucharBigInt* a, BucharBigInt* b) {
  BucharBigInt* r = 0;
  divide_signed(a, b, "%", 0, &r);
  return r;
}

/* base ^ exponent. A negative exponent is the exact reciprocal truncated
 * toward zero, as for the 64-bit integers: 1 for a base of 1, +-1 for -1 by
 * the exponent's parity, 0 for any other base, and an error for zero. An
 * exponent past int64 is a value no memory holds, unless the base is 0 or
 * +-1. */
BucharBigInt* buchar_bigint_pow(BucharBigInt* base, BucharBigInt* exponent) {
  const int64_t bs = value_size(base);
  const int64_t es = value_size(exponent);
  const uint32_t* bl = value_limbs(base);
  const uint32_t* el = value_limbs(exponent);
  const int unit = abs_size(bs) == 1 && bl[0] == 1;
  const int odd = es != 0 && (el[0] & 1u);
  if (es == 0) return buchar_bigint_from_i64(1);
  if (unit) return buchar_bigint_from_i64((bs < 0 && odd) ? -1 : 1);
  if (bs == 0) {
    if (es < 0) {
      bucle_rt_print_cstr("runtime error: '^' raises zero to a negative power\n");
      bucle_rt_exit(1);
    }
    return finish(new_value(0), 0, 0);
  }
  if (es < 0) return finish(new_value(0), 0, 0);
  if (es > 2) bucle_rt_out_of_memory("bigint");
  uint64_t e = el[0];
  if (es == 2) e |= (uint64_t)el[1] << 32;
  /* The result needs about bits(base) * e bits; refuse what no memory holds
   * before squaring towards it. */
  const int64_t bn = abs_size(bs);
  const uint64_t bits =
      (uint64_t)(32 * (bn - 1) + (32 - leading_zeros(bl[bn - 1])));
  if (e > (UINT64_C(1) << 45) / bits) bucle_rt_out_of_memory("bigint");
  BucharBigInt* result = buchar_bigint_from_i64(1);
  BucharBigInt* factor = (BucharBigInt*)bucle_arc_retain(base);
  while (e) {
    if (e & 1u) {
      BucharBigInt* next = buchar_bigint_mul(result, factor);
      bucle_arc_release(result);
      result = next;
    }
    e >>= 1;
    if (e) {
      BucharBigInt* next = buchar_bigint_mul(factor, factor);
      bucle_arc_release(factor);
      factor = next;
    }
  }
  bucle_arc_release(factor);
  return result;
}

/* ── comparison and hashing ─────────────────────────────────────────────── */

/* -1, 0 or 1 as a is less than, equal to or greater than b. */
int64_t buchar_bigint_cmp(BucharBigInt* a, BucharBigInt* b) {
  const int64_t as = value_size(a);
  const int64_t bs = value_size(b);
  if (as != bs) return as < bs ? -1 : 1;
  const int order = magnitude_compare(value_limbs(a), abs_size(as),
                                      value_limbs(b), abs_size(bs));
  return as < 0 ? -order : order;
}

int64_t buchar_bigint_eq(BucharBigInt* a, BucharBigInt* b) {
  return buchar_bigint_cmp(a, b) == 0;
}

/* FNV-1a over the signed size and the limbs, so equal values hash equally
 * whatever block holds them. */
int64_t buchar_bigint_hash(BucharBigInt* a) {
  const int64_t size = value_size(a);
  const uint32_t* limbs = value_limbs(a);
  uint64_t h = UINT64_C(1469598103934665603);
  h = (h ^ (uint64_t)size) * UINT64_C(1099511628211);
  for (int64_t i = 0; i < abs_size(size); ++i)
    h = (h ^ limbs[i]) * UINT64_C(1099511628211);
  return (int64_t)h;
}

/* ── conversions out ────────────────────────────────────────────────────── */

/* The magnitude as uint64 when it fits; `fits` says whether it did. */
static uint64_t low_u64(const BucharBigInt* a, int* fits) {
  const int64_t n = abs_size(value_size(a));
  const uint32_t* limbs = value_limbs(a);
  *fits = n <= 2;
  if (n == 0) return 0;
  uint64_t v = limbs[0];
  if (n >= 2) v |= (uint64_t)limbs[1] << 32;
  return v;
}

static void print_value(const BucharBigInt* a);

static _Noreturn void range_error(const BucharBigInt* a, int64_t low,
                                  uint64_t high, int high_unsigned,
                                  const char* type_name) {
  bucle_rt_print_cstr("runtime error: value ");
  print_value(a);
  bucle_rt_print_cstr(" is out of range for '");
  bucle_rt_print_cstr(type_name);
  bucle_rt_print_cstr("' (");
  bucle_rt_print_i64(low);
  bucle_rt_print_cstr(" to ");
  if (high_unsigned)
    bucle_rt_print_u64(high);
  else
    bucle_rt_print_i64((int64_t)high);
  bucle_rt_print_cstr(")\n");
  bucle_rt_exit(1);
}

/* int64(x) and every narrower signed or unsigned type whose range lies in
 * int64: the value, or a run-time error naming the type and its range. */
int64_t buchar_bigint_to_i64(BucharBigInt* a, int64_t low, int64_t high,
                             const char* type_name) {
  int fits = 0;
  const uint64_t magnitude = low_u64(a, &fits);
  const int negative = value_size(a) < 0;
  int64_t value = 0;
  if (fits) {
    if (negative) {
      if (magnitude <= (uint64_t)INT64_MAX + 1u) {
        value = (int64_t)(UINT64_C(0) - magnitude);
        if (value >= low && value <= high) return value;
      }
    } else if (magnitude <= (uint64_t)INT64_MAX) {
      value = (int64_t)magnitude;
      if (value >= low && value <= high) return value;
    }
  }
  range_error(a, low, (uint64_t)high, 0, type_name);
}

/* uint64(x): the value, or a run-time error. */
uint64_t buchar_bigint_to_u64(BucharBigInt* a, const char* type_name) {
  int fits = 0;
  const uint64_t magnitude = low_u64(a, &fits);
  if (fits && value_size(a) >= 0) return magnitude;
  range_error(a, 0, UINT64_MAX, 1, type_name);
}

/* float(x), correctly rounded to nearest, ties to even. The top 64 bits of
 * the magnitude carry the 53 that survive plus the guard bits, and every bit
 * below them is folded into the lowest as a sticky bit, so the one hardware
 * conversion of those 64 bits rounds exactly as the whole value would. The
 * scale by a power of two is exact until it overflows to infinity. */
double buchar_bigint_to_f64(BucharBigInt* a) {
  const int64_t size = value_size(a);
  const int64_t n = abs_size(size);
  const uint32_t* limbs = value_limbs(a);
  if (n == 0) return 0.0;
  const int64_t bits = 32 * (n - 1) + (32 - leading_zeros(limbs[n - 1]));
  double magnitude;
  if (bits <= 64) {
    int fits = 0;
    magnitude = (double)low_u64(a, &fits);
  } else {
    /* Bits [shift, shift + 64) of the magnitude: they start `offset` bits
     * into limb `limb` and reach at most two limbs further. */
    const int64_t shift = bits - 64;
    const int64_t limb = shift / 32;
    const int offset = (int)(shift % 32);
    const uint64_t w0 = limbs[limb];
    const uint64_t w1 = limb + 1 < n ? limbs[limb + 1] : 0;
    const uint64_t w2 = limb + 2 < n ? limbs[limb + 2] : 0;
    uint64_t window = offset == 0
        ? (w0 | (w1 << 32))
        : ((w0 >> offset) | (w1 << (32 - offset)) | (w2 << (64 - offset)));
    int sticky = offset != 0 && (w0 & ((UINT64_C(1) << offset) - 1u)) != 0;
    for (int64_t i = 0; !sticky && i < limb; ++i) sticky = limbs[i] != 0;
    if (sticky) window |= 1u;
    if (shift > 1023 - 63) return size < 0 ? -bucle_rt_infinity()
                                           : bucle_rt_infinity();
    const uint64_t scale_bits = (uint64_t)(shift + 1023) << 52;
    double scale = 0.0;
    bucle_rt_copy(&scale, &scale_bits, sizeof(scale));
    magnitude = (double)window * scale;
  }
  return size < 0 ? -magnitude : magnitude;
}

/* ── decimal text ───────────────────────────────────────────────────────── */

/* The decimal spelling of `a`, NUL-terminated, in a block the caller frees;
 * its length through `length`. */
static char* to_decimal(const BucharBigInt* a, int64_t* length) {
  const int64_t size = value_size(a);
  int64_t n = abs_size(size);
  if (n == 0) {
    char* text = (char*)bucle_rt_alloc_checked(2, "bigint");
    text[0] = '0';
    text[1] = 0;
    *length = 1;
    return text;
  }
  uint32_t* work = scratch(n);
  copy_limbs(work, value_limbs(a), n);
  /* 32 bits are under 9.64 decimal digits, so 10 chunks of 9 per 9 limbs. */
  const int64_t max_chunks = n * 10 / 9 + 2;
  uint32_t* chunks = scratch(max_chunks);
  int64_t count = 0;
  while (n > 0) {
    chunks[count++] = divide_by_limb(work, work, n, DECIMAL_CHUNK);
    n = normalized_length(work, n);
  }
  const int64_t digits = 1 + count * DECIMAL_CHUNK_DIGITS + 1;
  char* text = (char*)bucle_rt_alloc_checked(digits + 1, "bigint");
  int64_t at = 0;
  if (size < 0) text[at++] = '-';
  /* The most significant chunk without leading zeros, the rest zero-padded. */
  char buffer[DECIMAL_CHUNK_DIGITS];
  uint32_t top = chunks[count - 1];
  int len = 0;
  do {
    buffer[len++] = (char)('0' + top % 10u);
    top /= 10u;
  } while (top);
  while (len > 0) text[at++] = buffer[--len];
  for (int64_t c = count - 2; c >= 0; --c) {
    uint32_t chunk = chunks[c];
    for (int k = DECIMAL_CHUNK_DIGITS - 1; k >= 0; --k) {
      text[at + k] = (char)('0' + chunk % 10u);
      chunk /= 10u;
    }
    at += DECIMAL_CHUNK_DIGITS;
  }
  text[at] = 0;
  *length = at;
  bucle_rt_free(chunks);
  bucle_rt_free(work);
  return text;
}

static void print_value(const BucharBigInt* a) {
  int64_t length = 0;
  char* text = to_decimal(a, &length);
  bucle_rt_print_cstr(text);
  bucle_rt_free(text);
}

void buchar_bigint_print_noeol(BucharBigInt* a) {
  print_value(a);
}

/* str(x). */
BucharString* buchar_bigint_to_str(BucharBigInt* a) {
  int64_t length = 0;
  char* text = to_decimal(a, &length);
  BucharString* s = buchar_string_from_literal(text, length);
  bucle_rt_free(text);
  return s;
}
