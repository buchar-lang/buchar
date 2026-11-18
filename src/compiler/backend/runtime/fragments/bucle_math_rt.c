/* =============================================
 * File: src\compiler\backend\runtime\fragments\bucle_math_rt.c
 * =============================================
 * This file is part of the Buchar and Bucle Project.
 * SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
 * SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
 * BUCLE's Unified Chassis for Language Engineering
 *
 * Derivation: original. Written for this runtime over the platform's
 * documented API and the C runtime; no other implementation was a source.
 *
 * BUCLE/RUNTIME-7 (7-I) - the elementary functions, as one shared fragment.
 *
 * WHAT THIS FIXES. BUCHAR's seventeen scalar math builtins and BUBAS's eleven
 * were mapped in the language lowering tables straight to libm names - `sin`,
 * `exp`, `fabs`, `fmin` - which lowering emitted as external calls into the
 * user's OWN module. They reached no fragment, no platform header, no ABI
 * description and no audit, and they put thirteen unowned symbols and a whole
 * CRT DLL into every program that used them. RUNTIME-2's claim that a CRT swap
 * "changes one file rather than every fragment" was true and beside the point
 * for exactly these, so the campaign's fourth stated outcome was not achieved
 * for the numerical half of either language until this file existed.
 *
 * WHY IT IS BUCLE'S AND NOT A LANGUAGE'S. DG-RT-I approved a BUCHAR fragment
 * modelled on pascalli_math_rt.c; the survey that implemented it found the same
 * defect in BUBAS, and a BUCHAR-private fragment would have fixed one language
 * and left the other spelling `sin` in its user modules. Every function here is
 * a leaf over binary64 with no language policy in it whatever - sin(x) is sin(x)
 * in BASIC and in BUCHAR - which is precisely the test LA1 applies, and the same
 * test that put the shared string algorithms in bucle_string_rt.c. So BUCHAR's
 * nineteen and BUBAS's eleven name the same twenty symbols, and a language
 * adds none of its own. Seventeen, eleven and eighteen when 7-I wrote that
 * sentence; BUCHAR/9-1 bound atan2 and log2, and both are leaves over binary64
 * on exactly the test above, so they landed here rather than in a language.
 *
 * WHAT A LANGUAGE STILL OWNS, and it is the reason PASCALLI appears nowhere
 * below. Anything with a decision in it: pascal_abs_f64 returns -0.0 where fabs
 * returns 0.0, pascal_round is half away from zero INTO an int64, pascal_trunc
 * is a conversion rather than a call. Those stay in pascalli_math_rt.c, and they
 * share this file's implementations the OTHER way - through the always_inline
 * bucle_rt_* doors in bucle_rt_platform.h, which is what pascal_sqrt already
 * does. Rewiring pascal_sqrt to bucle_math_sqrt would trade an inlined sqrtsd
 * for a cross-fragment call, so "share the door" and "share the symbol" are two
 * mechanisms and a language picks the one that fits what it is adding.
 *
 * ONE FRAGMENT FOR TWENTY LEAVES. DG-RT-B's closure rule does not bind them
 * together: they share no state and call nothing but the doors. They are one
 * fragment for pascalli_math_rt.c's reason - they are one builtin-table group,
 * and the residue in a program that calls one of them is nineteen
 * two-instruction functions the optimizer removes. What that residue costs at
 * -O 0 is the same cost RUNTIME-3A, 3B, 5 and 6 each recorded, and the same
 * gain: an uncalled signature is checked against emitted IR.
 *
 * ONE PLACE ARITHMETIC HAS MOVED, and 7-I did not move it. Every body computed
 * what the lowering table's libm name computed before; 7-J, which owns what
 * these OUGHT to compute, changed bucle_math_fmin and bucle_math_fmax to
 * propagate a NaN so the scalar selections agree with the whole-vector ones.
 * The reason is at those two bodies. Two further departures are stated at the
 * doors rather than here, because they are the doors' and predate both slices:
 * bucle_rt_sqrt is sqrtsd and bucle_rt_abs_f64 is an `and` of the sign bit,
 * both exact, both errno-free.
 */

#include "bucle_rt_platform.h"
#include "bucle_rt_abi.h"

/* ── powers and roots ───────────────────────────────────────────────────── */

/* The `^` operator's kernel, and the one symbol here that no builtin table
 * names: core lowering emits it directly for every language whose power
 * operator it lowers. BUBAS keeps bubas_pow, which forwards to the same door -
 * a language symbol that was already owned, described and audited, so this
 * slice has no reason to retire it. */
double bucle_math_pow(double base, double exponent) {
  return bucle_rt_pow(base, exponent);
}

double bucle_math_sqrt(double x) { return bucle_rt_sqrt(x); }

/* ── rounding and selection ─────────────────────────────────────────────── */

double bucle_math_floor(double x) { return bucle_rt_floor(x); }
double bucle_math_ceil(double x) { return bucle_rt_ceil(x); }

/* Magnitude of a real, and the one name here that is not the C one: `abs` is
 * the integer function in C, so the width is in the symbol to keep the pair
 * with buchar_abs_i64 readable. */
double bucle_math_abs_f64(double x) { return bucle_rt_abs_f64(x); }

/* BUCLE/RUNTIME-7 (7-J): the two-operand selections PROPAGATE a NaN, and this
 * is the one place in this file where arithmetic moved.
 *
 * 7-G pinned the whole-vector reductions on 7-D's rule 2 - a NaN dominates,
 * because nothing is ordered against it and a workspace holding one is exactly
 * the poison a solver must not read as a number - and recorded that the SCALAR
 * spelling disagreed: `min(a, b)` reached libm fmin, which returns the non-NaN
 * operand and therefore hides one. A program got either behaviour depending on
 * which spelling it reached for, which t831 states as a test.
 *
 * They converge on the reductions' answer rather than on libm's. The
 * reductions' behaviour was chosen on a numerical-computing argument; the
 * scalar's was inherited from whatever libm happened to be linked. Nothing is
 * added to the ABI - these are the same two symbols with three more lines.
 *
 * `x != x` is C's unordered inequality and is the NaN test; no fast-math flag
 * reaches this fragment, so it survives to the bitcode. The non-NaN path still
 * goes through the door, so the -0.0/+0.0 case moves nowhere. */
double bucle_math_fmin(double a, double b) {
  if (a != a) return a;
  if (b != b) return b;
  return bucle_rt_fmin(a, b);
}

double bucle_math_fmax(double a, double b) {
  if (a != a) return a;
  if (b != b) return b;
  return bucle_rt_fmax(a, b);
}

/* ── trigonometric ──────────────────────────────────────────────────────── */

double bucle_math_sin(double x) { return bucle_rt_sin(x); }
double bucle_math_cos(double x) { return bucle_rt_cos(x); }
double bucle_math_tan(double x) { return bucle_rt_tan(x); }
double bucle_math_asin(double x) { return bucle_rt_asin(x); }
double bucle_math_acos(double x) { return bucle_rt_acos(x); }
double bucle_math_atan(double x) { return bucle_rt_atan(x); }

/* BUCHAR/9-1. The quadrant-correct arctangent, and the only two-operand body in
 * this file that is not a selection. `atan(y / x)` cannot answer it: the
 * division throws away the two signs, so the second quadrant and the fourth
 * arrive here as the same ratio. The door is not new - the complex runtime has
 * reached it since BUCHAR/1-3D, where the principal argument of a complex number
 * IS this function - so this adds a shared symbol over a call the CRT already
 * had to answer, not a demand on it. */
double bucle_math_atan2(double y, double x) { return bucle_rt_atan2(y, x); }

/* ── exponential and logarithmic ────────────────────────────────────────── */

double bucle_math_exp(double x) { return bucle_rt_exp(x); }

/* The natural logarithm, under the CRT's name rather than either language's:
 * BUCHAR writes `ln` and BASIC writes `LN`, and neither spelling belongs in a
 * shared symbol that sits beside log10 and log1p. */
double bucle_math_log(double x) { return bucle_rt_log(x); }

/* BUCHAR/9-1. Base two, beside base ten and for base ten's reason: the CRT
 * computes it in one step where `bucle_math_log(x) / bucle_math_log(2.0)`
 * rounds twice, and a power of two is exactly where a caller expects the whole
 * number the quotient form can miss. This one IS a new name in the import
 * table - unlike atan2 above, nothing reached log2 before - and it is listed in
 * the audit's allowlist on that footing. */
double bucle_math_log2(double x) { return bucle_rt_log2(x); }
double bucle_math_log10(double x) { return bucle_rt_log10(x); }

double bucle_math_expm1(double x) { return bucle_rt_expm1(x); }
double bucle_math_log1p(double x) { return bucle_rt_log1p(x); }
