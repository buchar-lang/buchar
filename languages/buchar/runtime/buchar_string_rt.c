/* =============================================
 * File: languages\buchar\runtime\buchar_string_rt.c
 * =============================================
 * This file is part of the Buchar and Bucle Project.
 * SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
 * SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
 * BUCHAR's Universal Computational Hammer for Analysis and Research
 *
 * Derivation: original. The hash is FNV-1a, a public-domain published
 * algorithm; no other implementation was a source.
 *
 * BUCLE/RUNTIME-5 - the BUCHAR string and ARC runtime, as a runtime fragment.
 *
 * One fragment, one ABI cluster (DG-RT-B), and the cluster is the whole
 * BucharString closure: `alloc` reaches `strings_init`, `strings_init`
 * publishes the descriptor that names `arc_destructor`, and `from_literal`,
 * `concat`, the two `str()` casts, `format_quantity` and `input` all reach
 * `alloc`. Cutting inside it would reintroduce exactly the ordering fragility
 * this campaign removes - the IRBuilder materializer had to say, in prose:
 *
 *     input() goes FIRST among string helpers so that its getOrInsertFunction
 *     call for buchar_string_from_literal inserts the declaration before
 *     defineBucharStringFromLiteralBodyIfNeeded runs and tries to fill it.
 *     ... Materialise every producer first, then fill the alloc chain last.
 *
 * A translation unit has no such rule. That paragraph, and the alloc chain it
 * governs, is what this file deletes rather than reorders.
 *
 * The boundary with buchar_rt.c is the payload layout, as it is in BUBAS: every
 * symbol that reads or writes a BucharString is here, so `{ i64 len, i64 cap,
 * i8* data }` has exactly one C spelling. That is why printing a string, and
 * parsing one into a number, sit here while printing an integer does not.
 *
 * Faithfulness. Every body reproduces what the IRBuilder definers emitted,
 * including where that is looser than a fresh implementation would be:
 * `string_ref_insert` still trusts that its caller reserved capacity first.
 * That is a BUCHAR language decision, and not a conversion's to make. `input`
 * once truncated a line at 4095 characters too; BUCHAR/1-56 made that
 * decision, and it now reads the whole line. The casts once yielded zero for
 * text that is not a number; BUCHAR/1-81 made that decision too.
 */

#include "bucle_rt_platform.h"
#include "bucle_rt_arc.h"
#include "bucle_rt_string.h"
#include "bucle_rt_alloc.h"
#include "buchar_rt_abi.h"

/* The generated header forward-declares BucharString as incomplete, which is
 * what a handle should be to everything except its owner. This is the owner, so
 * this is where the handle becomes the payload, and the only place the
 * conversion is spelled. It compiles to nothing.
 *
 * What it becomes is BUCLE's: RUNTIME-4 moved { i64 len, i64 cap, i8* data } to
 * bucle_rt_string.h, where PASCALLI reads the same three fields. The ARC type
 * stays BUCHAR's - the descriptor, the destructor and every buchar_string_*
 * name below - so a BUCHAR string and a PASCALLI string remain distinct ARC
 * types with identical payloads. Both invariants a producer here maintains, the
 * trailing NUL and `cap` excluding it, are stated there. */
static inline BucleString* payload_of(void* s) {
  return (BucleString*)s;
}

/* ── ARC type registration ──────────────────────────────────────────────── */

static const BucleArcTypeDesc kBucharStringDesc = {
  "string",
  sizeof(BucleString),
  buchar_string_arc_destructor,
  0, 0, 0
};

/* The type-id cache. Internal, where the five collection caches the IRBuilder
 * materializer still owns are LinkOnceODR + COMDAT - and internal is the right
 * answer here rather than a divergence. That folding solves a per-module
 * materialization problem: each module got its own copy of the cache and the
 * COMDAT fold was what collapsed them onto one registry slot. RUNTIME-1 gave
 * the program one runtime module, so this file is compiled into it once, there
 * is one definition, and one slot. RUNTIME-6 retires the other five the same
 * way. */
static uint32_t kBucharStringTypeId = BUCLE_RT_ARC_UNREGISTERED;

void buchar_strings_init(void) {
  if (kBucharStringTypeId != BUCLE_RT_ARC_UNREGISTERED) return;
  kBucharStringTypeId = bucle_arc_register_type((void*)&kBucharStringDesc);
}

/* The BucleArcTypeDesc::destructor slot: ARC owns the block, and the payload
 * owns its bytes only once growth has moved them out of it (ARC-UPGRADE-1). */
void buchar_string_arc_destructor(void* payload) {
  bucle_rt_string_free_bytes(payload_of(payload));
}

/* Not called by generated code - every producer below reaches it - but
 * deliberately not `static`: the fragment mechanism internalizes every provided
 * symbol the module did not declare, so leaving it external here lets it be
 * internalized there, which is the `internal` the emitted -O 0 IR the runtime
 * ABI audit reads has always contained. */
BucharString* buchar_string_alloc(int64_t capacity) {
  buchar_strings_init();
  return (BucharString*)bucle_rt_string_new(kBucharStringTypeId, capacity,
                                            "string");
}

/* ── construction ───────────────────────────────────────────────────────── */

BucharString* buchar_string_from_literal(const char* bytes, int64_t length) {
  BucleString* s = payload_of(buchar_string_alloc(length));
  bucle_rt_copy(s->data, bytes, (size_t)length);
  s->data[length] = 0;
  s->len = length;
  return (BucharString*)s;
}

/* Named by the binary-operator lowering but never reached: `a + b` on two ARC
 * strings goes through bucle_string_view_concat, which works over the (data,
 * length) view both string kinds present. Kept because the operator table still
 * names it, and now emitted, which is what puts its signature under the
 * audit. */
BucharString* buchar_string_concat(BucharString* a, BucharString* b) {
  const BucleString* x = payload_of(a);
  const BucleString* y = payload_of(b);
  const int64_t length = x->len + y->len;
  BucleString* r = payload_of(buchar_string_alloc(length));
  bucle_rt_copy(r->data, x->data, (size_t)x->len);
  bucle_rt_copy(r->data + x->len, y->data, (size_t)y->len);
  r->data[length] = 0;
  r->len = length;
  return (BucharString*)r;
}

/* ── queries ────────────────────────────────────────────────────────────── */

int64_t buchar_string_length(BucharString* s) {
  return payload_of(s)->len;
}

/* BUCHAR/5-42 (DG-5-42-A): equal bytes, a word at a time and inline. The
 * strings an assoc probe compares are short - a k-mer, a name - and the C
 * runtime's `memcmp` call cost more than the bytes it compared: knucleotide's
 * tables of one- to six-letter keys spent a tenth of their time in it. */
static int bytes_equal(const char* a, const char* b, int64_t length) {
  int64_t i = 0;
  for (; i + 8 <= length; i += 8) {
    uint64_t x;
    uint64_t y;
    bucle_rt_copy(&x, a + i, 8);
    bucle_rt_copy(&y, b + i, 8);
    if (x != y) return 0;
  }
  for (; i < length; ++i)
    if (a[i] != b[i]) return 0;
  return 1;
}

int64_t buchar_string_eq(BucharString* a, BucharString* b) {
  const BucleString* x = payload_of(a);
  const BucleString* y = payload_of(b);
  if (x->len != y->len) return 0;
  return bytes_equal(x->data, y->data, x->len) ? 1 : 0;
}

/* FNV-1a over 64 bits. Here rather than in buchar_rt.c beside the other
 * layout-free helpers because it has exactly one caller, the hash below, and
 * DG-RT-B cuts between closures rather than inside one: split across two
 * fragments it would become an inter-fragment symbol that neither could
 * internalize, for no gain to any program. */
int64_t buchar_hash_bytes(void* bytes, int64_t length) {
  const unsigned char* p = (const unsigned char*)bytes;
  uint64_t hash = UINT64_C(0xcbf29ce484222325);
  for (int64_t i = 0; i < length; ++i) {
    hash ^= (uint64_t)p[i];
    hash *= UINT64_C(0x100000001b3);
  }
  return (int64_t)hash;
}

/* Content hash of the payload, for a `set[string]` key. */
int64_t buchar_string_hash(BucharString* s) {
  const BucleString* p = payload_of(s);
  return buchar_hash_bytes(p->data, p->len);
}

/* Zero-extended, so a byte above 127 reads as 128..255 rather than as a
 * negative number on a target whose `char` is signed. */
int64_t buchar_string_byte_at(BucharString* s, int64_t index) {
  return (int64_t)(uint8_t)payload_of(s)->data[index];
}

/* The same question of inline `string[N]` storage, whose layout is
 * BucleFixedString - a 32-bit length followed by the bytes. */
int64_t buchar_fixed_string_byte_at(void* storage, int64_t index) {
  return (int64_t)(uint8_t)((BucleFixedString*)storage)->data[index];
}

/* ── checked byte access: `string[a..b](s)` ─────────────────────────────────
 *
 * BUCHAR/1-37. It takes the (data, length) view both string kinds present, so
 * one kernel serves `string` and `string[N]` alike. Indices are 0-based bytes
 * and a slice's bounds are closed (DG-5-W). Out-of-range is a trap naming the
 * operation, as a dynarray or sparse index is (DG-1-37-C): `from` must lie in
 * 0..length and `to` in -1..length-1, and within those an inverted range is the
 * empty string - so `string[len..](s)` is "" while `string[len+1..](s)` traps.
 * The byte loop above keeps the unchecked `byte_at`: its index is its bound.
 * `s[i]` itself is BUCLE's `bucle_string_view_index` since PASCALLI/STR-PLUS. */

static void string_slice_error(int64_t from, int64_t to, int64_t length) {
  bucle_rt_print_cstr("runtime error: string slice [");
  bucle_rt_print_i64(from);
  bucle_rt_print_cstr("..");
  bucle_rt_print_i64(to);
  bucle_rt_print_cstr("] out of range for a string of length ");
  bucle_rt_print_i64(length);
  bucle_rt_print_cstr("\n");
  bucle_rt_exit(1);
}

BucharString* buchar_string_slice(void* data, int64_t length,
                                  int64_t from, int64_t to) {
  if (from < 0 || from > length || to < -1 || to >= length)
    string_slice_error(from, to, length);
  const int64_t count = (to >= from) ? to - from + 1 : 0;
  BucleString* r = payload_of(buchar_string_alloc(count));
  bucle_rt_copy(r->data, (const char*)data + from, (size_t)count);
  r->data[count] = 0;
  r->len = count;
  return (BucharString*)r;
}

/* ── in-place mutation ──────────────────────────────────────────────────────
 *
 * The lowering hands these the (data, length_address, capacity) triple it has
 * already computed for the target rather than the handle, because the identical
 * shape serves an inline `string[N]` through bucle_fixed_string_insert. Only
 * `reserve` needs the handle, because only growing needs the payload. */

/* Grow the buffer to `capacity` usable bytes if it is smaller, and hand back
 * `source` relocated onto the new buffer when it pointed into the old one -
 * which is what `s.insert(s, n)` needs, the source aliasing the destination
 * realloc has just moved. A source that pointed elsewhere is returned
 * unchanged. */
void* buchar_string_reserve(BucharString* s, int64_t capacity, void* source) {
  BucleString* p = payload_of(s);
  if ((uint64_t)capacity <= (uint64_t)p->cap) return source;
  const int aliases_data = ((char*)source == p->data);
  char* resized = bucle_rt_string_grow(p, capacity, "string");
  return aliases_data ? (void*)resized : source;
}

/* Insert at a 1-based position, clamped to [1, length + 1].
 *
 * The source is copied to scratch before the destination is moved. That is not
 * caution: an overlapping insert would otherwise read bytes the move has
 * already overwritten. The emitted body did this and so does this one.
 *
 * `capacity` is accepted and unused - the caller reserved through
 * buchar_string_reserve first, which is where an ARC string's growth happens -
 * and kept so the pair of mutators takes the same leading triple as their
 * fixed-string counterparts. */
void buchar_string_ref_insert(void* data, void* length_address,
                              int64_t capacity, const char* source,
                              int64_t source_length, int64_t position) {
  (void)capacity;
  int64_t* length = (int64_t*)length_address;
  const int64_t old_length = *length;
  const int64_t new_length = old_length + source_length;

  const int64_t lowered = (position < 1) ? 1 : position;
  const int64_t end     = old_length + 1;
  const int64_t clamped = ((uint64_t)lowered > (uint64_t)end) ? end : lowered;
  const int64_t offset  = clamped - 1;

  char* scratch = bucle_rt_alloc_checked(source_length, "string.insert");
  bucle_rt_copy(scratch, source, (size_t)source_length);

  char* destination = (char*)data + offset;
  bucle_rt_move(destination + source_length, destination,
                (size_t)(old_length - offset) + 1);
  bucle_rt_copy(destination, scratch, (size_t)source_length);
  bucle_rt_free(scratch);

  *length = new_length;
}

/* Remove `count` bytes at a 1-based position. An out-of-range position or a
 * non-positive count is a no-op, as it is in the emitted body; `capacity` is
 * unused because deletion cannot overflow. */
void buchar_string_ref_delete(void* data, void* length_address,
                              int64_t capacity, int64_t position,
                              int64_t count) {
  (void)capacity;
  int64_t* length = (int64_t*)length_address;
  const int64_t old_length = *length;
  if (position <= 0 || count <= 0) return;
  if ((uint64_t)position > (uint64_t)old_length) return;

  const int64_t offset    = position - 1;
  const int64_t available = old_length - offset;
  const int64_t removed =
      ((uint64_t)count > (uint64_t)available) ? available : count;
  const int64_t new_length = old_length - removed;

  char* destination = (char*)data + offset;
  bucle_rt_move(destination, destination + removed,
                (size_t)(new_length - offset) + 1);
  *length = new_length;
}

/* ── output ─────────────────────────────────────────────────────────────── */

void buchar_print_string(BucharString* s) {
  bucle_rt_print_cstr(payload_of(s)->data);
  bucle_rt_print_cstr("\n");
}

void buchar_print_string_noeol(BucharString* s) {
  bucle_rt_print_cstr(payload_of(s)->data);
}

/* ── casts between strings and numbers ──────────────────────────────────────
 *
 * BUCHAR/1-81, DG-1-81-A. `int(s)` and `float(s)` read the WHOLE string as one
 * number, surrounding ASCII whitespace allowed, and trap naming the text when
 * it is not one - the 7-C rule for a call with nowhere to put a status. They
 * once read a leading number and yielded zero for anything else, so
 * `int("12abc")` was 12 and `float(input())` past the end of input was 0.
 *
 * `int` is base ten only, and trap rather than clamp on overflow; the digit
 * loop is spelled here because `strtoll` reports overflow only through errno.
 * `float` takes what `strtod` reads in full, which includes the `inf` and `nan`
 * that `str(x)` renders, but not the hexadecimal form a BUCHAR literal cannot
 * spell. The shared `parse` doors keep their lenient contract: BUBAS's VAL
 * wants exactly that. `str(n)` renders in the same form `print` uses. */

static int cast_is_space(char c) {
  return c == ' ' || c == '\t' || c == '\n' || c == '\r' || c == '\v'
         || c == '\f';
}

static void cast_error(const char* text, const char* what) {
  bucle_rt_print_cstr("runtime error: \"");
  bucle_rt_print_cstr(text);
  bucle_rt_print_cstr("\" ");
  bucle_rt_print_cstr(what);
  bucle_rt_print_cstr("\n");
  bucle_rt_exit(1);
}

int64_t buchar_cast_to_i64(BucharString* s) {
  const char* text = payload_of(s)->data;
  const char* p = text;
  while (cast_is_space(*p)) ++p;
  const int negative = *p == '-';
  if (*p == '-' || *p == '+') ++p;
  if (*p < '0' || *p > '9') cast_error(text, "is not an integer");
  /* The magnitude limit is one larger when negative, so INT64_MIN reads. */
  const uint64_t limit = negative ? (uint64_t)9223372036854775807LL + 1U
                                  : (uint64_t)9223372036854775807LL;
  uint64_t magnitude = 0;
  for (; *p >= '0' && *p <= '9'; ++p) {
    const uint64_t digit = (uint64_t)(*p - '0');
    if (magnitude > (limit - digit) / 10U)
      cast_error(text, "is outside the integer range");
    magnitude = magnitude * 10U + digit;
  }
  while (cast_is_space(*p)) ++p;
  if (*p) cast_error(text, "is not an integer");
  return negative ? (int64_t)(0U - magnitude) : (int64_t)magnitude;
}

double buchar_cast_to_f64(BucharString* s) {
  const char* text = payload_of(s)->data;
  const char* p = text;
  while (cast_is_space(*p)) ++p;
  const char* digits = (*p == '-' || *p == '+') ? p + 1 : p;
  if (digits[0] == '0' && (digits[1] == 'x' || digits[1] == 'X'))
    cast_error(text, "is not a number");
  char* end = 0;
  const double value = bucle_rt_scan_f64(p, &end);
  if (end == p) cast_error(text, "is not a number");
  while (cast_is_space(*end)) ++end;
  if (*end) cast_error(text, "is not a number");
  return value;
}

/* The buffers are the emitted bodies' 64 bytes; the count the formatter reports
 * is trusted as the length, as it is there. Neither rendering can reach 64
 * bytes, so the truncation never fires. */
BucharString* buchar_cast_i64_to_str(int64_t value) {
  char buffer[64];
  const int written = bucle_rt_format_i64(buffer, sizeof buffer, value);
  return buchar_string_from_literal(buffer, (int64_t)written);
}

BucharString* buchar_cast_f64_to_str(double value) {
  char buffer[64];
  const int written = bucle_rt_format_f64_g(buffer, sizeof buffer, value);
  return buchar_string_from_literal(buffer, (int64_t)written);
}

BucharString* buchar_cast_bool_to_str(bool value) {
  const char* text = value ? "true" : "false";
  return buchar_string_from_literal(text, value ? 4 : 5);
}

/* str(complex): the same a+bi/a-bi %g policy used by print(complex), returned
 * as a fresh ARC string. This body lives in the string fragment because it
 * constructs a BucharString payload; the mathematical complex fragment stays
 * independently linkable from string allocation. */
BucharString* buchar_complex_to_str(double re, double im) {
  char buffer[128];
  int first = bucle_rt_format_f64_g(buffer, sizeof buffer, re);
  if (first < 0) first = 0;
  if ((size_t)first >= sizeof buffer) first = (int)sizeof buffer - 1;
  int second = bucle_rt_format_f64_g_signed(
      buffer + first, sizeof buffer - (size_t)first, im);
  if (second < 0) second = 0;
  int at = first + second;
  if ((size_t)at >= sizeof buffer - 1) at = (int)sizeof buffer - 2;
  buffer[at++] = 'i';
  buffer[at] = 0;
  return buchar_string_from_literal(buffer, (int64_t)at);
}

/* ── dimensioned quantities ─────────────────────────────────────────────────
 *
 * `value [unit]` as an ARC string, for `.view[U]`. The print-only form is
 * buchar_print_quantity in buchar_rt.c, which needs no payload.
 *
 * The emitted body formatted the whole thing with one snprintf into 128 bytes
 * and then measured it with strlen, so a long unit name was silently truncated
 * at 127 characters. The platform door offers `%g` and text rather than a
 * format string, so the truncation is spelled here instead of inherited - the
 * bytes are the same, and a unit name long enough to notice is 1-16's question,
 * not a conversion's. */
static int64_t append_bounded(char* buffer, int64_t size, int64_t at,
                              const char* text) {
  int64_t length = (int64_t)bucle_rt_length(text);
  int64_t room = size - 1 - at;
  if (room < 0) room = 0;
  if (length > room) length = room;
  bucle_rt_copy(buffer + at, text, (size_t)length);
  buffer[at + length] = 0;
  return at + length;
}

BucharString* buchar_format_quantity(double value, const char* unit) {
  char buffer[128];
  const int written = bucle_rt_format_f64_g(buffer, sizeof buffer, value);
  int64_t at = (written < 0) ? 0 : (int64_t)written;
  if (at > (int64_t)sizeof buffer - 1) at = (int64_t)sizeof buffer - 1;
  at = append_bounded(buffer, (int64_t)sizeof buffer, at, " [");
  at = append_bounded(buffer, (int64_t)sizeof buffer, at, unit);
  at = append_bounded(buffer, (int64_t)sizeof buffer, at, "]");
  return buchar_string_from_literal(buffer, at);
}

/* ── input ──────────────────────────────────────────────────────────────────
 *
 * The one piece of module state in the BUCHAR runtime, and per-program since
 * RUNTIME-1 gave a program one runtime module. It is read and copied within a
 * single call, so nothing outlives the return.
 *
 * The line is read with a scan set rather than a `read_line` helper because
 * that is what the emitted body did, and for its reason: it avoids the Windows
 * CRT stdin symbol. The newline the scan set leaves in the stream is consumed
 * separately.
 *
 * The buffer is a chunk, not a limit (DG-1-56-A). A scan that fills it stopped
 * short of the newline, so the line goes on: the chunk is appended and the scan
 * repeats until one comes back short - stopped by the newline or the end of
 * input, both left unread. Before BUCHAR/1-56 the first chunk was the whole
 * result, and the newline skip below then consumed a byte of the line instead,
 * leaving its tail to be read as the next line. A line that fits one chunk is
 * built exactly as it always was. */
#define INPUT_CHUNK 4095

static char kInputBuffer[INPUT_CHUNK + 1];

/* One scan of at most INPUT_CHUNK bytes into kInputBuffer. Returns its length:
 * zero for an empty line or the end of input, where the scan stores nothing. */
static int64_t input_read_chunk(void) {
  kInputBuffer[0] = 0;
  BUCLE_RT_READ_LINE(kInputBuffer, INPUT_CHUNK);
  return (int64_t)bucle_rt_length(kInputBuffer);
}

BucharString* buchar_input(BucharString* prompt) {
  if (prompt) bucle_rt_print_cstr(payload_of(prompt)->data);
  int64_t chunk = input_read_chunk();
  BucharString* line = buchar_string_from_literal(kInputBuffer, chunk);
  while (chunk == INPUT_CHUNK) {
    chunk = input_read_chunk();
    BucleString* p = payload_of(line);
    const int64_t length = p->len + chunk;
    /* Doubling keeps a long line linear in its length. */
    if (length > p->cap)
      (void)buchar_string_reserve(line, length > 2 * p->cap ? length
                                                            : 2 * p->cap, 0);
    bucle_rt_copy(p->data + p->len, kInputBuffer, (size_t)chunk);
    p->data[length] = 0;
    p->len = length;
  }
  bucle_rt_skip_char();
  return line;
}

/* ── the BUCLE ARC adapter protocol ─────────────────────────────────────────
 *
 * BUCLE's string algorithms produce and consume a BUCHAR string through exactly
 * these five. BUCLE declares them in the generated bucle_rt_abi.h and BUCHAR
 * defines them here, which is the whole of what adopting the shared string
 * runtime costs - it replaced twenty-one name slots in buchar_lower.json that
 * core had to thread through lower_ops, the dynamic interpreter and the
 * generated emitter.
 *
 * They carried buchar_string_view_* names until BUCLE/RUNTIME-4. Nothing but
 * the shared runtime ever called them.
 *
 * A program is single-language, so exactly one definition of each exists per
 * program and the linker has no choice to make. */

void* bucle_string_arc_data(void* s) {
  return payload_of(s)->data;
}

int64_t bucle_string_arc_length(void* s) {
  return payload_of(s)->len;
}

void* bucle_string_arc_length_address(void* s) {
  return &payload_of(s)->len;
}

int64_t bucle_string_arc_capacity(void* s) {
  return payload_of(s)->cap;
}

/* The constructor half. buchar_string_from_literal is the same operation under
 * BUCHAR's own name, which lowering still emits directly for a string literal;
 * this is the door BUCLE knocks on. */
void* bucle_string_arc_from_bytes(const char* bytes, int64_t length) {
  return buchar_string_from_literal(bytes, length);
}

/* The growth half, which BUCHAR/6-9's in-place append reaches. It is
 * buchar_string_reserve with no source to carry across, because the shared
 * algorithm relocates its own. */
void bucle_string_arc_reserve(void* s, int64_t capacity) {
  (void)buchar_string_reserve((BucharString*)s, capacity, 0);
}
