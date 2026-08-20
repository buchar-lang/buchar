/* =============================================
 * File: languages\pascalli\runtime\pascalli_string_rt.c
 * =============================================
 * This file is part of the Buchar and Bucle Project (c) 1995-2026 North Bohemian Computing Factory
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
#include "pascalli_rt_abi.h"

/* pascalli_rt_abi.h declares the handle opaque, as a runtime payload should be
 * to anything but its owner. This file is that owner.
 *
 * { i64 len, i64 cap, i8* data } - the same physical layout as BucharString,
 * defined independently per LA1/LA4. RUNTIME-4 extracts the shared BucleString
 * protocol; a PASCALLI string and a BUCHAR string remain distinct ARC types
 * regardless, because ARC type identity is per language.
 *
 * `data` always holds `len` bytes followed by a NUL, so a payload can be handed
 * to a CRT string function; `cap` counts usable bytes excluding that NUL. */
struct PascalString {
  int64_t len;
  int64_t cap;
  char*   data;
};

/* ── ARC type registration ──────────────────────────────────────────────── */

static const BucleArcTypeDesc kPascalStringDesc = {
  "string",
  sizeof(struct PascalString),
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
  bucle_rt_free(((struct PascalString*)payload)->data);
}

/* Not called by generated code - lowering reaches strings only through the
 * entries below - but deliberately not `static`: the fragment mechanism
 * internalizes every provided symbol the module did not declare, so leaving it
 * external here lets it be internalized there, which is what the emitted -O 0
 * IR the runtime ABI audit reads has always contained. */
PascalString* pascal_string_alloc(int64_t cap) {
  pascal_strings_init();
  struct PascalString* s = bucle_arc_alloc(kPascalStringTypeId);
  s->len  = 0;
  s->cap  = cap;
  s->data = bucle_rt_alloc((size_t)cap + 1);
  s->data[0] = 0;
  return s;
}

/* ── construction and lifetime ──────────────────────────────────────────── */

PascalString* pascal_string_from_literal(const char* text, int64_t len) {
  struct PascalString* s = pascal_string_alloc(len);
  bucle_rt_copy(s->data, text, (size_t)len);
  s->data[len] = 0;
  s->len = len;
  return s;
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
  return s->len;
}

/* Content equality; Pascal `=` on strings. */
int64_t pascal_string_eq(PascalString* a, PascalString* b) {
  if (a->len != b->len) return 0;
  return bucle_rt_equal(a->data, b->data, (size_t)a->len) ? 1 : 0;
}

/* Pascal Pos: the 1-based index of `sub` within `s`, or 0 when absent. */
int64_t pascal_string_pos(PascalString* sub, PascalString* s) {
  const char* hit = bucle_rt_find(s->data, sub->data);
  if (hit == 0) return 0;
  return (int64_t)(hit - s->data) + 1;
}

/* ── views ──────────────────────────────────────────────────────────────────
 *
 * The adapters the shared fixed-string runtime calls to read an ARC string
 * without knowing its layout. They are the reason that runtime can be
 * name-parameterized across PASCALLI and BUCHAR. */

void* pascal_string_view_data(PascalString* s) {
  return s->data;
}

int64_t pascal_string_view_length(PascalString* s) {
  return s->len;
}

void* pascal_string_ref_length_address(PascalString* s) {
  return &s->len;
}

int64_t pascal_string_ref_capacity(PascalString* s) {
  return s->cap;
}

/* ── derivation ─────────────────────────────────────────────────────────── */

PascalString* pascal_string_concat(PascalString* a, PascalString* b) {
  const int64_t alen   = a->len;
  const int64_t blen   = b->len;
  const int64_t newlen = alen + blen;
  struct PascalString* r = pascal_string_alloc(newlen);
  bucle_rt_copy(r->data,        a->data, (size_t)alen);
  bucle_rt_copy(r->data + alen, b->data, (size_t)blen);
  r->data[newlen] = 0;
  r->len = newlen;
  return r;
}

/* Pascal Copy(s, from, count): `from` is 1-based and `count` is clamped to what
 * remains. A `from` below 1 produces a negative start, as it does today. */
PascalString* pascal_string_copy(PascalString* s, int64_t from, int64_t count) {
  const int64_t start  = from - 1;
  const int64_t avail  = s->len - start;
  const int64_t actual = (count <= avail) ? count : avail;
  const int64_t safe   = (actual < 0) ? 0 : actual;
  struct PascalString* r = pascal_string_alloc(safe);
  bucle_rt_copy(r->data, s->data + start, (size_t)safe);
  r->data[safe] = 0;
  r->len = safe;
  return r;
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
  const int64_t sublen = sub->len;
  if (sublen == 0) return;

  const int64_t slen   = s->len;
  const int64_t newlen = slen + sublen;

  const int64_t at0 = pos - 1;
  const int64_t at1 = (at0 < 0) ? 0 : at0;
  const int64_t at  = (at1 > slen) ? slen : at1;

  if (newlen >= s->cap) {
    const int64_t newcap = newlen + 16;
    s->data = bucle_rt_realloc(s->data, (size_t)newcap);
    s->cap  = newcap;
  }

  bucle_rt_move(s->data + at + sublen, s->data + at, (size_t)(slen - at));
  bucle_rt_copy(s->data + at, sub->data, (size_t)sublen);
  s->data[newlen] = 0;
  s->len = newlen;
}

/* Pascal Delete(s, pos, count): removes `count` characters from `pos`, 1-based,
 * clamped to what remains. Out-of-range positions are the caller's problem here
 * as they are in the emitted IR. */
void pascal_string_delete(PascalString* s, int64_t pos, int64_t count) {
  const int64_t slen = s->len;
  const int64_t at0  = pos - 1;
  if (at0 >= slen || count <= 0) return;

  const int64_t avail  = slen - at0;
  const int64_t actual = (count <= avail) ? count : avail;
  const int64_t newlen = slen - actual;

  bucle_rt_move(s->data + at0, s->data + at0 + actual,
                (size_t)(avail - actual));
  s->data[newlen] = 0;
  s->len = newlen;
}

/* ── output ─────────────────────────────────────────────────────────────────
 *
 * write_cstr carries no owner prefix, which RUNTIME-0 recorded as a defect the
 * versioned rename fixes rather than this slice. It is described in
 * pascalli_abi.json because PASCALLI is what emits and defines it, and because
 * it takes a PascalString payload rather than the C string its name suggests -
 * the same description drift RUNTIME-2 found in the BUBAS print runtime. */
void write_cstr(PascalString* s) {
  bucle_rt_print_cstr(s->data);
}
