/* =============================================
 * File: src\compiler\backend\runtime\fragments\bucle_time_rt.c
 * =============================================
 * This file is part of the Buchar and Bucle Project.
 * SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
 * SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
 * BUCLE's Unified Chassis for Language Engineering
 *
 * Derivation: derived from Howard Hinnant's days_from_civil
 * (chrono-Compatible Low-Level Date Algorithms), for calendar_days alone: its
 * era arithmetic and constants are that algorithm's, which the paper donates
 * to the public domain ("Consider these donated to the public domain",
 * confirmed on the author's page on 2026-11-18). The rest is original glue
 * over the platform clock.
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

/* ── the calendar, as a manifest writes it ──────────────────────────────────
 *
 * BUCHAR/1-95 (DG-1-95-B). The local wall clock as ISO 8601 with milliseconds
 * and the UTC offset, `2026-11-13T14:05:09.123+01:00`: what a run's manifest
 * records, readable by a person and exact as an instant. A string rather than
 * a record of fields, because the need is a line in a file and a record type
 * would be a language addition for fields nobody asked for.
 *
 * The offset is the difference between the local and the UTC fields of ONE
 * reading (bucle_rt_calendar_now), in minutes. Seconds and milliseconds are
 * equal in the two by construction - every zone in use is a whole number of
 * minutes from UTC - so they take no part. A UTC machine prints `+00:00`, not
 * `Z`: one spelling for every machine is what a program comparing two
 * manifests can rely on.
 *
 * The conversions refuse no instant after 1601, so the fallback below - UTC
 * with a zero offset - is a formality kept because a door that can fail is
 * answered, not because it is reached.
 */

/* Days from 1970-01-01 to a proleptic Gregorian date: the era arithmetic that
 * needs no table and no loop, valid for every year a SYSTEMTIME can carry. */
static int64_t calendar_days(int64_t year, int64_t month, int64_t day) {
  const int64_t y = year - (month <= 2 ? 1 : 0);
  const int64_t era = (y >= 0 ? y : y - 399) / 400;
  const int64_t of_era = y - era * 400;
  const int64_t of_year = (153 * (month + (month > 2 ? -3 : 9)) + 2) / 5 +
                          day - 1;
  const int64_t of_cycle = of_era * 365 + of_era / 4 - of_era / 100 + of_year;
  return era * 146097 + of_cycle - 719468;
}

static int64_t calendar_minutes(const BucleRtCalendar* c) {
  return calendar_days(c->year, c->month, c->day) * 1440 + c->hour * 60 +
         c->minute;
}

static char* calendar_digits(char* at, int64_t value, int width) {
  int i = 0;
  for (i = width - 1; i >= 0; --i) {
    at[i] = (char)('0' + value % 10);
    value /= 10;
  }
  return at + width;
}

void* bucle_time_local_iso(void) {
  BucleRtCalendar utc;
  BucleRtCalendar local;
  char text[32];
  char* at = text;
  int64_t offset = 0;
  if (!bucle_rt_calendar_now(&utc, &local)) local = utc;
  offset = calendar_minutes(&local) - calendar_minutes(&utc);

  at = calendar_digits(at, local.year, 4);
  *at++ = '-';
  at = calendar_digits(at, local.month, 2);
  *at++ = '-';
  at = calendar_digits(at, local.day, 2);
  *at++ = 'T';
  at = calendar_digits(at, local.hour, 2);
  *at++ = ':';
  at = calendar_digits(at, local.minute, 2);
  *at++ = ':';
  at = calendar_digits(at, local.second, 2);
  *at++ = '.';
  at = calendar_digits(at, local.millisecond, 3);
  *at++ = offset < 0 ? '-' : '+';
  if (offset < 0) offset = -offset;
  at = calendar_digits(at, offset / 60, 2);
  *at++ = ':';
  at = calendar_digits(at, offset % 60, 2);
  return bucle_string_arc_from_bytes(text, (int64_t)(at - text));
}
