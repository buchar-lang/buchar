/* =============================================
 * File: languages\pascalli\runtime\pascalli_math_rt.c
 * =============================================
 * This file is part of the Buchar and Bucle Project.
 * SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
 * SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
 * PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation
 *
 * Derivation: original. Written for this runtime over the platform's
 * documented API and the C runtime; no other implementation was a source.
 *
 * BUCLE/RUNTIME-3A - PASCALLI's scalar builtins, as a runtime fragment.
 *
 * Six leaves, no shared state and no calls among them, so DG-RT-B's closure
 * rule does not bind them together; they are one fragment because they are one
 * builtin-table group whose combined residue in a program that calls only one
 * of them is five three-instruction functions the optimizer removes.
 *
 * Two of the six reach the CRT differently from the IRBuilder bodies they
 * replace, both deliberately and both documented at the function.
 */

#include "bucle_rt_platform.h"
#include "pascalli_rt_abi.h"

int64_t pascal_abs_i64(int64_t x) {
  return (x < 0) ? -x : x;
}

/* A comparison and a negation rather than fabs, matching the emitted body: the
 * two differ on -0.0, where this returns -0.0 and fabs returns 0.0. */
double pascal_abs_f64(double x) {
  return (x < 0.0) ? -x : x;
}

/* bucle_rt_sqrt is __builtin_sqrt, so this becomes the sqrtsd instruction where
 * the IRBuilder body emitted a call to the CRT `sqrt`. The value is the same
 * for every input including negatives and NaN; only errno differs, and PASCALLI
 * never reads it. That is the platform header's stated policy, and it narrows
 * the runtime's CRT surface by one name. */
double pascal_sqrt(double x) {
  return bucle_rt_sqrt(x);
}

/* Toward zero. The IRBuilder body called the CRT `trunc` and then converted;
 * the conversion alone truncates toward zero, so the call was doing no work the
 * fptosi did not already do, and dropping it narrows the CRT surface by a
 * second name without changing a single result - including the out-of-range
 * inputs, which are poison either way. */
int64_t pascal_trunc(double x) {
  return (int64_t)x;
}

/* Half away from zero, which is why this one keeps its call: neither the
 * conversion above nor a rounding-mode instruction gives that tie-break. */
int64_t pascal_round(double x) {
  return (int64_t)bucle_rt_round(x);
}

int64_t pascal_ord_bool(bool b) {
  return (int64_t)b;
}
