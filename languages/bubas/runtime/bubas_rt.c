/* =============================================
 * File: languages\bubas\runtime\bubas_rt.c
 * =============================================
 * This file is part of the Buchar and Bucle Project (c) 1995-2026 North Bohemian Computing Factory
 * BUBAS's Ultrasimple BUCLE Applied Syntax
 *
 * BUCLE/RUNTIME-2 - the BUBAS print and pow runtime, as a runtime fragment.
 *
 * This file is the revival of languages/bubas/runtime/bubas_runtime.cpp, which
 * was 41 lines of ordinary C++ listed in the manifest but compiled by no CMake
 * list, while all five of its symbols were materialized as IR in
 * languages/bubas/lowering/src/bubas_runtime.cpp. It is the campaign's own
 * prehistory: the native route, tried and abandoned because there was no
 * mechanism to carry it into a program. There is one now.
 *
 * The behaviour reproduced here is the *emitted* runtime's, not the orphaned
 * file's. The two had drifted apart while nothing compiled the latter:
 *   - print_string took a `const char*` there and takes a BubasString payload
 *     here, which is what lowering has always passed;
 *   - print_tab tracked a 14-column zone there and emits one tab character
 *     here, which is what every BUBAS golden records.
 * Converting a runtime is not the place to change what a program prints, so the
 * emitted behaviour is authoritative and the description is corrected to match.
 *
 * The remaining sixteen BUBAS symbols stay IRBuilder-materialized until
 * RUNTIME-3B, so a BUBAS program's runtime module is assembled from a fragment
 * and from IRBuilder definers at once. That mixed state is the normal condition
 * of this campaign for its whole duration, which is why it is proved here at
 * forty lines rather than discovered at five thousand.
 */

#include "bucle_rt_platform.h"
#include "bubas_rt_abi.h"

/* The ARC payload lowering passes to print_string. bubas_rt_abi.h declares the
 * handle opaque, as a runtime payload should be to anything but its owner; the
 * layout is completed here because this file is that owner. It still mirrors
 * getBubasStringStructTy in the lowering materializer, which keeps the other
 * sixteen symbols - RUNTIME-3B converts those and the duplication ends with it. */
struct BubasString {
  int64_t len;
  char*   data;
};

void bubas_print_number(double value) {
  /* %g suppresses trailing zeros, which is BASIC numeric display style. */
  bucle_rt_print_f64_g(value);
}

void bubas_print_string(BubasString* s) {
  bucle_rt_print_cstr(s->data);
}

void bubas_print_newline(void) {
  bucle_rt_print_cstr("\n");
}

/* The BASIC comma separator. */
void bubas_print_tab(void) {
  bucle_rt_print_cstr("\t");
}

/* BASIC `^`. */
double bubas_pow(double base, double exp) {
  return bucle_rt_pow(base, exp);
}
