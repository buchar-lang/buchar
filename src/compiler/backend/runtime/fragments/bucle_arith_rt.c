/* =============================================
 * File: src\compiler\backend\runtime\fragments\bucle_arith_rt.c
 * =============================================
 * This file is part of the Buchar and Bucle Project.
 * SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
 * SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
 * BUCLE's Unified Chassis for Language Engineering
 *
 * BUCLE/RUNTIME-7 (7-J) - the arithmetic contract's one runtime symbol.
 *
 * WHAT IT IS FOR. DG-RT-J splits an integer zero divisor in two: semantics
 * rejects the divisor it can prove is zero, and a runtime check catches the
 * rest. This is the second half's terminating report, and it exists as a symbol
 * for the reason every other trap in this runtime does - the message is one
 * body rather than one copy per division site, and `bucle_rt_exit` is
 * _Noreturn, so the optimizer knows the quotient's path is the only path that
 * continues.
 *
 * WHY IT IS BUCLE'S. `/`, `div`, `//`, `mod` and `%` are lowered by core
 * (src/compiler/lowering/ops/lower_ops.cpp), which serves all three languages
 * and may not name one (LA1). Two-thirds of the contract this reports on is
 * IEEE-754 and C, not language policy, and the third - which operator spellings
 * mean integer division - is already a shared core table.
 *
 * WHY IT IS A FRAGMENT OF ITS OWN, and not three more lines in
 * bucle_math_rt.c. A fragment cluster is linked whole (RUNTIME-3A/3B), so
 * putting the reporter beside the elementary functions would put the whole libm
 * surface - sin, exp, log10 and the rest - into the -O 0 declaration set of a
 * program whose only sin against the contract is that it divides two integers.
 * DG-RT-B's granularity rule reads on closure rather than on file count, and
 * this symbol shares nothing with any other: it calls two platform doors and
 * nothing calls it but generated code.
 *
 * WHAT IT DELIBERATELY IS NOT. It does not divide. Lowering keeps emitting an
 * ordinary `sdiv`/`srem` behind a compare-and-branch, so the guard folds away
 * entirely when the divisor is a constant the optimizer can see is non-zero,
 * and the numerical code that never divides by a runtime value pays one
 * predictable branch. A `bucle_arith_sdiv_i64(a, b)` that checked and divided
 * would have hidden the division itself behind a call at every site.
 *
 * THE ONE KERNEL HERE, and why it is not a contradiction of the paragraph
 * above. BUCHAR/1-67 (DG-1-67-A) gave an integer power its integer meaning, and
 * a power by a run-time exponent is a loop, not one instruction a guard could
 * sit beside. A constant exponent never reaches it: lowering unrolls that into
 * bare multiplications. It lives here and not in bucle_math_rt.c for this
 * file's own reason - it is integer arithmetic, and putting it beside the libm
 * leaves would link that whole cluster into a program that only raises an
 * `int` to an `int`.
 */

#include "bucle_rt_platform.h"
#include "bucle_rt_abi.h"

/* Terminating report for an integer division or remainder whose divisor turned
 * out to be zero at run time.
 *
 * `op` is lowering's compile-time literal - the operator the program actually
 * wrote, so `mod` and `//` name themselves rather than both reporting as
 * division. The wording follows buchar_dynarray_oob's, which DG-RT-J names as
 * the message this should read like. */
void bucle_arith_divide_by_zero(const char* op) {
  bucle_rt_print_cstr("runtime error: '");
  bucle_rt_print_cstr(op);
  bucle_rt_print_cstr("' divisor is zero\n");
  bucle_rt_exit(1);
}

/* Terminating report for a shift whose count turned out negative at run time
 * (BUCHAR/1-60, DG-1-60-C). A count of 64 or more is not reported: the shift
 * saturates, because that is its arithmetic value. A negative count has none,
 * so it stops the program as a zero divisor does - with the operator the
 * program wrote, so `<<` and `shl` name themselves. */
void bucle_arith_negative_shift(const char* op) {
  bucle_rt_print_cstr("runtime error: '");
  bucle_rt_print_cstr(op);
  bucle_rt_print_cstr("' shift count is negative\n");
  bucle_rt_exit(1);
}

/* An integer raised to a non-negative power (BUCHAR/1-67, DG-1-67-A), wrapped
 * modulo 2^64 exactly as the repeated product `b * b * ... * b` wraps. Square
 * and multiply, in uint64_t because unsigned multiplication is C's wrapping
 * one and signed overflow is undefined; the bit pattern is the same either
 * way. The exponent is unsigned, so a `uint64` exponent past 2^63 is a large
 * power rather than a negative one - every even base is 0 there, every odd
 * base is whatever the wrapped product is. */
int64_t bucle_arith_upow(int64_t base, uint64_t exponent) {
  uint64_t result = 1u;
  uint64_t factor = (uint64_t)base;
  while (exponent != 0u) {
    if (exponent & 1u) result *= factor;
    factor *= factor;
    exponent >>= 1;
  }
  return (int64_t)result;
}

/* An integer raised to a signed power. A non-negative exponent is
 * bucle_arith_upow. A negative one is the exact reciprocal truncated toward
 * zero, which is Fortran's integer `**` and what this operator already computed
 * through binary64 before 1-67: 1 for a base of 1, -1 or 1 for a base of -1 by
 * the exponent's parity, and 0 for every other base - whose exact power is at
 * least 2 in magnitude, however far the wrapped one has travelled. A base of 0
 * has no reciprocal, so it stops the program as a zero divisor does, naming the
 * operator the program wrote. */
int64_t bucle_arith_ipow(int64_t base, int64_t exponent, const char* op) {
  if (exponent >= 0) return bucle_arith_upow(base, (uint64_t)exponent);
  if (base == 1) return 1;
  if (base == -1) return (exponent & 1) ? -1 : 1;
  if (base == 0) {
    bucle_rt_print_cstr("runtime error: '");
    bucle_rt_print_cstr(op);
    bucle_rt_print_cstr("' raises zero to a negative power\n");
    bucle_rt_exit(1);
  }
  return 0;
}
