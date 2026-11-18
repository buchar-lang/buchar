/* =============================================
 * File: languages\bubas\runtime\bubas_string_rt.c
 * =============================================
 * This file is part of the Buchar and Bucle Project.
 * SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
 * SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
 * BUBAS's Ultrasimple BUCLE Applied Syntax
 *
 * Derivation: original. Written for this runtime; no other implementation was
 * a source.
 *
 * BUCLE/RUNTIME-3B - the BubasString runtime, as a runtime fragment.
 *
 * One fragment, one ABI cluster (DG-RT-B). This is everything that knows the
 * BubasString layout: the allocation chain, the two derivations, and the five
 * BASIC builtins that produce or consume a string. Splitting it would mean
 * spelling the layout twice, which is exactly what RUNTIME-2 had to do while
 * bubas_print_string lived in the scalar fragment and the other sixteen symbols
 * were still IRBuilder - that duplication ends here, and print_string moves in
 * with the layout it reads.
 *
 * The IRBuilder materializer this replaces had to document its dependency order
 * in prose and call its definers in that order, because a definer fills a
 * function only if some earlier definer already declared it; it even had to run
 * the from_cstr -> alloc -> init -> destructor chain a second time after
 * read_string, in case read_string had introduced a fresh declaration. A
 * translation unit has no such rule, which is the point of the campaign.
 *
 * Faithfulness note. The behaviour here is the *emitted* runtime's. Neither
 * reader checks its conversion count, so a failed INPUT still yields whatever
 * the storage held, exactly as the IR does today; making that a diagnostic is a
 * BUBAS language decision and not this slice's.
 */

#include "bucle_rt_platform.h"
#include "bucle_rt_arc.h"
#include "bucle_rt_string.h"
#include "bucle_rt_alloc.h"
#include "bubas_rt_abi.h"

/* bubas_rt_abi.h declares the handle opaque, as a runtime payload should be to
 * anything but its owner. This file is that owner.
 *
 * { i64 len, i8* data } - no capacity field, because a BUBAS string is
 * immutable: every operation that would change one builds a new one. `data`
 * always holds `len` bytes followed by a NUL, so a payload can be handed to a
 * CRT string function. */
struct BubasString {
  int64_t len;
  char*   data;
};

/* ── ARC type registration ──────────────────────────────────────────────── */

static const BucleArcTypeDesc kBubasStringDesc = {
  "bubas_string",
  sizeof(struct BubasString),
  bubas_string_arc_destructor,
  0, 0, 0
};

/* The type-id cache. Internal, and correct as internal since RUNTIME-1: a
 * program has exactly one runtime module, so there is one definition of this
 * cache per program and the type takes one registry slot. It was LinkOnceODR +
 * COMDAT while the IRBuilder definers materialized a copy per module - a
 * property of that materialization rather than a requirement of ARC. */
static uint32_t kBubasStringTypeId = BUCLE_RT_ARC_UNREGISTERED;

void bubas_strings_init(void) {
  if (kBubasStringTypeId != BUCLE_RT_ARC_UNREGISTERED) return;
  kBubasStringTypeId = bucle_arc_register_type((void*)&kBubasStringDesc);
}

void bubas_string_arc_destructor(void* payload) {
  bucle_rt_free(((struct BubasString*)payload)->data);
}

/* Not called by generated code - lowering reaches strings only through the
 * entries below - but deliberately not `static`: the fragment mechanism
 * internalizes every provided symbol the module did not declare, so leaving it
 * external here lets it be internalized there, which is what the emitted -O 0
 * IR the runtime ABI audit reads has always contained. */
BubasString* bubas_string_alloc(int64_t capacity) {
  bubas_strings_init();
  struct BubasString* s = bucle_arc_alloc_checked(kBubasStringTypeId, "string");
  s->len  = 0;
  s->data = bucle_rt_alloc_checked(capacity + 1, "string");
  s->data[0] = 0;
  return s;
}

/* ── construction ───────────────────────────────────────────────────────── */

BubasString* bubas_string_from_cstr(const char* data, int64_t len) {
  struct BubasString* s = bubas_string_alloc(len);
  bucle_rt_copy(s->data, data, (size_t)len);
  s->data[len] = 0;
  s->len = len;
  return s;
}

BubasString* bubas_string_concat(BubasString* a, BubasString* b) {
  const int64_t alen   = a->len;
  const int64_t blen   = b->len;
  const int64_t newlen = alen + blen;
  struct BubasString* r = bubas_string_alloc(newlen);
  bucle_rt_copy(r->data,        a->data, (size_t)alen);
  bucle_rt_copy(r->data + alen, b->data, (size_t)blen);
  r->data[newlen] = 0;
  r->len = newlen;
  return r;
}

/* BUCLE/CMDLN-ARGS-1 (DG-CMDLN-C). The one adapter of the shared-string
 * protocol BUBAS implements: construct a string from a byte run. It is what
 * lets a BUCLE fragment that produces text - bucle_args_get today - hand a BUBAS
 * program a BubasString without knowing its layout. The other four adapters
 * read or mutate a payload in place, which no BUCLE fragment a BUBAS program
 * reaches does, so they are not defined until one needs them. */
void* bucle_string_arc_from_bytes(const char* bytes, int64_t length) {
  return bubas_string_from_cstr(bytes, length);
}

/* BUCHAR/1-43. The second adapter BUBAS implements, and the one that made the
 * comment above stop being true: SHELL hands a BUBAS string's bytes to
 * bucle_proc_run, so a BUCLE fragment now READS a BubasString as well as
 * writing one. The payload maintains a trailing NUL, as every producer above
 * does, so the data pointer is directly usable as a C string and nothing is
 * copied. The remaining three adapters - length, length_address and capacity -
 * are still undefined, because nothing a BUBAS program reaches asks. */
void* bucle_string_arc_data(void* s) {
  return s ? ((struct BubasString*)s)->data : 0;
}

/* ── queries ────────────────────────────────────────────────────────────── */

/* Lexicographic ordering, returned as f64 because that is how lowering declares
 * it: BUBAS has one numeric type, so the comparison against 0.0 that follows
 * every call is a floating-point one. */
double bubas_string_cmp(BubasString* a, BubasString* b) {
  return (double)bucle_rt_compare(a->data, b->data);
}

/* ── BASIC string builtins ──────────────────────────────────────────────── */

/* CHR$: the one-character string of a character code. The double is truncated
 * toward zero and then narrowed, so a code outside 0..255 wraps rather than
 * being rejected - which is what the emitted body does. */
BubasString* bubas_chr(double code) {
  struct BubasString* s = bubas_string_alloc(1);
  s->data[0] = (char)(int64_t)code;
  s->data[1] = 0;
  s->len = 1;
  return s;
}

/* CODE: the character code of the first character, unsigned. An empty string
 * reads its NUL and yields 0. */
double bubas_code(BubasString* s) {
  return (double)(uint8_t)s->data[0];
}

/* STR$: the %g rendering, which is the same display style print uses. The
 * buffer is the emitted body's 32 bytes; the count snprintf reports is trusted
 * as the length, as it is there. */
BubasString* bubas_str_fn(double value) {
  char buffer[32];
  const int written = bucle_rt_format_f64_g(buffer, sizeof buffer, value);
  return bubas_string_from_cstr(buffer, (int64_t)written);
}

/* VAL: the leading number, or zero when there is none. */
double bubas_val(BubasString* s) {
  return bucle_rt_parse_f64(s->data);
}

/* ── input ──────────────────────────────────────────────────────────────── */

/* The one piece of module state in the BUBAS runtime, and per-program since
 * RUNTIME-1 gave a program one runtime module. It is read-and-copied within a
 * single call, so nothing outlives the return. */
static char kReadStringBuffer[256];

/* INPUT of a string variable: one whitespace-delimited word, truncated at 255
 * characters. That truncation is the emitted body's and is preserved here. */
BubasString* bubas_read_string(void) {
  BUCLE_RT_READ_WORD(kReadStringBuffer, 255);
  return bubas_string_from_cstr(kReadStringBuffer,
                                (int64_t)bucle_rt_length(kReadStringBuffer));
}

/* ── output ─────────────────────────────────────────────────────────────── */

/* Lives here rather than in bubas_rt.c because it reads the payload, and the
 * layout belongs to one translation unit. */
void bubas_print_string(BubasString* s) {
  bucle_rt_print_cstr(s->data);
}
