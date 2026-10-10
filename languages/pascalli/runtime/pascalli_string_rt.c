/* =============================================
 * File: languages\pascalli\runtime\pascalli_string_rt.c
 * =============================================
 * This file is part of the Buchar and Bucle Project.
 * SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
 * SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
 * PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation
 *
 * BUCLE/RUNTIME-3A - the PASCALLI string runtime, as a runtime fragment.
 *
 * One fragment, one ABI cluster (DG-RT-B). This is the whole PascalString
 * closure and nothing else: alloc reaches strings_init, strings_init publishes
 * the descriptor that names arc_destructor, and from_literal, concat and copy
 * all reach alloc. The IRBuilder materializer had to spell that ordering out in
 * prose and call its definers in dependency order, because a definer fills a
 * function only if some earlier definer already declared it. A translation unit
 * has no such rule - which is the point of the campaign.
 *
 * PASCALLI holds no runtime state beyond the ARC type-id cache below; every
 * string function takes its storage as a parameter.
 *
 * Faithfulness note. The behaviour here is the *emitted* runtime's, including
 * where it is looser than a fresh implementation would be: Copy computes a
 * negative source offset when its 1-based `from` is below 1, and Delete does
 * the same for `pos`, exactly as the IR does today. The one place this file
 * departs from the emitted IR is documented at pascal_string_insert.
 */

#include "bucle_rt_platform.h"
#include "bucle_rt_arc.h"
#include "bucle_rt_string.h"
#include "bucle_rt_alloc.h"
#include "pascalli_rt_abi.h"

/* pascalli_rt_abi.h declares the handle opaque, as a runtime payload should be
 * to anything but its owner. This file is that owner, and what it owns is the
 * type rather than the layout: RUNTIME-4 moved { i64 len, i64 cap, i8* data }
 * to bucle_rt_string.h, where BUCHAR reads the same three fields, so the two
 * spellings this file and buchar_runtime.cpp used to keep in step by hand are
 * now one. Both invariants a producer here maintains - the trailing NUL, and
 * `cap` excluding it - are stated there.
 *
 * The ARC type stays PASCALLI's. The descriptor, the destructor and every
 * public name below are unchanged, so a PASCALLI string and a BUCHAR string
 * remain distinct ARC types with identical payloads. */

/* The generated header forward-declares PascalString as incomplete, which is
 * what a handle should be to everything except its owner. This is the owner, so
 * this is where the handle becomes the payload - and the only place the
 * conversion is spelled. It compiles to nothing. */
static inline BucleString* payload_of(void* s) {
  return (BucleString*)s;
}

static char kPascalEmptyStringData[1] = {0};

static inline char* string_data(PascalString* s) {
  return s ? payload_of(s)->data : kPascalEmptyStringData;
}

static inline int64_t string_length(PascalString* s) {
  return s ? payload_of(s)->len : 0;
}

/* ── ARC type registration ──────────────────────────────────────────────── */

static const BucleArcTypeDesc kPascalStringDesc = {
  "string",
  sizeof(BucleString),
  pascal_string_arc_destructor,
  0, 0, 0
};

/* The type-id cache. Internal, and correct as internal: RUNTIME-1 gave the
 * program one runtime module, so there is exactly one definition of this cache
 * per program and exactly one registry slot for the type. */
static uint32_t kPascalStringTypeId = BUCLE_RT_ARC_UNREGISTERED;

void pascal_strings_init(void) {
  if (kPascalStringTypeId != BUCLE_RT_ARC_UNREGISTERED) return;
  kPascalStringTypeId = bucle_arc_register_type((void*)&kPascalStringDesc);
}

void pascal_string_arc_destructor(void* payload) {
  bucle_rt_free(((BucleString*)payload)->data);
}

/* Not called by generated code - lowering reaches strings only through the
 * entries below - but deliberately not `static`: the fragment mechanism
 * internalizes every provided symbol the module did not declare, so leaving it
 * external here lets it be internalized there, which is what the emitted -O 0
 * IR the runtime ABI audit reads has always contained. */
PascalString* pascal_string_alloc(int64_t cap) {
  pascal_strings_init();
  BucleString* s = bucle_arc_alloc_checked(kPascalStringTypeId, "string");
  s->len  = 0;
  s->cap  = cap;
  s->data = bucle_rt_alloc_checked(cap + 1, "string");
  s->data[0] = 0;
  return (PascalString*)s;
}

/* ── construction and lifetime ──────────────────────────────────────────── */

PascalString* pascal_string_from_literal(const char* text, int64_t len) {
  BucleString* s = payload_of(pascal_string_alloc(len));
  bucle_rt_copy(s->data, text, (size_t)len);
  s->data[len] = 0;
  s->len = len;
  return (PascalString*)s;
}

PascalString* pascal_string_ensure(PascalString* s) {
  return s ? s : pascal_string_alloc(0);
}

void pascal_string_free(PascalString* s) {
  bucle_arc_release(s);
}

/* Pascal assignment shares the payload rather than duplicating it; the ARC
 * refcount is what makes that safe. */
PascalString* pascal_string_copy_heap(PascalString* s) {
  return bucle_arc_retain(s);
}

/* ── queries ────────────────────────────────────────────────────────────── */

int64_t pascal_string_length(PascalString* s) {
  return string_length(s);
}

/* Content equality; Pascal `=` on strings. */
int64_t pascal_string_eq(PascalString* a, PascalString* b) {
  const int64_t aLength = string_length(a);
  const int64_t bLength = string_length(b);
  if (aLength != bLength) return 0;
  return bucle_rt_equal(string_data(a), string_data(b),
                        (size_t)aLength) ? 1 : 0;
}

/* Pascal Pos: the 1-based index of `sub` within `s`, or 0 when absent. */
int64_t pascal_string_pos(PascalString* sub, PascalString* s) {
  const char* haystack = string_data(s);
  const char* hit = bucle_rt_find(haystack, string_data(sub));
  if (hit == 0) return 0;
  return (int64_t)(hit - haystack) + 1;
}

/* ── the BUCLE ARC adapter protocol ─────────────────────────────────────────
 *
 * BUCLE's string algorithms produce and consume a PASCALLI string through
 * exactly these five. BUCLE declares them in the generated bucle_rt_abi.h and
 * PASCALLI defines them here, which is the whole of what adopting the shared
 * string runtime costs - it replaced a nineteen-name table in
 * pascalli_lower.json that core had to thread through three layers.
 *
 * They carried PASCALLI names until BUCLE/RUNTIME-4 (pascal_string_view_data
 * and siblings). Nothing but the shared runtime ever called them, so the rename
 * moved no language-visible surface. */

void* bucle_string_arc_data(void* s) {
  return string_data((PascalString*)s);
}

int64_t bucle_string_arc_length(void* s) {
  return string_length((PascalString*)s);
}

void* bucle_string_arc_length_address(void* s) {
  return s ? (void*)&payload_of(s)->len : 0;
}

int64_t bucle_string_arc_capacity(void* s) {
  return s ? payload_of(s)->cap : 0;
}

/* The constructor half of the protocol. pascal_string_from_literal is the same
 * operation under PASCALLI's own name, kept because lowering emits it directly
 * for a string literal; this is the door BUCLE knocks on. */
void* bucle_string_arc_from_bytes(const char* bytes, int64_t length) {
  return pascal_string_from_literal(bytes, length);
}

/* The growth half. PASCALLI's lowering does not reach the shared append that
 * calls it, but the shared fragment is linked whole, so the door must exist.
 * It is only ever knocked on with a payload nothing else holds. */
void bucle_string_arc_reserve(void* s, int64_t capacity) {
  BucleString* p = payload_of(s);
  if ((uint64_t)capacity <= (uint64_t)p->cap) return;
  p->data = bucle_rt_realloc_checked(p->data, capacity + 1, 1, "string");
  p->cap  = capacity;
}

/* ── derivation ─────────────────────────────────────────────────────────── */

PascalString* pascal_string_concat(PascalString* a, PascalString* b) {
  const int64_t alen   = string_length(a);
  const int64_t blen   = string_length(b);
  const int64_t newlen = alen + blen;
  BucleString* r = payload_of(pascal_string_alloc(newlen));
  bucle_rt_copy(r->data,        string_data(a), (size_t)alen);
  bucle_rt_copy(r->data + alen, string_data(b), (size_t)blen);
  r->data[newlen] = 0;
  r->len = newlen;
  return (PascalString*)r;
}

/* Pascal Copy(s, from, count): `from` is 1-based and `count` is clamped to what
 * remains. A `from` below 1 produces a negative start, as it does today. */
PascalString* pascal_string_copy(PascalString* s, int64_t from, int64_t count) {
  const int64_t start  = from <= 1 ? 0 : from - 1;
  const int64_t avail  = string_length(s) - start;
  const int64_t actual = (count <= avail) ? count : avail;
  const int64_t safe   = (actual < 0) ? 0 : actual;
  BucleString* r = payload_of(pascal_string_alloc(safe));
  bucle_rt_copy(r->data, string_data(s) + start, (size_t)safe);
  r->data[safe] = 0;
  r->len = safe;
  return (PascalString*)r;
}

/* ── in-place mutation ──────────────────────────────────────────────────── */

/* Pascal Insert(sub, s, pos): inserts into `s`, growing its buffer when needed.
 * `pos` is 1-based and clamped to [0, len].
 *
 * DEVIATION FROM THE EMITTED IR, and the reason for it. The IRBuilder body
 * calls realloc unconditionally and then *selects* between the returned pointer
 * and the original one, keeping the original when the buffer was already large
 * enough. That is a use-after-free whenever realloc moves the block, which it
 * may do for any size change: the returned new pointer leaks and the retained
 * old pointer is dangling, and the memmove below then writes through it. The
 * guard is the shape the code already computes - `needReal` is the condition -
 * so this is the body's own intent, restored. No test observes the difference,
 * which is precisely why converting the domain is where it surfaces. */
void pascal_string_insert(PascalString* sub, PascalString* s, int64_t pos) {
  if (!s) return;
  BucleString* dst      = payload_of(s);

  const int64_t sublen = string_length(sub);
  if (sublen == 0) return;

  const int64_t slen   = dst->len;
  const int64_t newlen = slen + sublen;

  const int64_t at0 = pos - 1;
  const int64_t at1 = (at0 < 0) ? 0 : at0;
  const int64_t at  = (at1 > slen) ? slen : at1;

  if (newlen >= dst->cap) {
    const int64_t newcap = newlen + 16;
    dst->data = bucle_rt_realloc_checked(dst->data, newcap, 1, "string.insert");
    dst->cap  = newcap;
  }

  bucle_rt_move(dst->data + at + sublen, dst->data + at, (size_t)(slen - at));
  bucle_rt_copy(dst->data + at, string_data(sub), (size_t)sublen);
  dst->data[newlen] = 0;
  dst->len = newlen;
}

/* Pascal Delete(s, pos, count): removes `count` characters from `pos`, 1-based,
 * clamped to what remains. Out-of-range positions are the caller's problem here
 * as they are in the emitted IR. */
void pascal_string_delete(PascalString* s, int64_t pos, int64_t count) {
  if (!s) return;
  BucleString* dst   = payload_of(s);
  const int64_t slen = dst->len;
  const int64_t at0  = pos - 1;
  if (at0 >= slen || count <= 0) return;

  const int64_t avail  = slen - at0;
  const int64_t actual = (count <= avail) ? count : avail;
  const int64_t newlen = slen - actual;

  bucle_rt_move(dst->data + at0, dst->data + at0 + actual,
                (size_t)(avail - actual));
  dst->data[newlen] = 0;
  dst->len = newlen;
}

/* ── output ─────────────────────────────────────────────────────────────────
 *
 * write_cstr carries no owner prefix, which RUNTIME-0 recorded as a defect the
 * versioned rename fixes rather than this slice. It is described in
 * pascalli_abi.json because PASCALLI is what emits and defines it, and because
 * it takes a PascalString payload rather than the C string its name suggests -
 * the same description drift RUNTIME-2 found in the BUBAS print runtime. */
void write_cstr(PascalString* s) {
  bucle_rt_print_cstr(string_data(s));
}
