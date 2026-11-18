/* =============================================
 * File: languages\bubas\runtime\bubas_rt.c
 * =============================================
 * This file is part of the Buchar and Bucle Project.
 * SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
 * SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
 * BUBAS's Ultrasimple BUCLE Applied Syntax
 *
 * Derivation: original. Written for this runtime; no other implementation was
 * a source.
 *
 * BUCLE/RUNTIME-3B - the BUBAS scalar runtime, as a runtime fragment.
 *
 * This file began at RUNTIME-2 as the revival of the orphaned native
 * languages/bubas/runtime/bubas_runtime.cpp - 41 lines of C++ listed in the
 * manifest and compiled by no CMake list, while every one of its symbols was
 * materialized as IR. It carried print and pow, and it existed to prove that a
 * program's runtime module can be assembled from a fragment and from IRBuilder
 * definers at once. RUNTIME-3B is where that mixed state ends for BUBAS.
 *
 * One fragment, one ABI cluster (DG-RT-B). What is here is everything that
 * touches no BubasString: the scalar print helpers, the numeric builtins, the
 * numeric half of INPUT, and the error exit. They share no state and call
 * nothing of each other, and are one fragment for the reason PASCALLI's six
 * scalar builtins are - they are one builtin-table group whose residue in a
 * program that calls one of them is a handful of three-instruction functions.
 * The string closure is bubas_string_rt.c, and bubas_print_string moved there
 * with the layout it reads.
 *
 * The behaviour reproduced here is the *emitted* runtime's, not the orphaned
 * file's. The two had drifted apart while nothing compiled the latter:
 *   - print_string took a `const char*` there and takes a BubasString payload
 *     here, which is what lowering has always passed;
 *   - print_tab tracked a 14-column zone there and emits one tab character
 *     here, which is what every BUBAS golden records.
 * Converting a runtime is not the place to change what a program prints, so the
 * emitted behaviour is authoritative and the description is corrected to match.
 */

#include "bucle_rt_platform.h"
#include "bubas_rt_abi.h"

/* ── output ─────────────────────────────────────────────────────────────── */

void bubas_print_number(double value) {
  /* %g suppresses trailing zeros, which is BASIC numeric display style. */
  bucle_rt_print_f64_g(value);
}

void bubas_print_newline(void) {
  bucle_rt_print_cstr("\n");
}

/* The BASIC comma separator. */
void bubas_print_tab(void) {
  bucle_rt_print_cstr("\t");
}

/* ── numeric builtins ───────────────────────────────────────────────────── */

/* BASIC `^`. */
double bubas_pow(double base, double exp) {
  return bucle_rt_pow(base, exp);
}

/* BASIC SGN. Written as nested conditionals rather than as arithmetic on the
 * comparisons so that NaN falls to zero, which is what the emitted body's pair
 * of ordered compares and selects gives. */
double bubas_sgn(double x) {
  if (x > 0.0) return 1.0;
  if (x < 0.0) return -1.0;
  return 0.0;
}

/* BASIC RND, in [0, 1). The divisor is 2^31 rather than RAND_MAX + 1, which is
 * what the emitted body multiplies by; on a CRT whose RAND_MAX is 32767 the
 * result is therefore confined to [0, 2^-16), and that is the behaviour every
 * BUBAS golden records. Changing the distribution is a BUBAS language decision,
 * not a conversion. */
double bubas_rnd(void) {
  return (double)bucle_rt_random() * (1.0 / 2147483648.0);
}

/* Seed deterministically, so a program's RND sequence is reproducible. See the
 * pseudo-random note in bucle_rt_platform.h for what this means under
 * `bucle run`, where the JIT shares the compiler process's generator. */
void bubas_rng_init(void) {
  bucle_rt_seed_random(42);
}

/* ── input ──────────────────────────────────────────────────────────────── */

/* INPUT of a numeric variable. The conversion count is discarded, as it is in
 * the emitted body, so a non-numeric line leaves the slot uninitialised rather
 * than reporting an error. */
double bubas_input_number(void) {
  double value;
  bucle_rt_read_f64(&value);
  return value;
}

/* ── errors ─────────────────────────────────────────────────────────────── */

/* Report and terminate. Three writes where the emitted body used one printf
 * with an embedded conversion: the platform door offers text and integer
 * printing rather than a format string, and the bytes reaching stdout are the
 * same. */
void bubas_error(int64_t code) {
  bucle_rt_print_cstr("? Error ");
  bucle_rt_print_i64(code);
  bucle_rt_print_cstr("\n");
  bucle_rt_exit(1);
}
