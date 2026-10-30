/* =============================================
 * File: languages\buchar\runtime\buchar_rt.c
 * =============================================
 * This file is part of the Buchar and Bucle Project.
 * SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
 * SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
 * BUCHAR's Universal Computational Hammer for Analysis and Research
 *
 * BUCLE/RUNTIME-5 - the BUCHAR scalar runtime, as a runtime fragment.
 *
 * One fragment, one ABI cluster (DG-RT-B), and the cut is the payload layout:
 * nothing here knows what a BucharString is. Printing an integer, rounding a
 * real and reporting a runtime error share no state and no type, and a BUCHAR
 * program that never builds a string links this file alone.
 *
 * The functions that do touch a string payload but read only its bytes -
 * printing it, parsing it, formatting into it - are in buchar_string_rt.c
 * beside the layout, so the layout has exactly one C spelling. The complex
 * helpers are in buchar_complex_rt.c, because `buchar_complex_pow_int` calls
 * `buchar_complex_div` and nothing outside that pair calls either: a program
 * with no complex arithmetic should not carry them, and the ordering that pair
 * required in prose - power declares division, so power must be materialized
 * first - is a property of the IRBuilder materializer that a translation unit
 * simply does not have.
 *
 * The merge inside this file is DG-RT-B's second rule rather than convenience:
 * these are singleton components in the runtime call graph, reached together by
 * any program that prints at all, and splitting them one per file would trade a
 * few hundred bytes for fifteen fragments.
 *
 * Faithfulness. Every body reproduces what the IRBuilder definers emitted,
 * including where that is looser than a fresh implementation would be:
 * `trunc_to_i64` converts out-of-range reals to poison rather than clamping,
 * and `collection_convert_length_error` reports its two signed lengths through
 * an unsigned conversion, so a negative one reads as a very large number. Each
 * is a BUCHAR language decision and none is a conversion's to make.
 */

#include "bucle_rt_platform.h"
#include "buchar_rt_abi.h"

/* ── printing, with a trailing newline ──────────────────────────────────────
 *
 * The lowering reaches for the _noeol variants below plus a separate
 * `write_newline` in every case the corpus covers, so these five are emitted
 * and never called. They are still the ABI: the builtin table names them, and
 * since RUNTIME-5 the fragment link brings them into every program that prints,
 * which is what finally puts their signatures under the ABI audit rather than
 * leaving them read off a materializer.
 *
 * Two calls where the IRBuilder body used one `printf` with an embedded `\n`.
 * The platform door offers text and numbers rather than a format string - the
 * same shape `bubas_error` took in RUNTIME-3B - and the bytes reaching stdout
 * are the same. */

void buchar_print_i64(int64_t value) {
  bucle_rt_print_i64(value);
  bucle_rt_print_cstr("\n");
}

void buchar_print_f64(double value) {
  bucle_rt_print_f64_g(value);
  bucle_rt_print_cstr("\n");
}

void buchar_print_bool(bool value) {
  bucle_rt_print_cstr(value ? "true\n" : "false\n");
}

/* ── printing, without one ──────────────────────────────────────────────── */

void buchar_print_i64_noeol(int64_t value) { bucle_rt_print_i64(value); }

void buchar_print_f64_noeol(double value) { bucle_rt_print_f64_g(value); }

void buchar_print_bool_noeol(bool value) {
  bucle_rt_print_cstr(value ? "true" : "false");
}

/* The separator between variadic print arguments. */
void buchar_print_sep(void) { bucle_rt_print_cstr(" "); }

/* ── dimensioned quantities ─────────────────────────────────────────────────
 *
 * `value [unit]`, where the unit arrives as a NUL-terminated name the compiler
 * placed in the module rather than as a runtime string, so neither of these
 * needs the string payload. The ARC-string form of the same rendering is
 * buchar_format_quantity, which does, and lives with the layout. */

void buchar_print_quantity(double value, const char* unit) {
  bucle_rt_print_f64_g(value);
  bucle_rt_print_cstr(" [");
  bucle_rt_print_cstr(unit);
  bucle_rt_print_cstr("]\n");
}

void buchar_print_quantity_noeol(double value, const char* unit) {
  bucle_rt_print_f64_g(value);
  bucle_rt_print_cstr(" [");
  bucle_rt_print_cstr(unit);
  bucle_rt_print_cstr("]");
}

/* ── real to integer ────────────────────────────────────────────────────────
 *
 * `round` is half away from zero, which no cast and no rounding-mode
 * instruction gives, so it stays a call through the platform door. `trunc` is
 * the cast itself: the conversion truncates toward zero on its own, which is
 * why the IRBuilder body called no CRT function either. */

int64_t buchar_round_to_i64(double x) { return (int64_t)bucle_rt_round(x); }

int64_t buchar_trunc_to_i64(double x) { return (int64_t)x; }

/* Computed on the unsigned reading of the value. `-x` on a signed INT64_MIN is
 * undefined behaviour in C, where the emitted `sub i64 0, x` simply wrapped
 * back to INT64_MIN - so the unsigned form is what reproduces the IR exactly
 * instead of merely usually. */
int64_t buchar_abs_i64(int64_t x) {
  return x < 0 ? (int64_t)(0u - (uint64_t)x) : x;
}

int64_t buchar_min_i64(int64_t lhs, int64_t rhs) {
  return lhs < rhs ? lhs : rhs;
}

int64_t buchar_max_i64(int64_t lhs, int64_t rhs) {
  return lhs > rhs ? lhs : rhs;
}

/* ── error reporters ────────────────────────────────────────────────────────
 *
 * Each prints one located message and terminates. `bucle_rt_exit` is declared
 * _Noreturn, so a body ending in it ends in `unreachable` - which is what the
 * IRBuilder definers spelled by hand after the exit call.
 *
 * These five carried InternalLinkage in the IRBuilder definers even though
 * generated code calls two of them. The fragment link internalizes a provided
 * symbol the module did not declare and leaves the rest external, so the two
 * the program asks for are external now; the description records the change
 * rather than the file forcing the old answer back. */

void buchar_collection_convert_length_error(int64_t source_length,
                                            int64_t target_count) {
  bucle_rt_print_cstr("runtime error: collection conversion length mismatch "
                      "(source length=");
  bucle_rt_print_u64((uint64_t)source_length);
  bucle_rt_print_cstr(", target element count=");
  bucle_rt_print_u64((uint64_t)target_count);
  bucle_rt_print_cstr(")\n");
  bucle_rt_exit(1);
}

void buchar_narrow_cast_range_error(int64_t value, int64_t low, int64_t high,
                                    const char* type_name) {
  bucle_rt_print_cstr("runtime error: value ");
  bucle_rt_print_i64(value);
  bucle_rt_print_cstr(" is out of range for '");
  bucle_rt_print_cstr(type_name);
  bucle_rt_print_cstr("' (");
  bucle_rt_print_i64(low);
  bucle_rt_print_cstr(" to ");
  bucle_rt_print_i64(high);
  bucle_rt_print_cstr(")\n");
  bucle_rt_exit(1);
}

/* BUCLE/RUNTIME-7 (7-B, DG-RT-H): a linear-algebra operand or destination whose
 * runtime extent does not match the one the call derived from another operand.
 *
 * The kernels take raw buffers and one length, so nothing below the lowering
 * boundary can detect this: `scale_into` receives the *source* length and
 * writes that many elements into whatever the destination pointer addresses,
 * and `spmv` is never told the matrix's column count at all, so it cannot know
 * that the vector it gathers from is too short. Semantics rejects a mismatch it
 * can see, but an extent is runtime state (DG-5-P) - `.resize()` changes one,
 * and a `vector[float, 1]` parameter carries a rank marker rather than a length
 * - so the static check is not the whole answer and never claimed to be. This
 * is the runtime conformance trap buchar_linalg_extents_conflict has always
 * deferred to.
 *
 * `op` and `role` are compile-time literals from lowering, which is the side
 * that knows which operand is the destination and which is the matrix. */
void buchar_linalg_extent_error(const char* op, const char* role,
                                int64_t required, int64_t actual) {
  bucle_rt_print_cstr("runtime error: '");
  bucle_rt_print_cstr(op);
  bucle_rt_print_cstr("' ");
  bucle_rt_print_cstr(role);
  bucle_rt_print_cstr(" length ");
  bucle_rt_print_i64(actual);
  bucle_rt_print_cstr(" does not match the required length ");
  bucle_rt_print_i64(required);
  bucle_rt_print_cstr("\n");
  bucle_rt_exit(1);
}

/* BUCLE/RUNTIME-7 (7-G): a whole-vector reduction with no identity was handed
 * an empty operand.
 *
 * `sum` has an identity and answers 0 for an empty vector; `minimum` and
 * `maximum` have none, and inventing one - the largest representable value, say
 * - would be a kernel manufacturing an answer the data never contained, which
 * is the first rule of the non-finite contract in a different dress. Lowering
 * makes the test rather than the kernel, for DG-RT-H's reason: it is the side
 * that holds the operand's runtime length before any pointer reaches C, and the
 * kernel's own loop would have to read a[0] to discover it had nothing to read.
 *
 * `op` is a compile-time literal from lowering, so the message names the
 * builtin the program actually called. */
void buchar_linalg_empty_error(const char* op) {
  bucle_rt_print_cstr("runtime error: '");
  bucle_rt_print_cstr(op);
  bucle_rt_print_cstr("' needs at least one element, and its operand is "
                      "empty\n");
  bucle_rt_exit(1);
}

/* Enforce the non-overlap precondition of a structural destination kernel
 * before its `restrict` call boundary. The two buffers may be strided views;
 * test the exact finite address progressions rather than rejecting disjoint
 * rows or columns merely because their bounding address ranges overlap. */
void buchar_linalg_require_no_overlap(const char* op,
                                      void* first, int64_t first_stride,
                                      int64_t first_count,
                                      void* second, int64_t second_stride,
                                      int64_t second_count,
                                      int64_t elem_size) {
  if (first_count <= 0 || second_count <= 0) return;
  const intptr_t first_base = (intptr_t)(uintptr_t)first;
  const intptr_t second_base = (intptr_t)(uintptr_t)second;
  const intptr_t first_step = (intptr_t)first_stride * elem_size;
  const intptr_t second_step = (intptr_t)second_stride * elem_size;
  for (int64_t i = 0; i < first_count; ++i) {
    const intptr_t address = first_base + (intptr_t)i * first_step;
    const intptr_t difference = address - second_base;
    const bool overlaps = second_step == 0
        ? difference == 0
        : difference % second_step == 0
          && difference / second_step >= 0
          && difference / second_step < second_count;
    if (overlaps) {
      bucle_rt_print_cstr("runtime error: '");
      bucle_rt_print_cstr(op);
      bucle_rt_print_cstr("' source and destination must not overlap\n");
      bucle_rt_exit(1);
    }
  }
}

/* BUCLE/RUNTIME-7 (7-C, DG-RT-D): a numerical kernel failed, and the call site
 * it was reached through has nowhere to put the result.
 *
 * The reporting policy 7-C pins keys on the CALL SITE rather than on the
 * category: an operator or a plain builtin has no surface channel for a status
 * - `let c = a * b;` cannot yield one, and DG-5-D, which governs how options
 * and results are eventually spelled, is still open - so those trap here. A
 * kernel reached through a builtin declared to return `numerical_status`
 * returns it as a value instead and never arrives at this function.
 *
 * This is also the only place the category vocabulary is spelled outside
 * bucle_rt_status.h. Lowering hard-codes exactly one value from it - that
 * success is zero - and passes the raw pair through, so there is no C++ table
 * of category names that could drift from this one. */
void buchar_linalg_status_error(const char* op, int32_t category,
                                int64_t position) {
  bucle_rt_print_cstr("runtime error: '");
  bucle_rt_print_cstr(op);
  bucle_rt_print_cstr("' ");
  switch (category) {
    case BUCLE_RT_STATUS_ALLOCATION_FAILED:
      bucle_rt_print_cstr("ran out of memory building the result");
      break;
    case BUCLE_RT_STATUS_INVALID_INPUT:
      bucle_rt_print_cstr("rejected its input");
      break;
    case BUCLE_RT_STATUS_SINGULAR:
      bucle_rt_print_cstr("found the matrix singular");
      break;
    case BUCLE_RT_STATUS_NOT_POSITIVE_DEFINITE:
      bucle_rt_print_cstr("found the matrix not positive definite");
      break;
    case BUCLE_RT_STATUS_BREAKDOWN:
      bucle_rt_print_cstr("broke down");
      break;
    case BUCLE_RT_STATUS_ITERATION_LIMIT:
      bucle_rt_print_cstr("reached its iteration limit");
      break;
    default:
      /* A category this runtime does not know is still a failure, and losing
       * it silently is the defect 7-C exists to remove. */
      bucle_rt_print_cstr("failed with status ");
      bucle_rt_print_i64((int64_t)category);
      break;
  }
  /* -1 is the spelling for "this category carries no position". */
  if (position >= 0) {
    bucle_rt_print_cstr(" at ");
    bucle_rt_print_i64(position);
  }
  bucle_rt_print_cstr("\n");
  bucle_rt_exit(1);
}

/* BUCHAR/5-36: one axis of a fixed-extent `array` subscript. The array is inline
 * storage with no header, so lowering passes the axis's compile-time extent and
 * addresses the element itself; this is only the check, worded as the dynarray
 * and list ones are (DG-1-37-C). It knows no payload, so it lives here rather
 * than beside the collections, and a program indexing only an `array` links no
 * collection runtime.
 *
 * BUCHAR/5-37: the report is its own function, as buchar_dynarray_oob is. A
 * call that never returns is cold, so LLVM keeps the reporter out of line and
 * inlines only the comparison; with the prints in this body, every check no
 * fact removes carried its own copy of all five calls and the exit. */
void buchar_array_oob(int64_t index, int64_t bound) {
  bucle_rt_print_cstr("array index ");
  bucle_rt_print_i64(index);
  bucle_rt_print_cstr(" out of range [0, ");
  bucle_rt_print_i64(bound);
  bucle_rt_print_cstr(")\n");
  bucle_rt_exit(1);
}

int64_t buchar_array_index(int64_t index, int64_t bound) {
  if (index < 0 || index >= bound) buchar_array_oob(index, bound);
  return index;
}

void buchar_sparse_index_error(int64_t row, int64_t column) {
  bucle_rt_print_cstr("sparsematrix index [");
  bucle_rt_print_i64(row);
  bucle_rt_print_cstr(", ");
  bucle_rt_print_i64(column);
  bucle_rt_print_cstr("] out of range\n");
  bucle_rt_exit(1);
}

void buchar_sparse_absent_error(int64_t row, int64_t column) {
  bucle_rt_print_cstr("sparsematrix .update at [");
  bucle_rt_print_i64(row);
  bucle_rt_print_cstr(", ");
  bucle_rt_print_i64(column);
  bucle_rt_print_cstr("]: no stored entry there; a finalised matrix cannot "
                      "gain one\n");
  bucle_rt_exit(1);
}

void buchar_sparse_coord_error(void) {
  bucle_rt_print_cstr("sparse coordinate outside the declared matrix shape\n");
  bucle_rt_exit(1);
}
