/* =============================================
 * File: src\compiler\backend\runtime\fragments\bucle_console_rt.c
 * =============================================
 * This file is part of the Buchar and Bucle Project.
 * SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
 * SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
 * BUCLE's Unified Chassis for Language Engineering
 *
 * Derivation: original. Written for this runtime over the platform's
 * documented API and the C runtime; no other implementation was a source.
 *
 * PASCALLI/STR-PLUS - console input, as a BUCLE-owned runtime fragment.
 * BUCHAR/1-102 added the one console output operation printf has no door for:
 * flushing standard output, for a language's `flush`.
 *
 * WHY IT IS BUCLE'S. Taking the next character from standard input, or the rest
 * of a line, contains no language decision; what a language decides is which
 * of its statements asks for it. Core's Read lowering is the caller, for a
 * `char` target and for the line end ReadLn discards.
 *
 * WHY IT IS A FRAGMENT OF ITS OWN (DG-STR-PLUS-D). A fragment cluster is linked
 * whole. In the string fragment these two dragged the string algorithms, the
 * language's string adapters and ARC into a program that reads only numbers.
 * Their closure here is the platform doors and nothing else, so a program pays
 * for exactly what it reads.
 *
 * A character is returned zero-extended, so a byte above 127 reads as 128..255,
 * and as 0 at the end of input, where the number and line readers leave their
 * target as it was. */

#include "bucle_rt_platform.h"
#include "bucle_rt_abi.h"

int64_t bucle_read_char(void) {
  char c = 0;
  bucle_rt_read_char(&c);
  return (int64_t)(uint8_t)c;
}

void bucle_read_skip_line(void) {
  bucle_rt_skip_line();
}

/* Standard output reaches a console at every write, but a pipe or a file only
 * when its buffer fills or the program exits. A line written without its end -
 * a progress line, a prompt - is seen while the program runs only after this.
 * It answers nothing (DG-1-102-A). */
void bucle_stdout_flush(void) {
  (void)bucle_rt_stdout_flush();
}
