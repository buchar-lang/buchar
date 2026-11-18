/* =============================================
 * File: src\compiler\backend\runtime\fragments\bucle_string_rt.c
 * =============================================
 * This file is part of the Buchar and Bucle Project.
 * SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
 * SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
 * BUCLE's Unified Chassis for Language Engineering
 *
 * Derivation: original. Written for this runtime; no other implementation was
 * a source.
 *
 * BUCLE/RUNTIME-4 - the shared string algorithms, as a runtime fragment.
 *
 * These functions were always BUCLE's. They lived in
 * `fixed_string_runtime.cpp` as 445 lines of IRBuilder parameterized by
 * nineteen names, so that PASCALLI could call them `pascal_*` and BUCHAR could
 * call them `buchar_*` - identical algorithms emitted twice under two
 * vocabularies, with a name table in each language's `lower.json` that core had
 * to thread through `lower_ops`, the dynamic interpreter and the generated
 * emitter. The table was the cost of the arrangement and it grew per language.
 *
 * Under LA2 those ops were Tier B - "shared logic whose runtime names are
 * parameters" - only because the names were parameters. Tier A is "fully
 * generic logic *and* runtime vocabulary", which is what they are now that
 * BUCLE owns the names. Nothing about the logic changed; the classification
 * caught up with it.
 *
 * WHAT A LANGUAGE STILL OWNS. Everything with semantics in it. Pascal's `Copy`
 * is 1-based and clamps; BASIC's `MID$` is its own thing; a language's ARC
 * string type, its descriptor and its destructor are its own (see
 * bucle_rt_string.h). This file holds byte manipulation over two layouts and no
 * language policy whatever - which is the test LA1 actually applies, and the
 * reason these can be shared while `pascal_string_copy` cannot.
 *
 * WHAT A LANGUAGE MUST SUPPLY. Six adapter functions, declared in
 * bucle_rt_string.h and defined by the language into the same program runtime
 * module. Five of the algorithms below produce or consume an ARC string and
 * reach it only through those. This is the same shape as `bucle_arc_alloc`,
 * which this file also calls and no fragment provides.
 *
 * Faithfulness. Every body reproduces what the IRBuilder definers emitted,
 * including where that is looser than a fresh implementation would be:
 * `view_copy` clamps a `from` below 1 up to the start rather than rejecting it,
 * `view_pos` searches with `strstr` and therefore stops at an embedded NUL
 * rather than honouring the length it was handed, and `fixed_insert` copies its
 * source before moving the destination so an overlapping insert behaves. Each
 * is a behaviour some golden already records; none is a conversion's to change.
 */

#include "bucle_rt_platform.h"
#include "bucle_rt_string.h"
#include "bucle_rt_alloc.h"
#include "bucle_rt_abi.h"

/* The capacity check every fixed-string writer performs first. Out of line so
 * the trap is one body rather than one per caller, and `noreturn` so the
 * optimizer knows the writer's success path is the only path that continues. */
static void check_capacity(int64_t length, int64_t capacity) {
  if (length <= capacity) return;
  bucle_fixed_string_capacity_error(length, capacity);
}

/* ── fixed-string accessors ─────────────────────────────────────────────────
 *
 * The three that turn a fixed-string storage pointer into the pieces every
 * other algorithm works with. They exist as ABI symbols because generated code
 * calls them directly, not only because this file does. */

void* bucle_fixed_string_data(void* s) {
  return ((BucleFixedString*)s)->data;
}

int64_t bucle_fixed_string_length(void* s) {
  return (int64_t)(uint32_t)((BucleFixedString*)s)->len;
}

void* bucle_fixed_string_length_address(void* s) {
  return &((BucleFixedString*)s)->len;
}

/* ── fixed-string writers ───────────────────────────────────────────────────
 *
 * Each takes its destination's capacity as a parameter, because a fixed string
 * does not store one - it is a property of the declared type and the compiler
 * knows it. Each copies `length + 1` bytes so the trailing NUL travels with the
 * content, which is what lets `view_pos` hand a buffer to `strstr`. */

void bucle_fixed_string_init_literal(void* dst, int64_t capacity,
                                     const char* text, int64_t length) {
  check_capacity(length, capacity);
  BucleFixedString* d = (BucleFixedString*)dst;
  bucle_rt_copy(d->data, text, (size_t)length + 1);
  d->len = (int32_t)length;
}

void bucle_fixed_string_copy(void* dst, int64_t capacity, void* src) {
  BucleFixedString* d = (BucleFixedString*)dst;
  BucleFixedString* s = (BucleFixedString*)src;
  const int32_t length32 = s->len;
  check_capacity((int64_t)(uint32_t)length32, capacity);
  bucle_rt_copy(d->data, s->data, (size_t)(uint32_t)length32 + 1);
  d->len = length32;
}

/* ── the ARC boundary ───────────────────────────────────────────────────────
 *
 * The four algorithms that cross between a fixed string and a language's ARC
 * string. They are the only reason the adapter protocol exists. */

void bucle_fixed_string_from_arc(void* dst, int64_t capacity, void* src) {
  const int64_t length = bucle_string_arc_length(src);
  check_capacity(length, capacity);
  BucleFixedString* d = (BucleFixedString*)dst;
  bucle_rt_copy(d->data, bucle_string_arc_data(src), (size_t)length + 1);
  d->len = (int32_t)length;
}

void* bucle_fixed_string_to_arc(void* s) {
  BucleFixedString* f = (BucleFixedString*)s;
  return bucle_string_arc_from_bytes(f->data, (int64_t)(uint32_t)f->len);
}

/* Concatenate two byte views into a fresh ARC string. The scratch buffer exists
 * because the adapter takes one contiguous run of bytes; it is freed before
 * returning, so the only surviving allocation is the ARC string itself. */
void* bucle_string_view_concat(const char* aData, int64_t aLength,
                               const char* bData, int64_t bLength) {
  const int64_t length = aLength + bLength;
  char* buffer = (char*)bucle_rt_alloc_checked(length + 1, "string.concat");
  bucle_rt_copy(buffer, aData, (size_t)aLength);
  bucle_rt_copy(buffer + aLength, bData, (size_t)bLength);
  buffer[length] = 0;
  void* result = bucle_string_arc_from_bytes(buffer, length);
  bucle_rt_free(buffer);
  return result;
}

/* BUCHAR/6-9: append a byte view to an ARC string, handing back the handle the
 * caller stores where `s` was. The caller's reference to `s` is consumed and
 * the returned one replaces it, so the store needs no retain or release.
 *
 * A string nobody else holds is grown in place, and its capacity at least
 * doubles whenever it grows, which is what makes a loop of appends linear
 * rather than quadratic. A string with a second owner is never written: its
 * payload is shared because an assignment retains rather than copies, so it is
 * concatenated into a fresh string - exactly what `s = s + t` always did - and
 * the caller's reference is dropped. A null handle reads as the empty string.
 *
 * The source may lie inside `s`'s own buffer - `s += s` - so it is located as
 * an offset before the buffer can move and found again afterwards, and it is
 * moved rather than copied. Growth goes through the language's reserve adapter
 * because only the language knows how its payload owns its bytes. */
void* bucle_string_arc_append(void* s, const char* data, int64_t length) {
  if (!s || bucle_arc_refcount(s) != 1) {
    const char* oldData = s ? (const char*)bucle_string_arc_data(s) : "";
    const int64_t oldLength = s ? bucle_string_arc_length(s) : 0;
    void* result = bucle_string_view_concat(oldData, oldLength, data, length);
    if (s) bucle_arc_release(s);
    return result;
  }

  const int64_t oldLength = bucle_string_arc_length(s);
  const int64_t newLength = oldLength + length;
  const int64_t capacity = bucle_string_arc_capacity(s);
  if (newLength > capacity) {
    const char* oldData = (const char*)bucle_string_arc_data(s);
    const uintptr_t distance = (uintptr_t)data - (uintptr_t)oldData;
    const int inside = distance <= (uintptr_t)capacity;
    const int64_t offset = inside ? (int64_t)distance : 0;
    int64_t grown = capacity > INT64_MAX / 2 ? newLength : capacity * 2;
    if (grown < newLength) grown = newLength;
    bucle_string_arc_reserve(s, grown);
    if (inside) data = (const char*)bucle_string_arc_data(s) + offset;
  }

  char* bytes = (char*)bucle_string_arc_data(s);
  bucle_rt_move(bytes + oldLength, data, (size_t)length);
  bytes[newLength] = 0;
  *(int64_t*)bucle_string_arc_length_address(s) = newLength;
  return s;
}

/* BUCHAR/1-57 (DG-1-57-A): make an ARC string safe to write in place, handing
 * back the handle the caller stores where `s` was. The contract is the append's:
 * the caller's reference is consumed and the returned one replaces it.
 *
 * `insert` and `delete` write the payload through its (data, length) pair, and
 * that payload is shared by every binding an assignment, an append or a
 * `return` retained it into. A string nobody else holds is returned as it is; a
 * shared one is copied, exactly in length, and the caller's reference to it is
 * dropped, so the other owners keep the value they had. A null handle is
 * returned unchanged, because there is nothing to share. */
void* bucle_string_arc_unique(void* s) {
  if (!s || bucle_arc_refcount(s) == 1) return s;
  void* copy = bucle_string_arc_from_bytes(
      (const char*)bucle_string_arc_data(s), bucle_string_arc_length(s));
  bucle_arc_release(s);
  return copy;
}

/* A 1-based substring of a byte view, clamped at both ends. A `from` below 1
 * clamps to the start and a `count` past the end clamps to what remains, which
 * is the emitted behaviour and what the Pascal and BUCHAR surfaces both expect
 * of the shared half; the 1-based convention itself is the caller's. */
void* bucle_string_view_copy(const char* data, int64_t length,
                             int64_t from, int64_t count) {
  const int64_t rawStart = (from <= 1) ? 0 : from - 1;
  const int64_t start    = ((uint64_t)rawStart > (uint64_t)length)
                             ? length : rawStart;
  const int64_t avail    = length - start;
  const int64_t wanted   = (count > 0) ? count : 0;
  const int64_t take     = ((uint64_t)wanted > (uint64_t)avail)
                             ? avail : wanted;
  return bucle_string_arc_from_bytes(data + start, take);
}

/* ── byte-view queries ──────────────────────────────────────────────────────
 *
 * Neither touches ARC, so neither needs the adapter. */

int64_t bucle_string_view_equal(const char* aData, int64_t aLength,
                                const char* bData, int64_t bLength) {
  if (aLength != bLength) return 0;
  return bucle_rt_equal(aData, bData, (size_t)aLength) ? 1 : 0;
}

/* The 1-based index of `sub` within `s`, or 0 when absent.
 *
 * Faithful to the emitted body, including its limit: the search is `strstr`, so
 * it honours the trailing NUL rather than the lengths it was handed and would
 * stop early on an embedded NUL. Both lengths are accepted and unused, which
 * keeps the signature the same shape as its three view siblings and leaves room
 * for a length-honouring search without an ABI change. */
int64_t bucle_string_view_pos(const char* subData, int64_t subLength,
                              const char* sData, int64_t sLength) {
  (void)subLength;
  (void)sLength;
  const char* hit = bucle_rt_find(sData, subData);
  if (hit == 0) return 0;
  return (int64_t)(hit - sData) + 1;
}

/* One byte of a view, `s[i]`, read or written through a bounds check (BUCHAR/1-37,
 * shared by PASCALLI/STR-PLUS). `base` is the position the language calls the
 * first byte - 0 in BUCHAR, 1 in Pascal - which is the only language decision
 * here, and the trap reports the index as the program wrote it. A read is
 * zero-extended, so a byte above 127 reads as 128..255 rather than as a negative
 * number on a target whose `char` is signed. A write changes the bytes it is
 * handed; making an ARC payload unique first is the caller's. */

static void string_index_error(int64_t index, int64_t length) {
  bucle_rt_print_cstr("runtime error: string index ");
  bucle_rt_print_i64(index);
  bucle_rt_print_cstr(" out of range for a string of length ");
  bucle_rt_print_i64(length);
  bucle_rt_print_cstr("\n");
  bucle_rt_exit(1);
}

int64_t bucle_string_view_index(const char* data, int64_t length,
                                int64_t index, int64_t base) {
  const int64_t offset = index - base;
  if (offset < 0 || offset >= length) string_index_error(index, length);
  return (int64_t)(uint8_t)data[offset];
}

void bucle_string_view_set_index(void* data, int64_t length,
                                 int64_t index, int64_t base, int64_t value) {
  const int64_t offset = index - base;
  if (offset < 0 || offset >= length) string_index_error(index, length);
  ((char*)data)[offset] = (char)value;
}

/* ── fixed-string in-place mutation ─────────────────────────────────────────
 *
 * These two take the storage decomposed - data pointer, length address,
 * capacity - rather than the struct, because generated code already holds those
 * pieces at the call site and reassembling them would cost a GEP per call. */

/* Insert `source` at 1-based `position`, clamped to [1, len + 1].
 *
 * The source is copied to scratch before the destination is moved. That is not
 * caution: `insert(s, s)` and any overlapping insert would otherwise read bytes
 * the memmove has already overwritten. The emitted body did this and so does
 * this one. */
void bucle_fixed_string_insert(void* data, void* lengthAddress,
                               int64_t capacity, const char* source,
                               int64_t sourceLength, int64_t position) {
  int32_t* length = (int32_t*)lengthAddress;
  const int64_t oldLength = (int64_t)(uint32_t)*length;
  const int64_t newLength = oldLength + sourceLength;
  check_capacity(newLength, capacity);

  const int64_t lowered = (position < 1) ? 1 : position;
  const int64_t end     = oldLength + 1;
  const int64_t clamped = ((uint64_t)lowered > (uint64_t)end) ? end : lowered;
  const int64_t offset  = clamped - 1;

  char* scratch = (char*)bucle_rt_alloc_checked(sourceLength, "fixed string.insert");
  bucle_rt_copy(scratch, source, (size_t)sourceLength);

  char* destination = (char*)data + offset;
  bucle_rt_move(destination + sourceLength, destination,
                (size_t)(oldLength - offset) + 1);
  bucle_rt_copy(destination, scratch, (size_t)sourceLength);
  bucle_rt_free(scratch);

  *length = (int32_t)newLength;
}

/* Remove `count` bytes at 1-based `position`. An out-of-range position or a
 * non-positive count is a no-op, as it is in the emitted body. `capacity` is
 * accepted and unused - deletion cannot overflow - and kept so the pair of
 * mutators takes the same leading triple. */
void bucle_fixed_string_delete(void* data, void* lengthAddress,
                               int64_t capacity, int64_t position,
                               int64_t count) {
  (void)capacity;
  int32_t* length = (int32_t*)lengthAddress;
  const int64_t oldLength = (int64_t)(uint32_t)*length;
  if (position < 1 || (uint64_t)position > (uint64_t)oldLength) return;
  if (count <= 0) return;

  const int64_t offset  = position - 1;
  const int64_t avail   = oldLength - offset;
  const int64_t removed = ((uint64_t)count > (uint64_t)avail) ? avail : count;

  char* destination = (char*)data + offset;
  bucle_rt_move(destination, destination + removed,
                (size_t)(oldLength - (offset + removed)) + 1);
  *length = (int32_t)(oldLength - removed);
}

/* ── output and the capacity trap ───────────────────────────────────────────
 *
 * `print` writes the content without a newline; the caller adds one. It
 * replaces `write_fixed_cstr`, one of the ten bare unprefixed names RUNTIME-0
 * recorded as occupying every generated program's global C namespace, so this
 * conversion retires one of them. */

void bucle_fixed_string_print(void* s) {
  bucle_rt_print_cstr(((BucleFixedString*)s)->data);
}

/* ── unsigned 64-bit text ───────────────────────────────────────────────────
 *
 * BUCHAR/1-52 (DG-1-52-C). A language whose 64-bit unsigned kind holds values
 * past INT64_MAX cannot print or stringify one through its signed writer, and
 * the decimal spelling of an unsigned integer holds no language decision, so
 * BUCLE owns both. Core lowering emits them only for a language that sets
 * `unsignedIntegers`. The string is the language's ARC string, built through
 * the adapter as the view algorithms above build theirs. */

void bucle_print_u64(uint64_t value) {
  bucle_rt_print_u64(value);
}

void* bucle_string_from_u64(uint64_t value) {
  char buffer[32];
  const int written = bucle_rt_format_u64(buffer, sizeof buffer, value);
  return bucle_string_arc_from_bytes(buffer, (int64_t)written);
}

void bucle_fixed_string_capacity_error(int64_t length, int64_t capacity) {
  bucle_rt_print_cstr("runtime error: fixed-string capacity exceeded (length=");
  bucle_rt_print_i64(length);
  bucle_rt_print_cstr(", capacity=");
  bucle_rt_print_i64(capacity);
  bucle_rt_print_cstr(")\n");
  bucle_rt_exit(1);
}
