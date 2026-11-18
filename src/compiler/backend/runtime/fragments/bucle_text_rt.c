/* =============================================
 * File: src\compiler\backend\runtime\fragments\bucle_text_rt.c
 * =============================================
 * This file is part of the Buchar and Bucle Project.
 * SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
 * SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
 * BUCLE's Unified Chassis for Language Engineering
 *
 * Derivation: original. The delimited-text rules follow RFC 4180, a published
 * specification rather than an implementation; no other implementation was a
 * source.
 *
 * BUCHAR/1-18D - buffered numerical text, as a BUCLE-owned runtime fragment.
 *
 * WHY IT IS BUCLE'S, AND WHY IT IS A FRAGMENT OF ITS OWN (DG-1-18-I, DG-RT-B).
 * Splitting a line on a comma, turning a run of digits into a double and
 * formatting one back contain no language decision, exactly as opening a file
 * and framing a `.bud` record do not - so PASCALLI and BUBAS acquire text I/O
 * later by adding a surface and nothing else.
 *
 * It is a third I/O fragment rather than more of bucle_bud_rt.c because a
 * fragment cluster is linked whole. W4 named this cut before either file
 * existed: a program that only writes a `.bud` snapshot should carry no
 * `strtod`-class scanner, and a program that only writes a two-column log
 * should carry no CRC table. The three clusters are the handle (bucle_io_rt),
 * the binary container (bucle_bud_rt) and the text substrate (here), and
 * nothing here calls anything in either of the others.
 *
 * WHAT IT KNOWS ABOUT A LANGUAGE: nothing. It is handed a base pointer, a rank,
 * an extent vector, an element width and one neutral element code, all
 * assembled at the call site by whichever language owns the collection - the
 * same vocabulary and the same assembling helper the `.bud` entry points take.
 * Reconstructing a value whose extents came from the file means resizing a
 * collection, which is the language's operation, so the reader asks for it
 * through the same reshape thunk `bucle_bud_load` uses rather than reaching
 * into a layout it must not know.
 *
 * WHAT IT DELIBERATELY IS NOT. It holds no process-wide mutable state
 * (DG-1-18-D). The one-shot pair holds none at all: each opens, transfers and
 * closes within the call. The two stream handles do hold state, and all of it -
 * the stream, the buffer, the sticky status, the latched column count - lives
 * in that handle's own ARC payload and is reachable only through it. There is
 * no open-handle table, no shared buffer pool and no cached error slot.
 *
 * It names no CRT function. Formatting, scanning and every byte moved go
 * through a door in bucle_rt_platform.h, which is also where binary mode is
 * pinned - and binary mode is what makes the newline below a real decision
 * rather than the platform's.
 *
 * THE ERROR MODEL (DG-1-18-C), unchanged from the other two fragments. No
 * failure here terminates a program. A structural failure - a field that is not
 * a number, a ragged file, a row count the destination cannot accept - is
 * BUCLE_IO_FORMAT: the file was reached and read and is not what it claims. A
 * fault in the CALL is BUCLE_IO_INVALID. The two ask the programmer for
 * opposite responses, which is why they stay apart.
 */

#include "bucle_rt_platform.h"
#include "bucle_rt_arc.h"
#include "bucle_rt_alloc.h"
#include "bucle_rt_string.h"
#include "bucle_rt_abi.h"

/* ── the element vocabulary ─────────────────────────────────────────────────
 *
 * The scalar half of the `.bud` node codes, restated here because the compiler
 * describes a text value through the same `buchar_bud_describe_value` that
 * describes a binary one, so the code that arrives is that table's.
 *
 * HAND-SYNC OBLIGATION, and it is a narrow one: these values are pinned by
 * docs/references/architecture/bud_format_reference.md and by bucle_bud_rt.c's
 * copy, and none of them may ever be renumbered. Restating them is preferable
 * to a shared header only because there are twelve of them and a header between
 * two fragments would be a fourth thing to keep in step.
 *
 * BUCHAR/1-18G ADDED THE THREE CHARACTER CODES, and they are the `.bud` table's
 * own numbers rather than new ones: a `char` is 0x21 in both files, a fixed
 * string 0x30 and a heap string 0x40. DG-1-18G-A supplied what was missing
 * before - a quoting rule - and a code whose spelling is decided is a code this
 * substrate can carry.
 *
 * DG-1-18-K1's refusal set is why the REMAINING codes are absent rather than
 * unimplemented: `complex`, `bool` and every composite need a spelling decision
 * that is a format design, so the semantic layer refuses them with a located
 * diagnostic and nothing reaches here to be refused twice. The default arms
 * below are a backstop against a compiler defect, not a surface. */
#define TEXT_I8   0x01
#define TEXT_I16  0x02
#define TEXT_I32  0x03
#define TEXT_I64  0x04
#define TEXT_U8   0x05
#define TEXT_U16  0x06
#define TEXT_U32  0x07
#define TEXT_U64  0x08
#define TEXT_F64  0x11
#define TEXT_CHAR 0x21
#define TEXT_FIX  0x30
#define TEXT_STR  0x40

/* The delimiter vocabulary (DG-1-18-K4), in the ordinal order the BUCHAR
 * semantic layer folds its validated literal to. One table, one validation: the
 * words themselves appear only in json_hooks.cpp and never here.
 *
 * BUCHAR/1-95 (DG-1-95-D) added the CHARACTER delimiter: any value from
 * TEXT_CHAR_MIN to TEXT_CHAR_MAX is the separator byte itself, read and written
 * by the rules `csv` follows - one separator between fields, padding around it
 * ignored, RFC 4180 quoting. The two ranges cannot meet, because the printable
 * range starts at 33, and `csv` and `tsv` keep their ordinals, so the comma is
 * folded to TEXT_CSV whichever way a program spells it. A character that would
 * be read as part of a number, or as the whitespace family, is refused by the
 * semantic layer; text_delim_valid is this file's own refusal of a value no
 * surface folds to. */
#define TEXT_WS   0
#define TEXT_CSV  1
#define TEXT_TSV  2
#define TEXT_CHAR_MIN 33
#define TEXT_CHAR_MAX 126

/* The comment prefix a reader skips when its caller states none: `#`, numpy's
 * savetxt header, which every reader before BUCHAR/1-95 skipped and nothing
 * else. TEXT_COMMENT_MAX bounds a stated one, which the semantic layer also
 * refuses past - the streaming reader keeps its copy inline in its handle. */
#define TEXT_COMMENT_MAX 8

static int text_delim_valid(int64_t delim) {
  if (delim == TEXT_WS || delim == TEXT_CSV || delim == TEXT_TSV) return 1;
  if (delim < TEXT_CHAR_MIN || delim > TEXT_CHAR_MAX) return 0;
  if (delim == '"' || delim == '+' || delim == '-' || delim == '.') return 0;
  if (delim >= '0' && delim <= '9') return 0;
  if ((delim | 0x20) >= 'a' && (delim | 0x20) <= 'z') return 0;
  return 1;
}

/* The one byte that separates two fields under `delim`. Under `whitespace` a
 * space is what the WRITER puts between fields; the reader treats any run of
 * blanks as one separator and never asks this. */
static char text_sep_char(int delim) {
  if (delim == TEXT_WS) return ' ';
  if (delim == TEXT_CSV) return ',';
  if (delim == TEXT_TSV) return '\t';
  return (char)delim;
}

/* The significant-digit range a caller may ask for. Seventeen is the default
 * and the ceiling because it is what round-trips an IEEE double exactly; one is
 * the floor because %.0g means nothing useful. A request outside the range is
 * clamped rather than refused: it is a formatting preference, not a contract,
 * and failing a program's output because it asked for twenty digits would be a
 * poor trade. */
#define TEXT_DIGITS_MAX 17
#define TEXT_DIGITS_MIN 1

/* One formatted number's worth of characters. %.17g of a double is at most 24
 * bytes plus the NUL; the margin covers a long long's twenty digits and a sign
 * with room to spare. */
#define TEXT_CELL_MAX 48

/* The streaming buffer both handles carry, and the block savetxt formats into.
 * Large enough that a line crossing a refill boundary is rare, small enough to
 * be an unremarkable allocation per open handle. */
#define TEXT_BUFFER 65536

/* The capacity the SHAPE pass counts against: it does not know the
 * destination's, and a line's field count is bounded by the line's length
 * anyway. Only the fill pass has a real capacity to refuse a field past. */
#define TEXT_UNBOUNDED 0x7FFFFFFFFFFFFFFFll

/* The rank ceiling. Rank is 1 or 2 in this slice - DG-1-18-K1 defers rank-N
 * text to a successor - and the constant exists so the automatic shape buffers
 * below are sized by a name rather than by a literal 2 that a later slice would
 * have to find. */
#define TEXT_MAX_RANK 16

/* The reshape thunk, and it is `bucle_bud_reshape_dynarray`'s type exactly.
 *
 * Shared rather than redeclared narrower on purpose: a language supplies ONE
 * thunk per collection kind, and a text load and a `.bud` load ask it the same
 * question. The three index parameters are always zero here - a text file has
 * no sparse component blocks - and the thunk already refuses a non-zero index
 * count as "not a dense load", so passing zeros is not a convention this file
 * invents but the one the thunk documents. */
typedef int64_t (*BucleTextReshapeFn)(void* owner, const int64_t* shape,
                                      int64_t rank, int64_t count,
                                      int64_t index0_count,
                                      int64_t index1_count,
                                      void** values, void** index0,
                                      void** index1);

/* ── scalar store and load ──────────────────────────────────────────────────
 *
 * A parsed value is RANGE-CHECKED against the destination's width rather than
 * truncated into it. Silent truncation is the failure this campaign exists to
 * prevent: a file holding 300 read into a `uint8` would become 44, the program
 * would print it, and nothing anywhere would have said so. Out of range is
 * BUCLE_IO_FORMAT, because the file is the thing that disagrees with the
 * destination.
 */
static int text_store(void* slot, int elemClass, double dv, int64_t iv) {
  switch (elemClass) {
    case TEXT_F64: *(double*)slot = dv; return BUCLE_IO_OK;
    case TEXT_I8:
      if (iv < -128 || iv > 127) return BUCLE_IO_FORMAT;
      *(int8_t*)slot = (int8_t)iv; return BUCLE_IO_OK;
    case TEXT_I16:
      if (iv < -32768 || iv > 32767) return BUCLE_IO_FORMAT;
      *(int16_t*)slot = (int16_t)iv; return BUCLE_IO_OK;
    case TEXT_I32:
      if (iv < -2147483647LL - 1 || iv > 2147483647LL) return BUCLE_IO_FORMAT;
      *(int32_t*)slot = (int32_t)iv; return BUCLE_IO_OK;
    case TEXT_I64: *(int64_t*)slot = iv; return BUCLE_IO_OK;
    case TEXT_U8:
      if (iv < 0 || iv > 255) return BUCLE_IO_FORMAT;
      *(uint8_t*)slot = (uint8_t)iv; return BUCLE_IO_OK;
    case TEXT_U16:
      if (iv < 0 || iv > 65535) return BUCLE_IO_FORMAT;
      *(uint16_t*)slot = (uint16_t)iv; return BUCLE_IO_OK;
    case TEXT_U32:
      if (iv < 0 || iv > 4294967295LL) return BUCLE_IO_FORMAT;
      *(uint32_t*)slot = (uint32_t)iv; return BUCLE_IO_OK;
    case TEXT_U64:
      if (iv < 0) return BUCLE_IO_FORMAT;
      *(uint64_t*)slot = (uint64_t)iv; return BUCLE_IO_OK;
    default: return BUCLE_IO_INVALID;
  }
}

/* The write direction of the same table. `isReal` tells the caller which of the
 * two out-parameters carries the value, so the formatting site branches once per
 * element rather than switching over nine codes twice. */
static int text_load(const void* slot, int elemClass, double* dv, int64_t* iv,
                     int* isReal) {
  *isReal = 0;
  *dv = 0.0;
  *iv = 0;
  switch (elemClass) {
    case TEXT_F64: *isReal = 1; *dv = *(const double*)slot; return BUCLE_IO_OK;
    case TEXT_I8:  *iv = (int64_t)*(const int8_t*)slot;   return BUCLE_IO_OK;
    case TEXT_I16: *iv = (int64_t)*(const int16_t*)slot;  return BUCLE_IO_OK;
    case TEXT_I32: *iv = (int64_t)*(const int32_t*)slot;  return BUCLE_IO_OK;
    case TEXT_I64: *iv = *(const int64_t*)slot;           return BUCLE_IO_OK;
    case TEXT_U8:  *iv = (int64_t)*(const uint8_t*)slot;  return BUCLE_IO_OK;
    case TEXT_U16: *iv = (int64_t)*(const uint16_t*)slot; return BUCLE_IO_OK;
    case TEXT_U32: *iv = (int64_t)*(const uint32_t*)slot; return BUCLE_IO_OK;
    /* A u64 past the signed ceiling would come back negative. The whole family
     * travels as int64 because every other member fits, so this one member is
     * clamped at the boundary rather than given a second channel. A value that
     * large in a text log is already outside what the surface can express. */
    case TEXT_U64: {
      const uint64_t raw = *(const uint64_t*)slot;
      *iv = raw > 0x7FFFFFFFFFFFFFFFull ? 0x7FFFFFFFFFFFFFFFll : (int64_t)raw;
      return BUCLE_IO_OK;
    }
    default: return BUCLE_IO_INVALID;
  }
}

static int text_is_real(int elemClass) { return elemClass == TEXT_F64; }

/* The three character classes, stored from a decoded byte run (DG-1-18G-D).
 *
 * Separate from text_store above because a character value reaches neither of
 * that function's two channels, and because storing one carries an OWNERSHIP
 * consequence no numeric arm has: a heap-string slot already holds a reference,
 * and overwriting it without releasing leaks one string per row.
 */
static int text_store_text(void* slot, int elemClass, const char* bytes,
                           int64_t len, int64_t elemSize) {
  switch (elemClass) {
    case TEXT_CHAR:
      /* Exactly one byte. A field of any other length is the file disagreeing
       * with the destination - BUCLE_IO_FORMAT - and never a truncation, which
       * is the same promise the narrow integer classes make above. */
      if (len != 1) return BUCLE_IO_FORMAT;
      *(unsigned char*)slot = (unsigned char)bytes[0];
      return BUCLE_IO_OK;

    case TEXT_FIX: {
      /* `string[N]` occupies 4 + N + 1 bytes (bucle_rt_string.h), so the
       * declared capacity is recoverable from the element width the caller
       * already passes and needs no channel of its own. That capacity is the
       * destination's CONTRACT exactly as a fixed array's extent is
       * (DG-1-18-K2), so an overlong field is refused rather than cut to fit -
       * which is what DG-1-18G-D's "a capacity the file does not record"
       * resolves to once the destination is the thing that records it. */
      BucleFixedString* fs = (BucleFixedString*)slot;
      const int64_t capacity = elemSize - (int64_t)sizeof(int32_t) - 1;
      if (capacity < 0) return BUCLE_IO_INVALID;
      if (len > capacity) return BUCLE_IO_FORMAT;
      fs->len = (int32_t)len;
      if (len > 0) bucle_rt_copy(fs->data, bytes, (size_t)len);
      fs->data[len] = '\0';
      return BUCLE_IO_OK;
    }

    case TEXT_STR: {
      /* The slot holds an owned reference already - a resized collection
       * constructs an empty string into every new element - so the occupant is
       * released after the replacement is built and before it lands. Built
       * first because the two may be the same object in no case this substrate
       * can produce, and because an allocation that traps must not do so with
       * the slot already empty. */
      void** at = (void**)slot;
      void* made = bucle_string_arc_from_bytes(bytes, len);
      void* had = *at;
      *at = made;
      if (had) bucle_arc_release(had);
      return BUCLE_IO_OK;
    }

    default: return BUCLE_IO_INVALID;
  }
}


/* Is this element class carried as TEXT rather than as a number? The three
 * character codes are, and nothing else is: a `bool` would still have to choose
 * between `true` and `1`, which DG-1-18-K1 deferred and DG-1-18G-A did not
 * reach. */
static int text_is_textual(int elemClass) {
  return elemClass == TEXT_CHAR || elemClass == TEXT_FIX
      || elemClass == TEXT_STR;
}

/* ── field scanning ─────────────────────────────────────────────────────────
 *
 * Every scanner below works on a NUL-terminated line and reports where it
 * stopped, so a field is parsed WHERE IT LIES and nothing is copied out. That is
 * the slice's stated obligation - no BUCHAR string, and no scratch buffer, per
 * number - and it is why bucle_rt_parse_f64 exists as a door at all: `atof`
 * discards the position and would force a copy per field.
 */

/* EVERY SCANNER IS BOUNDED BY A LIMIT AND WRITES NOTHING.
 *
 * The obvious alternative - cut each line in place by replacing its terminator
 * with a NUL - is wrong here for a reason worth recording, because it looks
 * right and passes a single-row test. `loadtxt` walks its buffer TWICE, once to
 * learn the shape and once to fill, and a destructive first pass leaves the
 * second one nothing to walk: every line but the first ends at a NUL the first
 * pass wrote, so the second pass reads one row and stops.
 *
 * Bounding instead costs one comparison per character and keeps the buffer
 * re-readable. It also needs no NUL of its own: a newline cannot continue a
 * number, so the CRT scanners stop at a line end on their own, and the
 * terminator text_slurp writes past the last byte is what stops them at the end
 * of the file. */
static int text_is_blank(char c) { return c == ' ' || c == '\t'; }

static const char* text_skip_blanks(const char* p, const char* limit) {
  while (p < limit && text_is_blank(*p)) ++p;
  return p;
}

/* PADDING IS DELIMITER-DEPENDENT, and under `tsv` it is a space and NOT a tab.
 *
 * The distinction is not cosmetic: a tab is `tsv`'s separator, so a pad-skipper
 * that treated it as ignorable whitespace would consume the separator before
 * the separator test could see it, and every tab-delimited file would read as
 * one run-on field. Under `csv` a tab has no meaning and is ordinary padding,
 * so "1,	ab-aligned 2" reads as two fields; under `whitespace` a run of either
 * IS the separator and this predicate is not consulted at all. */
static int text_is_pad(char c, int delim) {
  if (delim == TEXT_TSV) return c == ' ';
  return c == ' ' || c == '\t';
}

static const char* text_skip_pad(const char* p, const char* limit, int delim) {
  while (p < limit && text_is_pad(*p, delim)) ++p;
  return p;
}

/* Skip the separator between two fields, reporting whether one was there.
 *
 * The two delimiter families differ here and the difference is deliberate.
 * Under whitespace a RUN of blanks is one separator, because that is what a
 * whitespace-delimited file means and a column aligned with spaces would
 * otherwise read as a row of empty fields. Under csv and tsv the separator is
 * exactly one character, so an empty field stays empty and is reported rather
 * than skipped - a missing value in a CSV is data the reader must not invent.
 * Blanks AROUND a csv or tsv separator are ignored, so "1, 2" is two fields. */
static const char* text_skip_sep(const char* p, const char* limit, int delim,
                                 int* sawSep) {
  *sawSep = 0;
  if (delim == TEXT_WS) {
    const char* start = p;
    p = text_skip_blanks(p, limit);
    if (p != start) *sawSep = 1;
    return p;
  }
  {
    const char want = text_sep_char(delim);
    p = text_skip_pad(p, limit, delim);
    if (p < limit && *p == want) {
      *sawSep = 1;
      ++p;
      p = text_skip_pad(p, limit, delim);
    }
    return p;
  }
}

/* == the quoting rule (DG-1-18G-A) =========================================
 *
 * RFC 4180 under `csv` and `tsv`, and a REFUSAL under `whitespace`. The gate
 * composed the two on purpose, and the reason is in the reader rather than in
 * taste: under `whitespace` a RUN of blanks is one separator, so a field
 * holding a space cannot be recovered whatever the writer does with it. A
 * quoting rule that cannot be read back is not a quoting rule, so such a field
 * is refused at the call instead - BUCLE_IO_INVALID, the category that says the
 * fault is in the program rather than in the file.
 *
 * Under `csv` and `tsv` the rule is the universally understood one: a field is
 * wrapped in `"` when it holds the delimiter, a quote, a newline or padding at
 * either end, and an embedded quote doubles. A file this writes opens in a
 * spreadsheet and reads back here byte for byte.
 *
 * PADDING AT EITHER END IS PART OF THE TEST, and it is the one addition to RFC
 * 4180's own list. This reader has always trimmed blanks around a `csv`
 * separator - that is what makes `1, 2` two fields and not a field with a
 * leading space - so a field that is deliberately " ab " survives only if the
 * quotes say so. Quoting it is what makes the round trip exact rather than
 * nearly exact.
 *
 * AN EMPTY FIELD IS ALWAYS WRITTEN AS `""`, never as nothing, and that is a
 * correctness requirement rather than a preference. A one-column row holding
 * the empty string would otherwise be an empty LINE, and an empty line is one
 * this reader skips - so writing that row and reading it back would yield no
 * row at all. `""` costs two bytes, is what every reader understands as the
 * empty string, and removes the case.
 */
static int text_quote_needed(const char* bytes, int64_t len, int delim) {
  const char want = text_sep_char(delim);
  int64_t i = 0;
  if (len == 0) return 1;                       /* see `""` above */
  if (bytes[0] == ' ' || bytes[0] == '\t') return 1;
  if (bytes[len - 1] == ' ' || bytes[len - 1] == '\t') return 1;
  for (i = 0; i < len; ++i) {
    const char c = bytes[i];
    if (c == want || c == '"' || c == '\n' || c == '\r') return 1;
  }
  return 0;
}

/* Can this field be spelled at all under `whitespace`? A blank, a newline and
 * the empty field cannot: each would read back as something else, or as
 * nothing. A quote can - `whitespace` defines no quoting, so a `"` there is an
 * ordinary byte and survives untouched. */
static int text_ws_representable(const char* bytes, int64_t len, int first) {
  int64_t i = 0;
  if (len == 0) return 0;
  if (first && bytes[0] == '#') return 0;        /* see text_field_quoted */
  for (i = 0; i < len; ++i) {
    const char c = bytes[i];
    if (c == ' ' || c == '\t' || c == '\n' || c == '\r') return 0;
  }
  return 1;
}


/* How many bytes the quoted spelling of this field occupies, both quotes
 * included. Counted rather than bounded, so the caller reserves once. */
static int64_t text_quoted_size(const char* bytes, int64_t len) {
  int64_t n = 2;
  int64_t i = 0;
  for (i = 0; i < len; ++i) n += (bytes[i] == '"') ? 2 : 1;
  return n;
}

/* Write the quoted spelling into `dst`, which holds text_quoted_size bytes. */
static void text_quote_into(char* dst, const char* bytes, int64_t len) {
  int64_t at = 0;
  int64_t i = 0;
  dst[at++] = '"';
  for (i = 0; i < len; ++i) {
    if (bytes[i] == '"') dst[at++] = '"';
    dst[at++] = bytes[i];
  }
  dst[at] = '"';
}

/* Does this field have to be quoted where it stands?
 *
 * The rule above, plus the one thing position changes. A row whose FIRST field
 * begins with `#` would be written as a line beginning with `#`, and this
 * reader skips such a line as a comment - so the row would be written, read
 * back, and silently not be there. Quoting the field removes the case, and
 * under `whitespace`, which cannot quote, the field is refused instead. That is
 * the same composition DG-1-18G-A made for the delimiter itself. */
static int text_field_quoted(const char* bytes, int64_t len, int delim,
                             int first) {
  if (delim == TEXT_WS) return 0;
  if (text_quote_needed(bytes, len, delim)) return 1;
  return first && len > 0 && bytes[0] == '#';
}

/* Bytes one field's spelling occupies, and -1 when the delimiter cannot spell
 * it at all. Asked before the field is rendered, so the caller reserves once
 * and a refusal costs nothing. */
static int64_t text_field_room(const char* bytes, int64_t len, int delim,
                               int first) {
  if (delim == TEXT_WS)
    return text_ws_representable(bytes, len, first) ? len : -1;
  if (!text_field_quoted(bytes, len, delim, first)) return len;
  return text_quoted_size(bytes, len);
}

/* Render the field into `dst`, which holds text_field_room bytes. */
static int64_t text_field_render(char* dst, const char* bytes, int64_t len,
                                 int delim, int first) {
  if (delim == TEXT_WS) {
    if (!text_ws_representable(bytes, len, first)) return -1;
    if (len > 0) bucle_rt_copy(dst, bytes, (size_t)len);
    return len;
  }
  if (!text_field_quoted(bytes, len, delim, first)) {
    if (len > 0) bucle_rt_copy(dst, bytes, (size_t)len);
    return len;
  }
  text_quote_into(dst, bytes, len);
  return text_quoted_size(bytes, len);
}

/* == one scanned field =====================================================
 *
 * The read half of the rule above. A field is measured WHERE IT LIES and
 * nothing is copied out unless its spelling forces it, which is the obligation
 * the numeric scanners already carry. `length` is what a doubled quote makes
 * different from `end - start`, and it is COUNTED rather than produced, so the
 * validating pass needs no buffer at all.
 */
struct TextField {
  const char* start;    /* first content byte, past an opening quote          */
  const char* end;      /* one past the last content byte                     */
  const char* next;     /* first byte after the field, at or before its sep   */
  int64_t     length;   /* decoded length: end - start less doubled quotes    */
  int         quoted;
  int         doubled;  /* the content holds at least one doubled quote       */
};

/* Measure the field beginning at `p`. Returns BUCLE_IO_FORMAT for a quoted
 * field the line never closes, which is the one malformation a reader cannot
 * paper over: every column after it would be read as the wrong one. */
static int text_field_scan(const char* p, const char* limit, int delim,
                           struct TextField* f) {
  f->quoted = 0;
  f->doubled = 0;
  f->start = p;
  f->end = p;
  f->next = p;
  f->length = 0;

  if (delim != TEXT_WS && p < limit && *p == '"') {
    const char* q = p + 1;
    int64_t decoded = 0;
    for (;;) {
      if (q >= limit) return BUCLE_IO_FORMAT;    /* never closed */
      if (*q == '"') {
        if (q + 1 < limit && q[1] == '"') {
          f->doubled = 1;
          ++decoded;
          q += 2;
          continue;
        }
        break;                                   /* the closing quote */
      }
      ++decoded;
      ++q;
    }
    f->quoted = 1;
    f->start = p + 1;
    f->end = q;
    f->length = decoded;
    f->next = q + 1;
    return BUCLE_IO_OK;
  }

  if (delim == TEXT_WS) {
    const char* q = p;
    while (q < limit && !text_is_blank(*q)) ++q;
    f->end = q;
    f->next = q;
  } else {
    const char want = text_sep_char(delim);
    const char* q = p;
    while (q < limit && *q != want) ++q;
    f->next = q;
    /* Trailing padding belongs to the separator and not to the field, so
     * `1, 2 ,3` is three fields and the middle one is `2`. A field that meant
     * to keep its padding was quoted by the rule above. */
    while (q > p && text_is_pad(q[-1], delim)) --q;
    f->end = q;
  }
  f->length = (int64_t)(f->end - f->start);
  return BUCLE_IO_OK;
}

/* Copy the field's decoded content into `dst`, which holds `f->length` bytes.
 * Only reached for a field whose spelling differs from its content. */
static void text_field_decode(const struct TextField* f, char* dst) {
  const char* p = f->start;
  int64_t at = 0;
  while (p < f->end) {
    dst[at++] = *p;
    if (*p == '"' && p + 1 < f->end && p[1] == '"') p += 2;
    else ++p;
  }
}

/* Does this line end INSIDE a quoted field?
 *
 * DG-1-18G-A admits a newline in a quoted field, so a logical row may span
 * several physical lines and both readers need the same test to know when to
 * keep going. It walks the line's quoting state and nothing else: outside a
 * field a `"` opens one, inside it a doubled `"` is content and a single one
 * closes. */
static int text_line_open_quote(const char* line, const char* limit, int delim) {
  const char* p = line;
  int inside = 0;
  if (delim == TEXT_WS) return 0;
  while (p < limit) {
    if (!inside) {
      if (*p == '"') inside = 1;
      ++p;
      continue;
    }
    if (*p == '"') {
      if (p + 1 < limit && p[1] == '"') { p += 2; continue; }
      inside = 0;
    }
    ++p;
  }
  return inside;
}

/* Is this a line the reader passes over entirely?
 *
 * Blank and comment lines, and the permissiveness is on purpose: the file may
 * have been written by something else. A `#` comment is what numpy's savetxt
 * writes its header as, so accepting one is what makes a file produced by the
 * tool a physicist already uses readable here without editing it. The writer
 * below emits neither.
 *
 * BUCHAR/1-95 (DG-1-95-D) made the prefix the caller's: COMSOL writes its
 * header as `%`, and a reader that knew only `#` could not read the export a
 * downstream project had. `comment` is NUL terminated and non-empty; a null
 * one is the `#` every reader skipped before. The prefix is matched at the
 * first byte after blanks, where `#` always was. */
static int text_line_skipped(const char* line, const char* limit,
                             const char* comment) {
  const char* p = text_skip_blanks(line, limit);
  int64_t i = 0;
  if (p >= limit) return 1;
  if (!comment || !comment[0]) return *p == '#';
  for (i = 0; comment[i]; ++i)
    if (p + i >= limit || p[i] != comment[i]) return 0;
  return 1;
}

/* ONE SCANNER SERVES BOTH PASSES, and that is BUCHAR/1-28's fix rather than a
 * tidying.
 *
 * `loadtxt` walks its buffer twice - once to learn the shape, once to fill -
 * and the destination is RESIZED between them. Two scanners meant two accepted
 * sets: the shape pass proved every field a DOUBLE, the fill pass converted it
 * to the destination's element class, and a field the second rejected had
 * already cost the first a resize. `1.5` into a `dynarray[int]` answered
 * io_format with the destination grown and partly written - worse than the
 * failure it reported, because a program that checked the status correctly
 * still found its variable overwritten.
 *
 * So the shape pass runs the fill pass's own code with no destination: the
 * scanner is chosen by element class in both, and every cell is proved STORABLE
 * by the same text_store, into a stack scratch when there is nowhere to put it.
 * Nothing in the fill pass can then fail, so a destination is resized only when
 * the fill is guaranteed. The accepted set of the CALL is unchanged - the fill
 * pass rejected exactly these fields already - and only the moment of the
 * rejection moves.
 *
 * `base` null is the validating mode: the cell converts into the scratch and
 * `elemSize` is not consulted, so the shape pass passes TEXT_UNBOUNDED for a
 * capacity it does not yet know. */
static int text_line_cells(const char* line, const char* limit, int delim,
                           int elemClass, int64_t elemSize,
                           unsigned char* base, int64_t capacity,
                           int64_t* produced) {
  const char* p = text_skip_pad(line, limit, delim);
  const int real = text_is_real(elemClass);
  int64_t scratch = 0;   /* eight bytes: the widest element class fits */
  int64_t n = 0;
  *produced = 0;
  while (p < limit) {
    char* end = 0;
    double dv = 0.0;
    int64_t iv = 0;
    if (real) dv = bucle_rt_scan_f64(p, &end);
    else      iv = bucle_rt_scan_i64(p, &end);
    if (!end || end == (char*)p || (const char*)end > limit)
      return BUCLE_IO_FORMAT;
    if (n >= capacity) return BUCLE_IO_FORMAT;
    {
      void* slot = base ? (void*)(base + n * elemSize) : (void*)&scratch;
      const int rc = text_store(slot, elemClass, dv, iv);
      if (rc != BUCLE_IO_OK) return rc;
    }
    p = end;
    ++n;
    {
      int sawSep = 0;
      const char* after = text_skip_sep(p, limit, delim, &sawSep);
      if (after >= limit) { p = after; break; }
      if (!sawSep) return BUCLE_IO_FORMAT;   /* two numbers, no separator */
      p = after;
    }
  }
  *produced = n;
  return BUCLE_IO_OK;
}

/* Count the fields on one line, or refuse the first the destination cannot
 * hold. Nothing is written: the cells are converted into a scratch slot. */
static int text_line_width(const char* line, const char* limit, int delim,
                           int elemClass, int64_t* width) {
  return text_line_cells(line, limit, delim, elemClass, 0, 0,
                         TEXT_UNBOUNDED, width);
}

/* Parse one line into consecutive slots starting at `base`, and report how many
 * it produced. One value past `capacity` is BUCLE_IO_FORMAT rather than a write
 * past the end. */
static int text_line_fill(const char* line, const char* limit, int delim,
                          int elemClass, int64_t elemSize, unsigned char* base,
                          int64_t capacity, int64_t* produced) {
  return text_line_cells(line, limit, delim, elemClass, elemSize, base,
                         capacity, produced);
}

/* == the mixed row (DG-1-18G-B) ============================================
 *
 * The homogeneous numeric driver above is untouched, and deliberately so: its
 * accepted set is what every text golden in the corpus already asserts, and a
 * shared driver would have put that set at risk to save a loop. What follows is
 * the driver for the two shapes 1-18G adds - a row of character values, and a
 * row whose columns each have their own type - and it shares the SCANNERS with
 * the numeric one rather than the loop.
 *
 * `cols` null is the homogeneous shape: one class, one stride over `base`,
 * bounded by the destination's capacity. `cols` non-null is the record shape,
 * where each column has its own class, its own width and its own ADDRESS - so
 * the column count is the contract, and a line with more or fewer fields is
 * BUCLE_IO_FORMAT and not a partial fill.
 *
 * A COLUMN CARRIES ITS ADDRESS RATHER THAN ITS OFFSET, and that is a boundary
 * decision rather than a convenience. An offset table would make this file, or
 * the compiler filling it, the second authority on how a record is laid out;
 * `slots[i]` is a pointer the compiler obtained from the backend's own field
 * addressing, so exactly one thing knows the layout and it is the thing that
 * chose it (LA1).
 *
 * `base` and `slots` both null is the VALIDATING pass, and it is the same
 * two-pass discipline BUCHAR/1-28 established for the numeric driver: every
 * field is proved convertible into its own column's class before one byte of
 * the destination moves. It matters more here than it did there, because a
 * string column releases the reference it overwrites - a fill that failed half
 * way would leave the destination holding some of this row and some of the last
 * one, with no way back.
 */
typedef struct BucleTextColumn {
  int64_t cls;      /* element class          */
  int64_t size;     /* element width in bytes */
} BucleTextColumn;

/* A growable byte run, for the one field shape that cannot be stored where it
 * lies: a quoted field whose content holds a doubled quote is shorter than its
 * spelling, so it is decoded once into here and stored from there. Every other
 * field - and that is all of them in an ordinary file - is passed straight out
 * of the line buffer. */
struct TextScratch {
  char*   data;
  int64_t cap;
};

static char* text_scratch(struct TextScratch* sc, int64_t need) {
  int64_t cap = sc->cap;
  if (need <= cap) return sc->data;
  if (cap < 64) cap = 64;
  while (cap < need) cap *= 2;
  sc->data = (char*)bucle_rt_realloc_checked(sc->data, cap, 1, "textrow.cell");
  sc->cap = cap;
  return sc->data;
}

static void text_scratch_free(struct TextScratch* sc) {
  if (sc->data) bucle_rt_free(sc->data);
  sc->data = 0;
  sc->cap = 0;
}

/* Convert one scanned field into one slot, or merely prove it convertible when
 * `slot` is null. */
static int text_cell_convert(const struct TextField* f, int cls, int64_t size,
                             void* slot, struct TextScratch* sc) {
  if (text_is_textual(cls)) {
    const char* bytes = f->start;
    int64_t len = f->length;
    if (f->doubled) {
      if (!slot) {
        /* The validating pass needs the LENGTH and never the bytes, and
         * text_field_scan counted it while measuring - so a doubled quote
         * costs no allocation until something is actually stored. */
        if (cls == TEXT_CHAR) return len == 1 ? BUCLE_IO_OK : BUCLE_IO_FORMAT;
        if (cls == TEXT_FIX) {
          const int64_t capacity = size - (int64_t)sizeof(int32_t) - 1;
          if (capacity < 0) return BUCLE_IO_INVALID;
          return len > capacity ? BUCLE_IO_FORMAT : BUCLE_IO_OK;
        }
        return BUCLE_IO_OK;
      }
      bytes = text_scratch(sc, len > 0 ? len : 1);
      text_field_decode(f, (char*)bytes);
    }
    if (!slot) {
      if (cls == TEXT_CHAR) return len == 1 ? BUCLE_IO_OK : BUCLE_IO_FORMAT;
      if (cls == TEXT_FIX) {
        const int64_t capacity = size - (int64_t)sizeof(int32_t) - 1;
        if (capacity < 0) return BUCLE_IO_INVALID;
        return len > capacity ? BUCLE_IO_FORMAT : BUCLE_IO_OK;
      }
      return BUCLE_IO_OK;
    }
    return text_store_text(slot, cls, bytes, len, size);
  }

  /* A numeric column of a mixed row, scanned through the same CRT doors the
   * homogeneous driver uses. The field's own end is the bound: a scanner that
   * ran past it read the next column, which makes this field not a number. */
  {
    int64_t scratch = 0;
    char* end = 0;
    double dv = 0.0;
    int64_t iv = 0;
    if (f->quoted && f->doubled) return BUCLE_IO_FORMAT;
    if (f->length == 0) return BUCLE_IO_FORMAT;
    if (text_is_real(cls)) dv = bucle_rt_scan_f64(f->start, &end);
    else                   iv = bucle_rt_scan_i64(f->start, &end);
    if (!end || end == (char*)f->start || (const char*)end != f->end)
      return BUCLE_IO_FORMAT;
    return text_store(slot ? slot : (void*)&scratch, cls, dv, iv);
  }
}

static int text_row_cells(const char* line, const char* limit, int delim,
                          const BucleTextColumn* cols, int64_t ncols,
                          int homoClass, int64_t homoSize,
                          unsigned char* base, void* const* slots,
                          int64_t capacity, struct TextScratch* sc,
                          int64_t* produced) {
  const char* p = text_skip_pad(line, limit, delim);
  int64_t n = 0;
  *produced = 0;
  for (;;) {
    struct TextField f;
    const int rc = text_field_scan(p, limit, delim, &f);
    int cls = homoClass;
    int64_t size = homoSize;
    void* slot = 0;
    if (rc != BUCLE_IO_OK) return rc;

    if (cols) {
      if (n >= ncols) return BUCLE_IO_FORMAT;    /* more fields than columns */
      cls = (int)cols[n].cls;
      size = cols[n].size;
      if (slots) slot = slots[n];
    } else {
      if (n >= capacity) return BUCLE_IO_FORMAT;
      if (base) slot = (void*)(base + n * homoSize);
    }

    {
      const int got = text_cell_convert(&f, cls, size, slot, sc);
      if (got != BUCLE_IO_OK) return got;
    }
    ++n;

    p = f.next;
    {
      int sawSep = 0;
      const char* after = text_skip_sep(p, limit, delim, &sawSep);
      if (!sawSep) {
        if (after >= limit) { p = after; break; }
        return BUCLE_IO_FORMAT;          /* two fields, no separator */
      }
      p = after;
      /* Under whitespace a trailing run of blanks ends the line and is not an
       * empty field - there is no such thing there. Under csv and tsv a
       * trailing separator IS one, and `a,` is two fields, so the loop
       * re-enters and scans the empty field after it. */
      if (delim == TEXT_WS && p >= limit) break;
    }
  }

  if (cols && n != ncols) return BUCLE_IO_FORMAT;   /* fewer than columns */
  *produced = n;
  return BUCLE_IO_OK;
}

/* ── the whole-file buffer ──────────────────────────────────────────────────
 *
 * `loadtxt` reads its file once, entirely, into one heap block and parses it
 * where it lies. Two passes over MEMORY rather than two reads from disk: the
 * first learns the shape, which the destination has to know before it can be
 * sized, and the second fills. Re-reading the file instead would be the same
 * work plus the I/O.
 *
 * The block is a genuine ceiling on what loadtxt can read, and it is stated
 * rather than hidden: a text file of N numbers occupies roughly twenty N bytes
 * and its parsed form eight N, so the buffer is the larger of the two and a file
 * that will not fit in memory will not load. `textreader` is the entry point for
 * a file that large, and it streams.
 */
struct TextFile {
  char*   data;
  int64_t size;
};

static int text_slurp(const char* path, struct TextFile* out) {
  BucleRtFile* stream = bucle_rt_file_open(path, BUCLE_RT_FILE_MODE_READ);
  out->data = 0;
  out->size = 0;
  if (!stream) return bucle_rt_io_category();

  if (bucle_rt_file_seek(stream, 0, BUCLE_RT_SEEK_END)) {
    bucle_rt_file_close(stream);
    return BUCLE_IO_DEVICE;
  }
  {
    const int64_t end = bucle_rt_file_tell(stream);
    if (end < 0 || bucle_rt_file_seek(stream, 0, BUCLE_RT_SEEK_SET)) {
      bucle_rt_file_close(stream);
      return BUCLE_IO_DEVICE;
    }
    /* One byte past the end, always written, so every scanner above may rely on
     * a terminator without carrying a length. That is what lets them take a
     * plain `const char*`. */
    out->data = (char*)bucle_rt_alloc_checked(end + 1, "loadtxt.buffer");
    if (end > 0) {
      const size_t moved = bucle_rt_file_read(stream, out->data, (size_t)end);
      if ((int64_t)moved != end) {
        const int why = bucle_rt_file_error(stream) ? bucle_rt_io_category()
                                                    : BUCLE_IO_FORMAT;
        bucle_rt_free(out->data);
        out->data = 0;
        bucle_rt_file_close(stream);
        return why;
      }
    }
    out->data[end] = '\0';
    out->size = end;
  }
  bucle_rt_file_close(stream);
  return BUCLE_IO_OK;
}

/* Report the next line's bounds and where the one after it begins, WITHOUT
 * writing into the buffer - see the note above the scanners for why that
 * matters. Both CRLF and LF end a line and a CR before the LF is excluded, so a
 * file written on either platform reads the same.
 *
 * Always advances while `p < limit`, so a caller's loop terminates on the
 * bound alone. */
static const char* text_next_line(const char* p, const char* limit, int delim,
                                  const char** lineStart,
                                  const char** lineEnd) {
  const char* start = p;
  const char* stop = p;
  for (;;) {
    while (p < limit && *p != '\n') ++p;
    stop = p;
    if (stop > start && stop[-1] == '\r') --stop;
    if (p >= limit) break;
    /* BUCHAR/1-18G: a newline inside a quoted field does not end the row, so
     * the logical line runs on. The embedded terminator stays in the buffer
     * where it lies and becomes part of the field - see text_reader_line for
     * why the streaming reader keeps the same bytes. */
    if (!text_line_open_quote(start, stop, delim)) break;
    ++p;
  }
  *lineStart = start;
  *lineEnd = stop;
  return (p < limit) ? p + 1 : limit;
}

/* ── savetxt ────────────────────────────────────────────────────────────────
 *
 * Formats into one large output block and writes it in chunks, so a value of a
 * million elements costs a million format calls and sixteen writes rather than
 * a million writes. Nothing per element is allocated.
 */
struct TextOut {
  BucleRtFile* stream;
  char*        buf;
  int64_t      len;
  int          status;
};

static void text_out_flush(struct TextOut* o) {
  if (o->status != BUCLE_IO_OK || o->len == 0) return;
  {
    const size_t moved = bucle_rt_file_write(o->stream, o->buf, (size_t)o->len);
    if ((int64_t)moved != o->len) o->status = bucle_rt_io_category();
  }
  o->len = 0;
}

/* Append in block-sized chunks, which is what bucle_text_writer_bytes already
 * does and what this had no need of while every cell was a number under fifty
 * bytes. BUCHAR/1-18G removed that bound: a `string` cell is as long as the
 * string, so a single field can exceed the whole block and the old
 * flush-then-copy would have written past its end. */
static void text_out_bytes(struct TextOut* o, const char* src, int64_t n) {
  while (n > 0 && o->status == BUCLE_IO_OK) {
    int64_t room = TEXT_BUFFER - o->len;
    if (room == 0) {
      text_out_flush(o);
      if (o->status != BUCLE_IO_OK) return;
      room = TEXT_BUFFER;
    }
    {
      const int64_t take = n < room ? n : room;
      bucle_rt_copy(o->buf + o->len, src, (size_t)take);
      o->len += take;
      src += take;
      n -= take;
    }
  }
}

static int text_clamp_digits(int64_t digits) {
  if (digits < TEXT_DIGITS_MIN) return TEXT_DIGITS_MAX;   /* 0 = unspecified */
  if (digits > TEXT_DIGITS_MAX) return TEXT_DIGITS_MAX;
  return (int)digits;
}

/* One cell, formatted at the caller's digit count. The `%.*g` door is what makes
 * seventeen digits a value rather than a second format string, and seventeen is
 * what makes a savetxt/loadtxt pair an exact round trip (DG-1-18-K3). */
/* The bytes of one character-class element, wherever it keeps them. Three
 * layouts at the element and one byte run here, exactly as on the writer's cell
 * entry point - which is why that entry point takes a byte run too. */
static void text_elem_bytes(const void* slot, int elemClass, char* one,
                            const char** bytes, int64_t* len) {
  if (elemClass == TEXT_CHAR) {
    *one = *(const char*)slot;
    *bytes = one;
    *len = 1;
    return;
  }
  if (elemClass == TEXT_FIX) {
    const BucleFixedString* fs = (const BucleFixedString*)slot;
    *bytes = fs->data;
    *len = (int64_t)fs->len;
    return;
  }
  {
    /* A heap string slot may legitimately be null - an element of a collection
     * a program never assigned - and an empty field is the honest spelling of
     * one, not a failure. */
    void* handle = *(void* const*)slot;
    *bytes = handle ? bucle_string_arc_data(handle) : one;
    *len = handle ? bucle_string_arc_length(handle) : 0;
  }
}

static void text_out_cell(struct TextOut* o, int elemClass, int digits,
                          int delim, int first, struct TextScratch* sc,
                          const void* slot) {
  char cell[TEXT_CELL_MAX];
  double dv = 0.0;
  int64_t iv = 0;
  int isReal = 0;
  int n = 0;
  if (o->status != BUCLE_IO_OK) return;

  if (text_is_textual(elemClass)) {
    char one = 0;
    const char* bytes = 0;
    int64_t len = 0;
    int64_t room = 0;
    text_elem_bytes(slot, elemClass, &one, &bytes, &len);
    room = text_field_room(bytes, len, delim, first);
    if (room < 0) {
      /* DG-1-18G-A's `whitespace` arm. BUCLE_IO_INVALID rather than
       * BUCLE_IO_FORMAT: the file is not the thing that is wrong. */
      o->status = BUCLE_IO_INVALID;
      return;
    }
    if (room > 0)
      (void)text_field_render(text_scratch(sc, room), bytes, len, delim, first);
    text_out_bytes(o, sc->data, room);
    return;
  }

  if (text_load(slot, elemClass, &dv, &iv, &isReal) != BUCLE_IO_OK) {
    o->status = BUCLE_IO_INVALID;
    return;
  }
  n = isReal ? bucle_rt_format_f64_prec(cell, sizeof cell, digits, dv)
             : bucle_rt_format_i64(cell, sizeof cell, iv);
  if (n < 0 || n >= (int)sizeof cell) { o->status = BUCLE_IO_INVALID; return; }
  text_out_bytes(o, cell, (int64_t)n);
}

static void text_out_sep(struct TextOut* o, int delim) {
  const char c = text_sep_char(delim);
  text_out_bytes(o, &c, 1);
}

/* LF, never CRLF, on every platform. The file is opened in binary mode -
 * DG-1-18-F pinned that for the container's sake - so the bytes written are
 * exactly these, which means the newline is this file's decision and it is made
 * once, here. LF keeps a written file byte-identical across hosts, which is what
 * a golden that reads it back can assert on. */
static void text_out_newline(struct TextOut* o) {
  const char c = '\n';
  text_out_bytes(o, &c, 1);
}

int64_t bucle_text_save(const char* path, int64_t delim, int64_t digits,
                        int64_t elemClass, int64_t elemSize, int64_t rank,
                        const int64_t* shape, void* values, int64_t count) {
  struct TextOut out;
  struct TextScratch sc;
  const unsigned char* base = (const unsigned char*)values;
  const int cls = (int)elemClass;
  const int dl = (int)delim;
  const int dg = text_clamp_digits(digits);

  if (!path || rank < 1 || rank > 2 || elemSize <= 0) return BUCLE_IO_INVALID;
  if (count > 0 && !values) return BUCLE_IO_INVALID;
  if (!text_delim_valid(delim)) return BUCLE_IO_INVALID;

  out.stream = bucle_rt_file_open(path, BUCLE_RT_FILE_MODE_TRUNCATE);
  if (!out.stream) return bucle_rt_io_category();
  out.buf = (char*)bucle_rt_alloc_checked(TEXT_BUFFER, "savetxt.buffer");
  out.len = 0;
  out.status = BUCLE_IO_OK;
  sc.data = 0;
  sc.cap = 0;

  if (rank == 1) {
    /* One value per line. A column is what a rank-1 dataset looks like in every
     * tool that reads one, and it is unambiguous under all three delimiters. */
    int64_t i = 0;
    for (; i < count && out.status == BUCLE_IO_OK; ++i) {
      text_out_cell(&out, cls, dg, dl, /*first=*/1, &sc, base + i * elemSize);
      text_out_newline(&out);
    }
  } else {
    const int64_t rows = shape ? shape[0] : 0;
    const int64_t cols = shape ? shape[1] : 0;
    int64_t r = 0;
    if (rows * cols != count) {
      bucle_rt_free(out.buf);
      bucle_rt_file_close(out.stream);
      return BUCLE_IO_INVALID;
    }
    for (; r < rows && out.status == BUCLE_IO_OK; ++r) {
      int64_t c = 0;
      for (; c < cols; ++c) {
        if (c > 0) text_out_sep(&out, dl);
        text_out_cell(&out, cls, dg, dl, /*first=*/c == 0, &sc,
                      base + (r * cols + c) * elemSize);
      }
      text_out_newline(&out);
    }
  }

  text_out_flush(&out);
  bucle_rt_free(out.buf);
  text_scratch_free(&sc);
  {
    const int closed = bucle_rt_file_close(out.stream);
    if (out.status == BUCLE_IO_OK && closed != 0)
      out.status = bucle_rt_io_category();
  }
  return out.status;
}

/* ── loadtxt ────────────────────────────────────────────────────────────────
 *
 * DG-1-18-K2's shape contract, and the whole of the asymmetry it settles: a
 * fixed extent is a guarantee of the destination's TYPE, so it is the contract
 * and a file that disagrees is refused; a heap collection's extents are an
 * initial size only, so it is resized to what the file holds.
 *
 * `reshape` is what says which: null is a fixed destination filled in place,
 * non-null is a heap one sized through its language's own thunk. That is exactly
 * how bucle_bud_load reads the same two pointers, so a language describes a
 * destination once for both formats.
 *
 * A FAILED LOAD LEAVES A FIXED DESTINATION AS IT FOUND IT: nothing is written
 * until the whole file has been scanned and every field proved a number. A heap
 * destination is resized before the fill, so a failure part way through leaves
 * it resized and partly written - the same contract bucle_bud_load's thunked arm
 * carries, for the same reason: the resize is the language's and cannot be
 * undone from here.
 */
int64_t bucle_text_load(const char* path, int64_t delim, const char* comment,
                        int64_t elemClass,
                        int64_t elemSize, int64_t rank, const int64_t* declared,
                        void* values, int64_t capacity, void* owner,
                        void* reshape) {
  struct TextFile file;
  struct TextScratch sc;
  BucleTextReshapeFn thunk = (BucleTextReshapeFn)reshape;
  const int cls = (int)elemClass;
  const int dl = (int)delim;
  const int textual = text_is_textual(cls);
  int64_t rows = 0;
  int64_t width = 0;
  int64_t total = 0;
  int rc = BUCLE_IO_OK;

  if (!path || rank < 1 || rank > 2 || elemSize <= 0) return BUCLE_IO_INVALID;
  if (!thunk && capacity > 0 && !values) return BUCLE_IO_INVALID;
  if (!text_delim_valid(delim)) return BUCLE_IO_INVALID;

  rc = text_slurp(path, &file);
  if (rc != BUCLE_IO_OK) return rc;
  sc.data = 0;
  sc.cap = 0;

  /* Pass one: the shape, with every field validated AS THE DESTINATION'S
   * ELEMENT CLASS before a single byte of the destination is touched. Not
   * merely "as a number": the destination is resized between the two passes, so
   * a field only the fill pass would reject would cost the resize before it was
   * rejected (BUCHAR/1-28). */
  {
    const char* p = file.data;
    const char* limit = file.data + file.size;
    while (p < limit) {
      const char* ls = 0;
      const char* le = 0;
      const char* next = text_next_line(p, limit, dl, &ls, &le);
      if (!text_line_skipped(ls, le, comment)) {
        int64_t w = 0;
        rc = textual
            ? text_row_cells(ls, le, dl, 0, 0, cls, elemSize, 0, 0,
                             TEXT_UNBOUNDED, &sc, &w)
            : text_line_width(ls, le, dl, cls, &w);
        if (rc != BUCLE_IO_OK) break;
        if (rows == 0) width = w;
        else if (rank == 2 && w != width) { rc = BUCLE_IO_FORMAT; break; }
        total += w;
        ++rows;
      }
      p = next;
    }
  }
  if (rc != BUCLE_IO_OK) {
    bucle_rt_free(file.data);
    text_scratch_free(&sc);
    return rc;
  }

  {
    int64_t shape[TEXT_MAX_RANK];
    unsigned char* base = (unsigned char*)values;
    int64_t room = capacity;

    if (rank == 1) {
      shape[0] = total;
    } else {
      shape[0] = rows;
      shape[1] = width;
    }

    if (!thunk) {
      /* Fixed extents bind. Rank 1 accepts the file's values in order whatever
       * its line structure, so only the total has to agree; rank 2 requires the
       * row and column counts themselves, because a 2x3 file and a 3x2 file hold
       * the same six numbers and are not the same matrix. */
      if (rank == 1) {
        if (declared && declared[0] > 0 && total != declared[0]) {
          bucle_rt_free(file.data);
          text_scratch_free(&sc);
          return BUCLE_IO_FORMAT;
        }
      } else if (declared && (declared[0] != rows || declared[1] != width)) {
        bucle_rt_free(file.data);
        text_scratch_free(&sc);
        return BUCLE_IO_FORMAT;
      }
      if (total > room) {
        bucle_rt_free(file.data);
        text_scratch_free(&sc);
        return BUCLE_IO_FORMAT;
      }
    } else {
      void* got = 0;
      void* i0 = 0;
      void* i1 = 0;
      if (thunk(owner, shape, rank, total, 0, 0, &got, &i0, &i1) != 0) {
        bucle_rt_free(file.data);
        text_scratch_free(&sc);
        return BUCLE_IO_FORMAT;
      }
      base = (unsigned char*)got;
      room = total;
      if (total > 0 && !base) {
        bucle_rt_free(file.data);
        text_scratch_free(&sc);
        return BUCLE_IO_FORMAT;
      }
    }

    /* Pass two: the fill. Every field has already been converted exactly as it
     * is converted here, so nothing in this pass can fail and the destination
     * is resized only when the fill is guaranteed. The status is still checked:
     * one scanner serves both passes, and a pass that cannot fail is a property
     * of that sharing rather than an assumption this loop makes. */
    {
      const char* p = file.data;
      const char* limit = file.data + file.size;
      int64_t at = 0;
      while (p < limit) {
        const char* ls = 0;
        const char* le = 0;
        const char* next = text_next_line(p, limit, dl, &ls, &le);
        if (!text_line_skipped(ls, le, comment)) {
          int64_t got = 0;
          rc = textual
              ? text_row_cells(ls, le, dl, 0, 0, cls, elemSize,
                               base + at * elemSize, 0, room - at, &sc, &got)
              : text_line_fill(ls, le, dl, cls, elemSize,
                               base + at * elemSize, room - at, &got);
          if (rc != BUCLE_IO_OK) break;
          at += got;
        }
        p = next;
      }
    }
  }

  bucle_rt_free(file.data);
  text_scratch_free(&sc);
  return rc;
}

/* ── the writer handle ──────────────────────────────────────────────────────
 *
 * Every byte of its state is here, in its own ARC payload (DG-1-18-D).
 */
/* A ROW IS STAGED SEPARATELY FROM THE OUTPUT BLOCK, and that is a correctness
 * requirement rather than a convenience.
 *
 * `endrow` is where a ragged row is refused, and it can only refuse a row that
 * is not yet in the file. Formatting cells straight into the output block makes
 * that impossible: by the time the width is known to be wrong the cells are
 * already buffered, a large enough row has already been flushed to disk, and
 * the rejected row is spliced into the middle of the next one. The file is then
 * corrupt in a way the sticky status does not describe - it says the CALL was
 * wrong, and the file was supposed to be intact.
 *
 * So cells accumulate in `row`, and `endrow` either appends the whole row to
 * the output block or drops it. The accumulator grows to the widest row ever
 * written and is reused, so a thousand-step loop allocates once.
 *
 * A consequence worth stating: `flush` writes complete rows only. A program
 * that flushes mid-row sees everything it has finished and nothing it has not,
 * which is the more useful half of the two behaviours anyway. */
struct BucleTextWriter {
  BucleRtFile* stream;
  char*        buf;
  int64_t      len;
  char*        row;     /* the row being built, not yet in the block */
  int64_t      rowLen;
  int64_t      rowCap;
  int64_t      rows;
  int64_t      cols;    /* latched by the first endrow; -1 before it */
  int64_t      cells;   /* cells in the row being built              */
  int32_t      status;
  int32_t      digits;
  int32_t      delim;
  /* DG-1-18G-A's refusal, carried from the cell that hit it to the endrow that
   * has to act on it. A cell entry point returns void - it is one column of a
   * row the program is still building - so the only honest place to drop the
   * row is where a ragged one is already dropped. */
  int32_t      rowBad;
};

static const BucleArcTypeDesc kBucleTextWriterDesc = {
  "textwriter",
  sizeof(struct BucleTextWriter),
  bucle_text_writer_arc_destructor,
  0, 0, 0
};

static uint32_t kBucleTextWriterTypeId = BUCLE_RT_ARC_UNREGISTERED;

void bucle_text_writer_init(void) {
  if (kBucleTextWriterTypeId != BUCLE_RT_ARC_UNREGISTERED) return;
  kBucleTextWriterTypeId = bucle_arc_register_type((void*)&kBucleTextWriterDesc);
}

static struct BucleTextWriter* text_writer_of(BucleTextWriter* w) {
  return (struct BucleTextWriter*)w;
}

/* The first failure wins and is never overwritten by a later one, which is what
 * makes a check-once loop honest: the category a program reads is the category
 * of the failure that actually broke it. */
static void text_writer_latch(struct BucleTextWriter* w, int category) {
  if (category != BUCLE_IO_OK && w->status == BUCLE_IO_OK)
    w->status = (int32_t)category;
}

static void text_writer_flush_buffer(struct BucleTextWriter* w) {
  if (!w->stream || w->len == 0) return;
  {
    const size_t moved = bucle_rt_file_write(w->stream, w->buf, (size_t)w->len);
    if ((int64_t)moved != w->len) text_writer_latch(w, bucle_rt_io_category());
  }
  w->len = 0;
}

/* Append to the OUTPUT BLOCK in block-sized chunks, flushing as it goes, so
 * every row length takes ONE path.
 *
 * BUCHAR/1-28 deleted the special case that used to sit here: an `n` larger
 * than the whole block was written straight through, bypassing the buffer. The
 * arm was correct and unreachable. `savetxt` appends one cell at a time, and
 * the writer handle's only caller is the row flush below, so reaching it needed
 * a row wider than 65 536 bytes - some 3 300 columns from one `append` loop -
 * which no source file in this repository can produce and none was written to.
 * A branch a test cannot reach is a branch nothing keeps honest.
 *
 * Chunking costs one loop and removes the case. The bytes on disk are
 * unchanged; only the number of `fwrite` calls differs, and a row wider than
 * the block stops being special. */
static void text_writer_bytes(struct BucleTextWriter* w, const char* src,
                              int64_t n) {
  if (!w->stream || !w->buf) return;
  while (n > 0) {
    int64_t room = TEXT_BUFFER - w->len;
    if (room == 0) {
      /* The block empties whether the write succeeded or latched a status, so
       * the loop always makes progress and a failed handle keeps accepting
       * cells with its sticky status - which is what `close` reports. */
      text_writer_flush_buffer(w);
      room = TEXT_BUFFER;
    }
    {
      const int64_t take = n < room ? n : room;
      bucle_rt_copy(w->buf + w->len, src, (size_t)take);
      w->len += take;
      src += take;
      n -= take;
    }
  }
}

/* Make room for `n` more bytes in the ROW accumulator, growing it by doubling,
 * and answer where they go. A text cell renders straight into the returned
 * space rather than into a scratch buffer it would then copy out of, which is
 * what keeps a long string field one copy rather than two. */
static char* text_writer_row_reserve(struct BucleTextWriter* w, int64_t n) {
  if (w->rowLen + n > w->rowCap) {
    int64_t cap = w->rowCap < 256 ? 256 : w->rowCap;
    while (cap < w->rowLen + n) cap *= 2;
    w->row = (char*)bucle_rt_realloc_checked(w->row, cap, 1,
                                             "textwriter.row");
    w->rowCap = cap;
  }
  return w->row + w->rowLen;
}

/* Append to the ROW accumulator, growing it by doubling. */
static void text_writer_row_bytes(struct BucleTextWriter* w, const char* src,
                                  int64_t n) {
  if (!w->stream) return;
  bucle_rt_copy(text_writer_row_reserve(w, n), src, (size_t)n);
  w->rowLen += n;
}

static void text_writer_sep(struct BucleTextWriter* w) {
  const char c = text_sep_char((int)w->delim);
  if (w->cells > 0) text_writer_row_bytes(w, &c, 1);
}

BucleTextWriter* bucle_text_writer_open(const char* path, int64_t delim,
                                        int64_t digits) {
  bucle_text_writer_init();
  /* RUNTIME-8's checked door, for bucle_file_open's reason: there is no handle
   * yet for an exhausted heap to become a status on, and this entry point
   * promises never to return null. */
  {
    struct BucleTextWriter* w = (struct BucleTextWriter*)
        bucle_arc_alloc_checked(kBucleTextWriterTypeId, "textwriter.open");
    w->stream = 0;
    w->buf = 0;
    w->len = 0;
    w->row = 0;
    w->rowLen = 0;
    w->rowCap = 0;
    w->rows = 0;
    w->cols = -1;
    w->cells = 0;
    w->status = BUCLE_IO_OK;
    w->digits = (int32_t)text_clamp_digits(digits);
    w->delim = (int32_t)delim;
    w->rowBad = 0;
    if (!text_delim_valid(delim)) {
      w->status = BUCLE_IO_INVALID;
      return (BucleTextWriter*)w;
    }

    w->stream = bucle_rt_file_open(path, BUCLE_RT_FILE_MODE_TRUNCATE);
    if (!w->stream) {
      const int why = bucle_rt_io_category();
      w->status = (int32_t)(why == BUCLE_IO_OK ? BUCLE_IO_NOT_FOUND : why);
      return (BucleTextWriter*)w;
    }
    w->buf = (char*)bucle_rt_alloc_checked(TEXT_BUFFER, "textwriter.buffer");
    return (BucleTextWriter*)w;
  }
}

/* One cell of the row being built.
 *
 * Two entry points rather than one taking a class code, because the caller is
 * generated code that already knows which of the two it holds. A row of mixed
 * integer and float cells is ordinary, and widening an integer to a double to
 * pass it here would print 3 as "3" only by accident of the format. */
void bucle_text_writer_cell_f64(BucleTextWriter* handle, double value) {
  struct BucleTextWriter* w = text_writer_of(handle);
  char cell[TEXT_CELL_MAX];
  int n = 0;
  if (!w || !w->stream) return;
  text_writer_sep(w);
  n = bucle_rt_format_f64_prec(cell, sizeof cell, w->digits, value);
  if (n < 0 || n >= (int)sizeof cell) {
    text_writer_latch(w, BUCLE_IO_INVALID);
    return;
  }
  text_writer_row_bytes(w, cell, (int64_t)n);
  ++w->cells;
}

/* One TEXT cell of the row being built (BUCHAR/1-18G).
 *
 * The bytes are a byte run and not a string object: `char`, `string[N]` and
 * `string` are three layouts at the call site and one field here, so the
 * lowering that holds the value supplies its bytes and this stays free of all
 * three. It is also what lets the `char` entry point below be two lines.
 *
 * A field the delimiter cannot spell - DG-1-18G-A's `whitespace` arm - latches
 * BUCLE_IO_INVALID and marks the row, which `endrow` then drops whole. Dropping
 * is what keeps the sticky status honest: it says the CALL was wrong, and a
 * half-written row in the file would make that a lie.
 */
void bucle_text_writer_cell_str(BucleTextWriter* handle, const char* bytes,
                                int64_t len) {
  struct BucleTextWriter* w = text_writer_of(handle);
  int64_t room = 0;
  if (!w || !w->stream) return;
  if (len < 0 || (len > 0 && !bytes)) {
    text_writer_latch(w, BUCLE_IO_INVALID);
    w->rowBad = 1;
    return;
  }
  room = text_field_room(bytes, len, (int)w->delim, w->cells == 0);
  if (room < 0) {
    text_writer_latch(w, BUCLE_IO_INVALID);
    w->rowBad = 1;
    return;
  }
  text_writer_sep(w);
  if (room > 0) {
    char* at = text_writer_row_reserve(w, room);
    (void)text_field_render(at, bytes, len, (int)w->delim, w->cells == 0);
    w->rowLen += room;
  }
  ++w->cells;
}

/* One `char` cell. The same rule over one byte, so a character holding the
 * delimiter is quoted exactly as a string holding it is. */
void bucle_text_writer_cell_char(BucleTextWriter* handle, int64_t value) {
  const char one = (char)(unsigned char)(value & 0xFF);
  bucle_text_writer_cell_str(handle, &one, 1);
}

void bucle_text_writer_cell_i64(BucleTextWriter* handle, int64_t value) {
  struct BucleTextWriter* w = text_writer_of(handle);
  char cell[TEXT_CELL_MAX];
  int n = 0;
  if (!w || !w->stream) return;
  text_writer_sep(w);
  n = bucle_rt_format_i64(cell, sizeof cell, value);
  if (n < 0 || n >= (int)sizeof cell) {
    text_writer_latch(w, BUCLE_IO_INVALID);
    return;
  }
  text_writer_row_bytes(w, cell, (int64_t)n);
  ++w->cells;
}

/* End the row, and the one place the column count is enforced.
 *
 * The first row LATCHES the width; a later row of a different width is
 * BUCLE_IO_INVALID rather than BUCLE_IO_FORMAT, and the distinction is the
 * campaign's own: the file is intact and the fault is in the CALL, so the
 * program is being told to fix its code rather than to go and look at the file. */
int64_t bucle_text_writer_endrow(BucleTextWriter* handle) {
  struct BucleTextWriter* w = text_writer_of(handle);
  if (!w) return BUCLE_IO_INVALID;
  if (!w->stream) {
    text_writer_latch(w, BUCLE_IO_CLOSED);
    return BUCLE_IO_CLOSED;
  }
  if (w->cells == 0) {
    text_writer_latch(w, BUCLE_IO_INVALID);
    return BUCLE_IO_INVALID;
  }
  /* A cell the delimiter could not spell (DG-1-18G-A). Dropped on the ragged
   * row's own path and for the same reason: the fault is in the call, so the
   * file is left holding exactly the rows that were accepted. */
  if (w->rowBad) {
    w->rowBad = 0;
    w->cells = 0;
    w->rowLen = 0;
    text_writer_latch(w, BUCLE_IO_INVALID);
    return BUCLE_IO_INVALID;
  }
  if (w->cols < 0) {
    w->cols = w->cells;
  } else if (w->cells != w->cols) {
    /* DROPPED, not written. The file keeps exactly the rows that were accepted
     * at the latched width, which is what makes BUCLE_IO_INVALID an honest
     * report: the fault is in the call and the file is intact. */
    w->cells = 0;
    w->rowLen = 0;
    text_writer_latch(w, BUCLE_IO_INVALID);
    return BUCLE_IO_INVALID;
  }
  {
    const char nl = '\n';
    text_writer_row_bytes(w, &nl, 1);
  }
  text_writer_bytes(w, w->row, w->rowLen);
  w->rowLen = 0;
  w->cells = 0;
  ++w->rows;
  return (int64_t)w->status;
}

int64_t bucle_text_writer_count(BucleTextWriter* handle) {
  struct BucleTextWriter* w = text_writer_of(handle);
  return w ? w->rows : 0;
}

int64_t bucle_text_writer_status(BucleTextWriter* handle) {
  struct BucleTextWriter* w = text_writer_of(handle);
  return w ? (int64_t)w->status : BUCLE_IO_INVALID;
}

void bucle_text_writer_clear_status(BucleTextWriter* handle) {
  struct BucleTextWriter* w = text_writer_of(handle);
  if (w) w->status = BUCLE_IO_OK;
}

int64_t bucle_text_writer_flush(BucleTextWriter* handle) {
  struct BucleTextWriter* w = text_writer_of(handle);
  if (!w) return BUCLE_IO_INVALID;
  if (!w->stream) {
    text_writer_latch(w, BUCLE_IO_CLOSED);
    return BUCLE_IO_CLOSED;
  }
  text_writer_flush_buffer(w);
  if (bucle_rt_file_flush(w->stream) != 0)
    text_writer_latch(w, bucle_rt_io_category());
  return (int64_t)w->status;
}

/* Idempotent, and the status survives it. A second close answers
 * BUCLE_IO_CLOSED without touching anything, which is what makes the destructor
 * safe on a handle the program already closed. */
int64_t bucle_text_writer_close(BucleTextWriter* handle) {
  struct BucleTextWriter* w = text_writer_of(handle);
  if (!w) return BUCLE_IO_INVALID;
  if (!w->stream) return BUCLE_IO_CLOSED;
  /* An unterminated final row is finished rather than discarded: the cells are
   * already in the buffer, and dropping them would lose data the program
   * believes it wrote. It is still a fault in the call, so endrow latches. */
  if (w->cells > 0) (void)bucle_text_writer_endrow(handle);
  text_writer_flush_buffer(w);
  if (bucle_rt_file_close(w->stream) != 0)
    text_writer_latch(w, bucle_rt_io_category());
  w->stream = 0;
  if (w->buf) {
    bucle_rt_free(w->buf);
    w->buf = 0;
  }
  if (w->row) {
    bucle_rt_free(w->row);
    w->row = 0;
    w->rowCap = 0;
    w->rowLen = 0;
  }
  return (int64_t)w->status;
}

/* The BucleArcTypeDesc::destructor slot. A handle the program never closed is
 * closed here, and what closing reported is discarded because there is nobody
 * left to tell - the same asymmetry bucle_file_arc_destructor documents, and the
 * same argument for calling close() explicitly. */
void bucle_text_writer_arc_destructor(void* payload) {
  struct BucleTextWriter* w = (struct BucleTextWriter*)payload;
  if (!w) return;
  if (w->stream) (void)bucle_text_writer_close((BucleTextWriter*)w);
  if (w->buf) {
    bucle_rt_free(w->buf);
    w->buf = 0;
  }
  if (w->row) {
    bucle_rt_free(w->row);
    w->row = 0;
    w->rowCap = 0;
    w->rowLen = 0;
  }
}

/* ── the reader handle ──────────────────────────────────────────────────────
 *
 * Streams, and that is the whole reason it exists beside `loadtxt`: a file too
 * large to hold in memory is read one row at a time here. The window is refilled
 * from the stream and a line that straddles a refill is joined in `line`, which
 * grows only when a line is longer than any seen before.
 *
 * It has NO `count`. `binreader` answers that from the footer index 1-18C
 * writes; a text file has no index, so counting rows would mean a full pre-scan
 * - exactly the work a streaming reader exists to avoid. `index` and `eof`
 * answer what a loop actually asks.
 */
struct BucleTextReader {
  BucleRtFile* stream;
  char*        buf;      /* the refill window                        */
  int64_t      len;      /* bytes live in buf                        */
  int64_t      at;       /* read cursor within buf                   */
  char*        line;     /* the accumulator one row is assembled in  */
  int64_t      lineCap;
  int64_t      lineLen;  /* its live length, which bounds every scanner */
  int64_t      index;    /* rows delivered                           */
  /* The decode buffer one field shape needs - see struct TextScratch. It lives
   * on the handle rather than in the row call so a loop over a quote-heavy file
   * grows it once instead of once per row. */
  struct TextScratch cell;
  int32_t      status;
  int32_t      delim;
  int32_t      eof;
  int32_t      reserved;
  /* BUCHAR/1-95: the comment prefix, NUL terminated, held inline so the
   * handle owns it outright and nothing the caller holds must outlive it. */
  char         comment[TEXT_COMMENT_MAX + 1];
};

static const BucleArcTypeDesc kBucleTextReaderDesc = {
  "textreader",
  sizeof(struct BucleTextReader),
  bucle_text_reader_arc_destructor,
  0, 0, 0
};

static uint32_t kBucleTextReaderTypeId = BUCLE_RT_ARC_UNREGISTERED;

void bucle_text_reader_init(void) {
  if (kBucleTextReaderTypeId != BUCLE_RT_ARC_UNREGISTERED) return;
  kBucleTextReaderTypeId = bucle_arc_register_type((void*)&kBucleTextReaderDesc);
}

static struct BucleTextReader* text_reader_of(BucleTextReader* r) {
  return (struct BucleTextReader*)r;
}

static void text_reader_latch(struct BucleTextReader* r, int category) {
  if (category != BUCLE_IO_OK && r->status == BUCLE_IO_OK)
    r->status = (int32_t)category;
}

/* Grow the line accumulator to hold `need` bytes plus a terminator. Doubling, so
 * assembling a long line costs a logarithmic number of reallocations rather than
 * one per refill. */
static void text_reader_reserve(struct BucleTextReader* r, int64_t need) {
  int64_t cap = r->lineCap;
  if (need + 1 <= cap) return;
  if (cap < 256) cap = 256;
  while (cap < need + 1) cap *= 2;
  r->line = (char*)bucle_rt_realloc_checked(r->line, cap, 1, "textreader.line");
  r->lineCap = cap;
}

/* Refill the window. Returns 0 at end of file. */
static int text_reader_refill(struct BucleTextReader* r) {
  if (!r->stream || r->eof) return 0;
  r->len = (int64_t)bucle_rt_file_read(r->stream, r->buf, TEXT_BUFFER);
  r->at = 0;
  if (r->len <= 0) {
    r->len = 0;
    if (bucle_rt_file_error(r->stream))
      text_reader_latch(r, bucle_rt_io_category());
    r->eof = 1;
    return 0;
  }
  return 1;
}

/* Assemble the next LOGICAL line into `r->line`, NUL-terminated, without its
 * terminator and without a trailing CR. Returns 0 when there is no next line.
 *
 * Logical rather than physical since BUCHAR/1-18G: DG-1-18G-A admits a newline
 * inside a quoted field, so a row may span several physical lines and the outer
 * loop keeps joining while the line so far ends inside an open quote. An
 * embedded terminator normalises to LF whichever it was in the file, which is
 * the same decision the writer makes in the other direction - a written file is
 * byte-identical across hosts, so a round trip has to agree on one spelling.
 *
 * End of file inside an open quote joins nothing and leaves the quote open, and
 * the field scanner reports it as BUCLE_IO_FORMAT. That is the right end for
 * it: a truncated file is the file disagreeing with its own format. */
static int text_reader_line(struct BucleTextReader* r) {
  int64_t n = 0;
  int any = 0;
  for (;;) {
    int progressed = 0;
    for (;;) {
      if (r->at >= r->len && !text_reader_refill(r)) break;
      any = 1;
      progressed = 1;
      {
        int64_t i = r->at;
        while (i < r->len && r->buf[i] != '\n') ++i;
        {
          const int64_t chunk = i - r->at;
          if (chunk > 0) {
            text_reader_reserve(r, n + chunk);
            bucle_rt_copy(r->line + n, r->buf + r->at, (size_t)chunk);
            n += chunk;
          }
          r->at = i;
        }
        if (r->at < r->len) { ++r->at; break; }   /* consumed the newline */
      }
    }
    if (!progressed) {                            /* end of file */
      if (n > 0 && r->line[n - 1] == '\r') --n;
      break;
    }
    if (!text_line_open_quote(r->line, r->line + n, (int)r->delim)) {
      if (n > 0 && r->line[n - 1] == '\r') --n;
      break;
    }
    /* The field continues, so this physical terminator is CONTENT and its bytes
     * are kept as the file spelled them - a CR before the LF included. loadtxt
     * parses the same field where it lies and cannot normalise it either, and
     * two readers of one format that disagree about a byte would be worse than
     * either choice. A file this writer produced carries LF alone, so a round
     * trip through either is exact. */
    text_reader_reserve(r, n + 1);
    r->line[n++] = '\n';
  }
  if (!any && n == 0) return 0;
  /* Terminated as well as measured. The LENGTH is what bounds every scanner -
   * they take a limit rather than a terminator - but a NUL past the last byte
   * still matters: it keeps the CRT scanner from reading on into whatever the
   * accumulator held before, which for a shorter line is the tail of an
   * earlier one. */
  text_reader_reserve(r, n);
  r->line[n] = '\0';
  r->lineLen = n;
  return 1;
}

BucleTextReader* bucle_text_reader_open(const char* path, int64_t delim,
                                        const char* comment) {
  bucle_text_reader_init();
  {
    struct BucleTextReader* r = (struct BucleTextReader*)
        bucle_arc_alloc_checked(kBucleTextReaderTypeId, "textreader.open");
    r->stream = 0;
    r->buf = 0;
    r->len = 0;
    r->at = 0;
    r->line = 0;
    r->lineCap = 0;
    r->lineLen = 0;
    r->index = 0;
    r->cell.data = 0;
    r->cell.cap = 0;
    r->status = BUCLE_IO_OK;
    r->delim = (int32_t)delim;
    r->eof = 0;
    r->reserved = 0;
    r->comment[0] = '#';
    r->comment[1] = '\0';
    if (comment && comment[0]) {
      int i = 0;
      for (i = 0; i < TEXT_COMMENT_MAX && comment[i]; ++i)
        r->comment[i] = comment[i];
      r->comment[i] = '\0';
    }
    if (!text_delim_valid(delim)) {
      r->status = BUCLE_IO_INVALID;
      r->eof = 1;
      return (BucleTextReader*)r;
    }

    r->stream = bucle_rt_file_open(path, BUCLE_RT_FILE_MODE_READ);
    if (!r->stream) {
      const int why = bucle_rt_io_category();
      r->status = (int32_t)(why == BUCLE_IO_OK ? BUCLE_IO_NOT_FOUND : why);
      r->eof = 1;
      return (BucleTextReader*)r;
    }
    r->buf = (char*)bucle_rt_alloc_checked(TEXT_BUFFER, "textreader.buffer");
    return (BucleTextReader*)r;
  }
}

/* One row into a rank-1 destination.
 *
 * Returns 1 when a row was delivered and 0 when there was not another one, which
 * is why the surface spells it `bool` rather than `io_status`: "there was
 * another row" is not a failure, and the failure - if any - is on `status`,
 * which is what a loop checks after it ends.
 *
 * The destination follows DG-1-18-K2 exactly as loadtxt's does: `reshape` null
 * is a fixed destination whose extent is the contract, non-null is a heap one
 * resized to the row's width. */
int64_t bucle_text_reader_next(BucleTextReader* handle, int64_t elemClass,
                               int64_t elemSize, int64_t declared, void* values,
                               int64_t capacity, void* owner, void* reshape) {
  struct BucleTextReader* r = text_reader_of(handle);
  BucleTextReshapeFn thunk = (BucleTextReshapeFn)reshape;
  if (!r) return 0;
  if (!r->stream) {
    text_reader_latch(r, BUCLE_IO_CLOSED);
    return 0;
  }
  if (elemSize <= 0) {
    text_reader_latch(r, BUCLE_IO_INVALID);
    return 0;
  }

  for (;;) {
    if (!text_reader_line(r)) return 0;
    if (!text_line_skipped(r->line, r->line + r->lineLen, r->comment)) break;
  }

  {
    /* BUCHAR/1-18G: a row of character values takes the mixed-row driver with
     * no column table, which is what "homogeneous" means to it. Numbers keep
     * the driver whose accepted set every existing golden asserts. */
    const int textual = text_is_textual((int)elemClass);
    int64_t width = 0;
    const int rc = textual
        ? text_row_cells(r->line, r->line + r->lineLen, (int)r->delim, 0, 0,
                         (int)elemClass, elemSize, 0, 0, TEXT_UNBOUNDED,
                         &r->cell, &width)
        : text_line_width(r->line, r->line + r->lineLen,
                          (int)r->delim, (int)elemClass, &width);
    unsigned char* base = (unsigned char*)values;
    int64_t room = capacity;
    if (rc != BUCLE_IO_OK) {
      text_reader_latch(r, rc);
      return 0;
    }

    if (!thunk) {
      if (declared > 0 && width != declared) {
        text_reader_latch(r, BUCLE_IO_FORMAT);
        return 0;
      }
      if (width > room) {
        text_reader_latch(r, BUCLE_IO_FORMAT);
        return 0;
      }
    } else {
      int64_t shape[TEXT_MAX_RANK];
      void* got = 0;
      void* i0 = 0;
      void* i1 = 0;
      shape[0] = width;
      if (thunk(owner, shape, 1, width, 0, 0, &got, &i0, &i1) != 0) {
        text_reader_latch(r, BUCLE_IO_FORMAT);
        return 0;
      }
      base = (unsigned char*)got;
      room = width;
      if (width > 0 && !base) {
        text_reader_latch(r, BUCLE_IO_FORMAT);
        return 0;
      }
    }

    /* The row is RESHAPED between the two calls, which is why the shape call
     * above validates every cell as this element class rather than as a double
     * (BUCHAR/1-28). A row whose values do not fit the destination's element
     * class is refused with the destination still holding the previous row. */
    {
      int64_t produced = 0;
      const int fill = textual
          ? text_row_cells(r->line, r->line + r->lineLen, (int)r->delim, 0, 0,
                           (int)elemClass, elemSize, base, 0, room, &r->cell,
                           &produced)
          : text_line_fill(r->line, r->line + r->lineLen,
                           (int)r->delim, (int)elemClass, elemSize,
                           base, room, &produced);
      if (fill != BUCLE_IO_OK) {
        text_reader_latch(r, fill);
        return 0;
      }
    }
  }

  ++r->index;
  return 1;
}

/* One row into a destination whose columns each have their own type
 * (DG-1-18G-B).
 *
 * `columns` is an array of `ncols` {class, width} pairs and `slots` the address
 * of each column in order, both built by the compiler from the destination's
 * own layout. The runtime learns a row shape from them and never a record: what
 * arrives is the same neutral vocabulary the rank-1 path takes, one entry per
 * column instead of one for all of them, so nothing here knows what a record is
 * and LA1 holds. Addresses rather than offsets because a layout has one author
 * and it is the backend - see text_row_cells.
 *
 * The COLUMN COUNT IS THE CONTRACT, exactly as a fixed array's extent is on the
 * rank-1 path (DG-1-18-K2): a line with more or fewer fields is BUCLE_IO_FORMAT
 * and the destination is untouched. Two passes for that reason - the row is
 * proved convertible before a byte of it moves, which matters more here than on
 * the rank-1 path because a string column releases the reference it overwrites
 * and a half-filled record could not be put back.
 *
 * Returns 1 when a row was delivered and 0 when there was not another one, the
 * same bool-not-status shape `bucle_text_reader_next` carries. */
int64_t bucle_text_reader_row(BucleTextReader* handle, void* columns,
                              int64_t ncols, void* slots) {
  struct BucleTextReader* r = text_reader_of(handle);
  const BucleTextColumn* cols = (const BucleTextColumn*)columns;
  void* const* at = (void* const*)slots;
  if (!r) return 0;
  if (!r->stream) {
    text_reader_latch(r, BUCLE_IO_CLOSED);
    return 0;
  }
  if (ncols <= 0 || !cols || !at) {
    text_reader_latch(r, BUCLE_IO_INVALID);
    return 0;
  }

  for (;;) {
    if (!text_reader_line(r)) return 0;
    if (!text_line_skipped(r->line, r->line + r->lineLen, r->comment)) break;
  }

  {
    int64_t produced = 0;
    int rc = text_row_cells(r->line, r->line + r->lineLen, (int)r->delim,
                            cols, ncols, 0, 0, 0, 0, 0, &r->cell, &produced);
    if (rc != BUCLE_IO_OK) {
      text_reader_latch(r, rc);
      return 0;
    }
    rc = text_row_cells(r->line, r->line + r->lineLen, (int)r->delim,
                        cols, ncols, 0, 0, 0, at, 0, &r->cell, &produced);
    if (rc != BUCLE_IO_OK) {
      /* Unreachable while the pass above proves every column: it is kept
       * because "cannot fail" is a property of the two drivers agreeing, not an
       * assumption this call is entitled to make. */
      text_reader_latch(r, rc);
      return 0;
    }
  }

  ++r->index;
  return 1;
}

int64_t bucle_text_reader_index(BucleTextReader* handle) {
  struct BucleTextReader* r = text_reader_of(handle);
  return r ? r->index : 0;
}

int64_t bucle_text_reader_eof(BucleTextReader* handle) {
  struct BucleTextReader* r = text_reader_of(handle);
  if (!r) return 1;
  return (r->eof && r->at >= r->len) ? 1 : 0;
}

int64_t bucle_text_reader_status(BucleTextReader* handle) {
  struct BucleTextReader* r = text_reader_of(handle);
  return r ? (int64_t)r->status : BUCLE_IO_INVALID;
}

void bucle_text_reader_clear_status(BucleTextReader* handle) {
  struct BucleTextReader* r = text_reader_of(handle);
  if (r) r->status = BUCLE_IO_OK;
}

int64_t bucle_text_reader_close(BucleTextReader* handle) {
  struct BucleTextReader* r = text_reader_of(handle);
  if (!r) return BUCLE_IO_INVALID;
  if (!r->stream) return BUCLE_IO_CLOSED;
  if (bucle_rt_file_close(r->stream) != 0)
    text_reader_latch(r, bucle_rt_io_category());
  r->stream = 0;
  if (r->buf) {
    bucle_rt_free(r->buf);
    r->buf = 0;
  }
  if (r->line) {
    bucle_rt_free(r->line);
    r->line = 0;
    r->lineCap = 0;
    r->lineLen = 0;
  }
  text_scratch_free(&r->cell);
  return (int64_t)r->status;
}

void bucle_text_reader_arc_destructor(void* payload) {
  struct BucleTextReader* r = (struct BucleTextReader*)payload;
  if (!r) return;
  if (r->stream) (void)bucle_text_reader_close((BucleTextReader*)r);
  if (r->buf) {
    bucle_rt_free(r->buf);
    r->buf = 0;
  }
  if (r->line) {
    bucle_rt_free(r->line);
    r->line = 0;
    r->lineCap = 0;
    r->lineLen = 0;
  }
  text_scratch_free(&r->cell);
}
