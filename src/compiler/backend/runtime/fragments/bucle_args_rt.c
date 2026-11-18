/* =============================================
 * File: src\compiler\backend\runtime\fragments\bucle_args_rt.c
 * =============================================
 * This file is part of the Buchar and Bucle Project.
 * SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
 * SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
 * BUCLE's Unified Chassis for Language Engineering
 *
 * Derivation: original. The tokenizer implements the Microsoft C runtime's
 * documented command-line parsing rules, a specification rather than an
 * implementation; no other implementation was a source.
 *
 * BUCLE/CMDLN-ARGS-1 - the program's command-line arguments.
 *
 * WHAT THIS FIXES. A compiled program could not see a single argument: `main`
 * takes none, the JIT calls it with none, and no fragment, door or language
 * surface named one.
 *
 * WHY IT IS BUCLE'S AND NOT A LANGUAGE'S. LA1's own test, as for the clocks:
 * splitting a command line contains no language decision. What a language
 * decides is the spelling of its surface - `argv(i)`, `ParamStr(i)`,
 * `COMMAND$(i)` - and whether an index out of range is an error, and those live
 * in its own tables and lowering.
 *
 * THE CONTRACT (DG-CMDLN-B). `bucle_args_count` is the number of USER arguments,
 * excluding the program name. `bucle_args_get(0)` is the program name and
 * `1..count` are the user arguments; any other index yields an empty string
 * rather than a trap, so the primitive states no language policy and a language
 * wanting a trap checks the count itself.
 *
 * THE PROGRAM NAME DIFFERS BY DOMAIN, AND IS NOT HIDDEN. An executable reports
 * the path it was started as; under `bucle run` the host reports the source
 * file's path. Nothing may rely on the two being equal.
 *
 * WHY THE SPLITTER IS HERE (DG-CMDLN-A). The runtime reads the platform's wide
 * command line and splits it with the UCRT's own rules, rather than taking the
 * `argv` crt2.o builds. That `argv` is code-page converted and lossy in an
 * executable without a UTF-8 manifest, and under the JIT the running process is
 * the compiler, so there is no program `argv` at all. jit.cpp answers the second
 * by defining the platform symbol as a host thunk over a command line it
 * composed; the splitting stays in this file alone, so both domains agree on
 * where an argument ends by construction.
 *
 * NO STATE. Every call rereads the command line and scans it again. A table
 * built once would be process-wide state (DG-1-18-D) and an allocation HEAPTRC
 * would have to either count as a leak or be taught to forgive. A command line
 * is at most 32767 code units, so a rescan per call costs nothing a program
 * reading its arguments can measure.
 */

#include "bucle_rt_platform.h"
#include "bucle_rt_alloc.h"
#include "bucle_rt_abi.h"

/* Store one code unit of the wanted token, or only count it when `out` is null,
 * so one walk serves both the sizing pass and the copying pass. */
static void put_unit(uint16_t* out, int64_t* units, uint16_t unit) {
  if (out) out[*units] = unit;
  ++*units;
}

/* Walk the command line exactly as the UCRT's parse_command_line does.
 *
 * Returns the number of tokens, the program name included. The code units of
 * token `wanted` (0 = the program name), after quote and backslash processing,
 * are written to `out` when it is non-null and counted in `*units` either way.
 *
 * The program name follows a rule of its own: it ends at the first space or tab
 * outside quotes, quotes are dropped, and backslashes are always literal - a
 * Windows path cannot contain a quote, so there is nothing to escape.
 *
 * Every later argument follows the rules the C runtime documents:
 *   2N backslashes + quote    -> N backslashes, and the quote toggles quoting;
 *   2N+1 backslashes + quote  -> N backslashes and a literal quote;
 *   N backslashes, no quote   -> N backslashes;
 *   two quotes inside quotes  -> one literal quote. */
static int64_t scan_command_line(const uint16_t* p, int64_t wanted,
                                 uint16_t* out, int64_t* units) {
  *units = 0;

  int in_quotes = 0;
  for (;;) {
    const uint16_t c = *p;
    if (c == 0) break;
    if (c == '"') {
      in_quotes = !in_quotes;
      ++p;
      continue;
    }
    if (!in_quotes && (c == ' ' || c == '\t')) break;
    if (wanted == 0) put_unit(out, units, c);
    ++p;
  }

  int64_t index = 0;
  in_quotes = 0;
  for (;;) {
    while (*p == ' ' || *p == '\t') ++p;
    if (*p == 0) break;
    ++index;
    const int wanted_here = index == wanted;
    for (;;) {
      int copy_character = 1;
      int64_t backslashes = 0;
      while (*p == '\\') {
        ++p;
        ++backslashes;
      }
      if (*p == '"') {
        if (backslashes % 2 == 0) {
          if (in_quotes && p[1] == '"') {
            ++p;
          } else {
            copy_character = 0;
            in_quotes = !in_quotes;
          }
        }
        backslashes /= 2;
      }
      for (; backslashes > 0; --backslashes)
        if (wanted_here) put_unit(out, units, '\\');
      if (*p == 0 || (!in_quotes && (*p == ' ' || *p == '\t'))) break;
      if (copy_character && wanted_here) put_unit(out, units, *p);
      ++p;
    }
  }
  return index + 1;
}

/* The number of user arguments, excluding the program name. */
int64_t bucle_args_count(void) {
  int64_t units = 0;
  return scan_command_line(bucle_rt_command_line(), -1, 0, &units) - 1;
}

/* Argument `index` as a fresh language ARC string, through the language's
 * bucle_string_arc_from_bytes adapter. Index 0 is the program name; an index
 * outside 0..count yields an empty string. */
void* bucle_args_get(int64_t index) {
  const uint16_t* line = bucle_rt_command_line();
  int64_t units = 0;
  const int64_t tokens = scan_command_line(line, index, 0, &units);
  if (index < 0 || index >= tokens || units == 0)
    return bucle_string_arc_from_bytes("", 0);

  uint16_t* wide = (uint16_t*)bucle_rt_alloc_n_checked(units, sizeof(uint16_t),
                                                       "argument");
  scan_command_line(line, index, wide, &units);
  const int32_t length = bucle_rt_utf8_from_utf16(wide, (int32_t)units, 0, 0);
  char* bytes = (char*)bucle_rt_alloc_checked(length, "argument");
  bucle_rt_utf8_from_utf16(wide, (int32_t)units, bytes, length);
  void* result = bucle_string_arc_from_bytes(bytes, length);
  bucle_rt_free(bytes);
  bucle_rt_free(wide);
  return result;
}

/* ── the environment ────────────────────────────────────────────────────────
 *
 * BUCHAR/1-95 (DG-1-95-B). Environment variable `name` as a fresh language
 * string, and the empty string when it is unset or empty - one answer for both,
 * as an index past the last argument is one answer above. A program that must
 * tell the two apart has no need the reported cases showed.
 *
 * It sits with the command line because both are what the process was STARTED
 * with: a program that reads its configuration must not acquire a file handle
 * or a clock to do it, which is the closure rule this fragment was cut on.
 *
 * Under the JIT the environment is the compiler's, which is the shell's the
 * user ran `bucle run` from - the same block an executable started from that
 * shell inherits - so no host thunk is needed, unlike the command line.
 *
 * The size is asked first and the value read second; a value that grew between
 * the two is read again at its new size rather than truncated. */
void* bucle_env_get(const char* name) {
  uint32_t units = bucle_rt_env_wide(name, 0, 0);
  while (units > 0) {
    uint16_t* wide = (uint16_t*)bucle_rt_alloc_n_checked(units, sizeof(uint16_t),
                                                         "getenv");
    const uint32_t got = bucle_rt_env_wide(name, wide, units);
    if (got > 0 && got < units) {
      const int32_t length = bucle_rt_name_utf8(wide, (int32_t)got, 0, 0);
      char* bytes = (char*)bucle_rt_alloc_checked(length, "getenv");
      void* result = 0;
      bucle_rt_name_utf8(wide, (int32_t)got, bytes, length);
      result = bucle_string_arc_from_bytes(bytes, length);
      bucle_rt_free(bytes);
      bucle_rt_free(wide);
      return result;
    }
    bucle_rt_free(wide);
    units = got;
  }
  return bucle_string_arc_from_bytes("", 0);
}
