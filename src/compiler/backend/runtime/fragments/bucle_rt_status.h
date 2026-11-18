/* =============================================
 * File: src\compiler\backend\runtime\fragments\bucle_rt_status.h
 * =============================================
 * This file is part of the Buchar and Bucle Project.
 * SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
 * SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
 * BUCLE's Unified Chassis for Language Engineering
 *
 * Derivation: original. Written for this runtime; no other implementation was
 * a source.
 *
 * BUCLE/RUNTIME-7 (7-C, DG-RT-D) - the structured status a numerical kernel
 * returns.
 *
 * The defect this closes is visible in the two kernels that already fail:
 * buchar_linalg_spadd_f64 and buchar_linalg_spmm_f64 allocate their own output
 * and return a bare `int` whose 0 cannot say whether the machine ran out of
 * memory or the computation itself failed. A factorization must distinguish
 * "out of memory" from "singular at column k" from "not positive definite at
 * column k", and a Krylov method must distinguish convergence from breakdown
 * from iteration-limit, so a single boolean is not a channel a direct solver
 * can be written against.
 *
 * A category alone is not enough either: "singular" without k tells a caller
 * that the factorization failed but not where, and the column index is the
 * whole diagnostic value. Hence a pair.
 *
 * ── how it crosses the ABI ─────────────────────────────────────────────────
 *
 * Measured on this target rather than assumed. At 16 bytes this struct is
 * returned in memory: clang lowers
 *
 *     bucle_rt_status f(int64_t n)
 *
 * to `void @f(ptr sret(%struct.bucle_rt_status), i64)`, the caller passing the
 * address of a slot it owns. That is what the description spells as the
 * `status` return type and what gen_runtime_abi.py models by dropping the
 * return to void and prepending one pointer parameter - so the generated LLVM
 * declaration matches the compiled fragment exactly, which is the whole reason
 * the description exists.
 *
 * Shrinking the pair to eight bytes would return it in a register instead, at
 * the price of a 32-bit position. That was weighed and declined: a position is
 * a BUCHAR index and BUCHAR indices are 64-bit, and the memory return costs one
 * stack slot on a call that happens once per factorization, not once per
 * element.
 *
 * ── who reads it ───────────────────────────────────────────────────────────
 *
 * Lowering knows exactly one value from this file: success is zero. It tests
 * the category against zero and hands the raw pair to the language's reporter,
 * which owns the mapping from category to text. Nothing in C++ restates this
 * vocabulary, so nothing in C++ can drift from it.
 *
 * Like the ARC layouts in bucle_rt_arc.h, the layout itself is stated here once
 * rather than generated: runtime_abi.schema.json describes functions and
 * globals, not aggregates. Its one compiler-side authority is the struct
 * buchar_linalg_sparse_kernel allocates in lower_ops.cpp, which must stay
 * {i32, i64}.
 */

#ifndef BUCLE_RT_STATUS_H
#define BUCLE_RT_STATUS_H

#include <stdint.h>

/* Category vocabulary. Zero is success and is the only value the compiler
 * hard-codes; the rest are read by the reporter alone.
 *
 * The numerical categories mirror BUCHAR's `numerical_status` enum in
 * languages/buchar/stdlib/sparse.bu, which a solver written in BUCHAR returns
 * directly. ALLOCATION_FAILED has no counterpart there on purpose: a BUCHAR
 * program has no answer to out-of-memory, so it traps rather than becoming a
 * value the surface language must handle. */
enum {
  BUCLE_RT_STATUS_OK                    = 0,
  BUCLE_RT_STATUS_ALLOCATION_FAILED     = 1,
  BUCLE_RT_STATUS_INVALID_INPUT         = 2,
  BUCLE_RT_STATUS_SINGULAR              = 3,
  BUCLE_RT_STATUS_NOT_POSITIVE_DEFINITE = 4,
  BUCLE_RT_STATUS_BREAKDOWN             = 5,
  BUCLE_RT_STATUS_ITERATION_LIMIT       = 6,
  /* BUCHAR/7-2C. A direct solve may be served by a backend that is absent,
   * built against a different ABI, or genuinely unable to do what was asked.
   * Those are outcomes of selecting an implementation, not of the arithmetic,
   * so they are categories rather than a second channel: the reporter already
   * owns the mapping from category to text, and lowering still knows only that
   * zero is success. They carry no position and report -1. */
  BUCLE_RT_STATUS_PROVIDER_UNAVAILABLE  = 7,
  BUCLE_RT_STATUS_PROVIDER_INCOMPATIBLE = 8,
  BUCLE_RT_STATUS_PROVIDER_CAPABILITY   = 9
};

/* `position` is read according to `category`: the column for SINGULAR and
 * NOT_POSITIVE_DEFINITE, the iteration for BREAKDOWN and ITERATION_LIMIT, the
 * offending argument for INVALID_INPUT, and -1 wherever the category carries no
 * position - which includes every success. */
typedef struct {
  int32_t category;
  int64_t position;
} bucle_rt_status;

static inline bucle_rt_status bucle_rt_status_ok(void) {
  bucle_rt_status s;
  s.category = BUCLE_RT_STATUS_OK;
  s.position = -1;
  return s;
}

static inline bucle_rt_status bucle_rt_status_at(int32_t category,
                                                 int64_t position) {
  bucle_rt_status s;
  s.category = category;
  s.position = position;
  return s;
}

#endif  /* BUCLE_RT_STATUS_H */
