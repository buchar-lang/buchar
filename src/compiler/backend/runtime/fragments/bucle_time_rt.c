/* =============================================
 * File: src\compiler\backend\runtime\fragments\bucle_time_rt.c
 * =============================================
 * This file is part of the Buchar and Bucle Project.
 * SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
 * SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
 * BUCLE's Unified Chassis for Language Engineering
 *
 * BUCLE/RUNTIME-10 - the clocks.
 *
 * WHAT THIS FIXES. A compiled program could not read a clock at all. Not a
 * monotonic one, not the calendar, not the cycle counter - the runtime had no
 * notion of time in any fragment, any door, or any language surface.
 * BUCHAR/BENCHMARK-LINSOLVE1 recorded the consequence rather than working
 * around it quietly: it timed whole processes from the outside and cancelled
 * process startup, matrix construction, provider loading and symbolic analysis
 * with a two-point slope estimator over `repeats` and `2*repeats`, because the
 * program under measurement had no way to say when it started.
 *
 * WHY IT IS BUCLE'S AND NOT A LANGUAGE'S. LA1's own test, and the same one
 * RUNTIME-4 applied to the string algorithms and 7-I to the elementary
 * functions: reading a clock contains no language decision. A clock is a clock
 * in BASIC and in BUCHAR. What a language decides is the spelling of its
 * surface and the type it hands back, and those live in the language's tables,
 * not here.
 *
 * WHY A FRAGMENT OF ITS OWN. A cluster is linked whole (RUNTIME-3A/3B), so the
 * question is always what a program acquires by using one symbol. Putting these
 * in bucle_math_rt.c would put the whole libm declaration set into a program
 * whose only sin is that it timed a loop; putting them in bucle_arith_rt.c
 * would tie the clocks to the integer-division contract. That is the same
 * judgement, and the same three-sentence argument, that bucle_oom_rt.c and
 * bucle_arith_rt.c each recorded.
 *
 * NO STATE, AND NO ALLOCATION. Every function here is one platform call or one
 * instruction. Nothing is cached between calls - the monotonic door reads the
 * frequency every time, which is a load from a page the kernel shares with
 * every process - so this fragment holds no process-wide mutable state and
 * takes neither of RUNTIME-8's two allocation doors, having nothing to
 * allocate.
 *
 * THREE SYMBOLS, THREE QUESTIONS. They are not substitutes and the doors say
 * why at length: "how long did that take", "how many cycles did that take", and
 * "what time is it". Only the first is safe to subtract from itself, and only
 * the last can move backwards. A fourth - process CPU time, through
 * GetProcessTimes - was weighed and declined at the doors on its granularity.
 *
 * WHAT IS NOT HERE, AND CANNOT BE. A measured computation with no observable
 * effect may still be optimized away between two clock reads: these calls are
 * barriers for memory, not for arithmetic on locals. No runtime facility can
 * change that, so it belongs in the language guides as a property of
 * measurement rather than here as a defect to fix.
 */

#include "bucle_rt_platform.h"
#include "bucle_rt_abi.h"

/* ── the clocks ─────────────────────────────────────────────────────────────
 *
 * Each is its platform door and nothing else. The bodies are thin on purpose:
 * everything a caller has to know about which clock to reach for is at the
 * doors in bucle_rt_platform.h, stated once, where a future non-Windows backend
 * replacing the entry points will also be replacing the prose that describes
 * them. Restating any of it here would be the second copy that drifts.
 *
 * They are separate symbols rather than one entry point taking a selector,
 * because a selector would be a run-time branch on a compile-time fact and
 * would defeat the inlining that makes the cycle counter a single instruction
 * at the call site. */

/* Seconds on the monotonic clock. Differences are meaningful; the absolute
 * value is not. */
double bucle_time_monotonic_seconds(void) {
  return bucle_rt_monotonic_seconds();
}

/* The processor's cycle counter, raw and uncalibrated. */
int64_t bucle_time_cycles(void) {
  return bucle_rt_cycles();
}

/* Milliseconds since the Unix epoch, from the wall clock. This one jumps; it
 * answers what time it is, never how long something took. */
int64_t bucle_time_unix_ms(void) {
  return bucle_rt_unix_ms();
}
