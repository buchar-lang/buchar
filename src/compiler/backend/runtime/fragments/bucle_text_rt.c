/* =============================================
 * File: src\compiler\backend\runtime\fragments\bucle_text_rt.c
 * =============================================
 * This file is part of the Buchar and Bucle Project (c) 1995-2026 North Bohemian Computing Factory
 * BUCLE's Unified Chassis for Language Engineering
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
#include "bucle_rt_abi.h"

/* ── the element vocabulary ─────────────────────────────────────────────────
 *
 * The scalar half of the `.bud` node codes, restated here because the compiler
 * describes a text value through the same `buchar_bud_describe_value` that
 * describes a binary one, so the code that arrives is that table's.
 *
 * HAND-SYNC OBLIGATION, and it is a narrow one: these nine values are pinned by
 * docs/references/architecture/bud_format_reference.md and by bucle_bud_rt.c's
 * copy, and none of them may ever be renumbered. Restating them is preferable
 * to a shared header only because there are nine of them and a header between
 * two fragments would be a fourth thing to keep in step.
 *
 * DG-1-18-K1's refusal set is why the other codes are absent rather than
 * unimplemented: `complex`, `bool`, `char` and every string and composite need
 * a spelling decision that is a format design, so the semantic layer refuses
 * them with a located diagnostic and nothing reaches here to be refused twice.
 * The default arms below are a backstop against a compiler defect, not a
 * surface. */
#define TEXT_I8   0x01
#define TEXT_I16  0x02
#define TEXT_I32  0x03
#define TEXT_I64  0x04
#define TEXT_U8   0x05
#define TEXT_U16  0x06
#define TEXT_U32  0x07
#define TEXT_U64  0x08
#define TEXT_F64  0x11

/* The delimiter vocabulary (DG-1-18-K4), in the ordinal order the BUCHAR
 * semantic layer folds its validated literal to. One table, one validation: the
 * words themselves appear only in json_hooks.cpp and never here. */
#define TEXT_WS   0
#define TEXT_CSV  1
#define TEXT_TSV  2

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
    const char want = (delim == TEXT_CSV) ? ',' : '\t';
    p = text_skip_pad(p, limit, delim);
    if (p < limit && *p == want) {
      *sawSep = 1;
      ++p;
      p = text_skip_pad(p, limit, delim);
    }
    return p;
  }
}

/* Is this a line the reader passes over entirely?
 *
 * Blank and comment lines, and the permissiveness is on purpose: the file may
 * have been written by something else. A `#` comment is what numpy's savetxt
 * writes its header as, so accepting one is what makes a file produced by the
 * tool a physicist already uses readable here without editing it. The writer
 * below emits neither. */
static int text_line_skipped(const char* line, const char* limit) {
  const char* p = text_skip_blanks(line, limit);
  return p >= limit || *p == '#';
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
static const char* text_next_line(const char* p, const char* limit,
                                  const char** lineStart,
                                  const char** lineEnd) {
  const char* start = p;
  while (p < limit && *p != '\n') ++p;
  {
    const char* stop = p;
    if (stop > start && stop[-1] == '\r') --stop;
    *lineStart = start;
    *lineEnd = stop;
  }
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

static void text_out_bytes(struct TextOut* o, const char* src, int64_t n) {
  if (o->status != BUCLE_IO_OK) return;
  if (o->len + n > TEXT_BUFFER) text_out_flush(o);
  if (o->status != BUCLE_IO_OK) return;
  bucle_rt_copy(o->buf + o->len, src, (size_t)n);
  o->len += n;
}

static int text_clamp_digits(int64_t digits) {
  if (digits < TEXT_DIGITS_MIN) return TEXT_DIGITS_MAX;   /* 0 = unspecified */
  if (digits > TEXT_DIGITS_MAX) return TEXT_DIGITS_MAX;
  return (int)digits;
}

/* One cell, formatted at the caller's digit count. The `%.*g` door is what makes
 * seventeen digits a value rather than a second format string, and seventeen is
 * what makes a savetxt/loadtxt pair an exact round trip (DG-1-18-K3). */
static void text_out_cell(struct TextOut* o, int elemClass, int digits,
                          const void* slot) {
  char cell[TEXT_CELL_MAX];
  double dv = 0.0;
  int64_t iv = 0;
  int isReal = 0;
  int n = 0;
  if (o->status != BUCLE_IO_OK) return;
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
  const char c = (delim == TEXT_CSV) ? ',' : (delim == TEXT_TSV) ? '\t' : ' ';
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
  const unsigned char* base = (const unsigned char*)values;
  const int cls = (int)elemClass;
  const int dl = (int)delim;
  const int dg = text_clamp_digits(digits);

  if (!path || rank < 1 || rank > 2 || elemSize <= 0) return BUCLE_IO_INVALID;
  if (count > 0 && !values) return BUCLE_IO_INVALID;

  out.stream = bucle_rt_file_open(path, BUCLE_RT_FILE_MODE_TRUNCATE);
  if (!out.stream) return bucle_rt_io_category();
  out.buf = (char*)bucle_rt_alloc_checked(TEXT_BUFFER, "savetxt.buffer");
  out.len = 0;
  out.status = BUCLE_IO_OK;

  if (rank == 1) {
    /* One value per line. A column is what a rank-1 dataset looks like in every
     * tool that reads one, and it is unambiguous under all three delimiters. */
    int64_t i = 0;
    for (; i < count && out.status == BUCLE_IO_OK; ++i) {
      text_out_cell(&out, cls, dg, base + i * elemSize);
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
        text_out_cell(&out, cls, dg, base + (r * cols + c) * elemSize);
      }
      text_out_newline(&out);
    }
  }

  text_out_flush(&out);
  bucle_rt_free(out.buf);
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
int64_t bucle_text_load(const char* path, int64_t delim, int64_t elemClass,
                        int64_t elemSize, int64_t rank, const int64_t* declared,
                        void* values, int64_t capacity, void* owner,
                        void* reshape) {
  struct TextFile file;
  BucleTextReshapeFn thunk = (BucleTextReshapeFn)reshape;
  const int cls = (int)elemClass;
  const int dl = (int)delim;
  int64_t rows = 0;
  int64_t width = 0;
  int64_t total = 0;
  int rc = BUCLE_IO_OK;

  if (!path || rank < 1 || rank > 2 || elemSize <= 0) return BUCLE_IO_INVALID;
  if (!thunk && capacity > 0 && !values) return BUCLE_IO_INVALID;

  rc = text_slurp(path, &file);
  if (rc != BUCLE_IO_OK) return rc;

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
      const char* next = text_next_line(p, limit, &ls, &le);
      if (!text_line_skipped(ls, le)) {
        int64_t w = 0;
        rc = text_line_width(ls, le, dl, cls, &w);
        if (rc != BUCLE_IO_OK) break;
        if (rows == 0) width = w;
        else if (rank == 2 && w != width) { rc = BUCLE_IO_FORMAT; break; }
        total += w;
        ++rows;
      }
      p = next;
    }
  }
  if (rc != BUCLE_IO_OK) { bucle_rt_free(file.data); return rc; }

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
          return BUCLE_IO_FORMAT;
        }
      } else if (declared && (declared[0] != rows || declared[1] != width)) {
        bucle_rt_free(file.data);
        return BUCLE_IO_FORMAT;
      }
      if (total > room) { bucle_rt_free(file.data); return BUCLE_IO_FORMAT; }
    } else {
      void* got = 0;
      void* i0 = 0;
      void* i1 = 0;
      if (thunk(owner, shape, rank, total, 0, 0, &got, &i0, &i1) != 0) {
        bucle_rt_free(file.data);
        return BUCLE_IO_FORMAT;
      }
      base = (unsigned char*)got;
      room = total;
      if (total > 0 && !base) { bucle_rt_free(file.data); return BUCLE_IO_FORMAT; }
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
        const char* next = text_next_line(p, limit, &ls, &le);
        if (!text_line_skipped(ls, le)) {
          int64_t got = 0;
          rc = text_line_fill(ls, le, dl, cls, elemSize, base + at * elemSize,
                              room - at, &got);
          if (rc != BUCLE_IO_OK) break;
          at += got;
        }
        p = next;
      }
    }
  }

  bucle_rt_free(file.data);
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
  int32_t      reserved;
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

/* Append to the ROW accumulator, growing it by doubling. */
static void text_writer_row_bytes(struct BucleTextWriter* w, const char* src,
                                  int64_t n) {
  if (!w->stream) return;
  if (w->rowLen + n > w->rowCap) {
    int64_t cap = w->rowCap < 256 ? 256 : w->rowCap;
    while (cap < w->rowLen + n) cap *= 2;
    w->row = (char*)bucle_rt_realloc_checked(w->row, cap, 1,
                                             "textwriter.row");
    w->rowCap = cap;
  }
  bucle_rt_copy(w->row + w->rowLen, src, (size_t)n);
  w->rowLen += n;
}

static void text_writer_sep(struct BucleTextWriter* w) {
  const char c = (w->delim == TEXT_CSV) ? ',' : (w->delim == TEXT_TSV) ? '\t' : ' ';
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
    w->reserved = 0;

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
  int32_t      status;
  int32_t      delim;
  int32_t      eof;
  int32_t      reserved;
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

/* Assemble the next physical line into `r->line`, NUL-terminated, without its
 * terminator and without a trailing CR. Returns 0 when there is no next line. */
static int text_reader_line(struct BucleTextReader* r) {
  int64_t n = 0;
  int any = 0;
  for (;;) {
    if (r->at >= r->len && !text_reader_refill(r)) break;
    any = 1;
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
  if (!any && n == 0) return 0;
  if (n > 0 && r->line[n - 1] == '\r') --n;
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

BucleTextReader* bucle_text_reader_open(const char* path, int64_t delim) {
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
    r->status = BUCLE_IO_OK;
    r->delim = (int32_t)delim;
    r->eof = 0;
    r->reserved = 0;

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
    if (!text_line_skipped(r->line, r->line + r->lineLen)) break;
  }

  {
    int64_t width = 0;
    const int rc = text_line_width(r->line, r->line + r->lineLen,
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
      const int fill = text_line_fill(r->line, r->line + r->lineLen,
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
}
