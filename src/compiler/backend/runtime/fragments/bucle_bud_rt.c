/* =============================================
 * File: src\compiler\backend\runtime\fragments\bucle_bud_rt.c
 * =============================================
 * This file is part of the Buchar and Bucle Project (c) 1995-2026 North Bohemian Computing Factory
 * BUCLE's Unified Chassis for Language Engineering
 *
 * BUCHAR/1-18B - the `.bud` portable binary container, as a BUCLE-owned runtime
 * fragment.
 *
 * The bytes are specified by docs/references/architecture/bud_format_reference.md,
 * which is the canonical authority: a disagreement between this file and that
 * document is a defect HERE. The document was written and approved before a line
 * of this file existed, for the reason it states - a format version bump after
 * files exist is the one thing a scientific format may not casually do.
 *
 * WHY IT IS BUCLE'S, AND WHY IT IS A SECOND FRAGMENT (DG-1-18-I, DG-RT-B).
 * Framing a record, checksumming it and refusing a forward version contain no
 * language decision, exactly as opening a file does not - so PASCALLI and BUBAS
 * acquire `.bud` later by adding a surface, and a BUCHAR-written file is
 * readable by any BUCLE language whose types match structurally.
 *
 * It is separate from bucle_io_rt.c because a fragment cluster is linked whole:
 * a program that only writes raw bytes should carry no CRC table and no
 * descriptor comparison, and a program that only snapshots an array should carry
 * no text scanner when 1-18D arrives. The cut is the one W4 named.
 *
 * WHAT IT KNOWS ABOUT A LANGUAGE: nothing. It is handed a base pointer, a rank,
 * an extent vector, an element width and two neutral codes, all assembled at the
 * call site by whichever language owns the collection. It never declares a
 * language collection struct, and it never learns a language's spelling for a
 * type. The reverse direction is a callback for the same reason: reconstructing
 * a value with dynamic extents means resizing a collection, which is the
 * language's operation, so the reader asks for it through a thunk rather than
 * reaching into a layout it must not know.
 *
 * WHAT IT DELIBERATELY IS NOT. It holds no process-wide mutable state
 * (DG-1-18-D). The snapshot pair holds no state at all: each entry point opens,
 * transfers and closes within the call, and allocates nothing. BUCHAR/1-18C's
 * record streams do hold state and do allocate, and both stay inside DG-1-18-D:
 * every byte of a stream's state - its FILE*, its schema, its record count, its
 * sticky status, its footer index - lives in that handle's own ARC payload and
 * is reachable only through it. There is still no open-handle table, no buffer
 * pool and no cached error slot anywhere in this file.
 *
 * The one allocation is the footer index of a stream whose records are not all
 * the same size, and it takes a checked door from bucle_rt_alloc.h. That is not
 * a breach of DG-1-18-C3, which is about I/O failures: a program that cannot
 * allocate eight more bytes after writing a record to disk is out of memory in
 * RUNTIME-8's sense, and the trapping door with a named site is this
 * repository's settled answer to that. bucle_file_open already makes exactly
 * this call for exactly this reason.
 *
 * It names no CRT function: every one of them is a door in bucle_rt_platform.h,
 * which is also where binary mode and the 64-bit seek are pinned.
 *
 * THE ERROR MODEL (DG-1-18-C). No failure here terminates a program. Every one
 * returns a BUCLE_IO_* category, and a structural failure returns
 * BUCLE_IO_FORMAT specifically: the file was reached and read, and what it
 * contains is not what it claims. That is a different instruction to the
 * programmer than BUCLE_IO_INVALID, which says the CALL was wrong - one sends
 * you to the code and the other to the file.
 */

#include "bucle_rt_platform.h"
#include "bucle_rt_arc.h"
#include "bucle_rt_alloc.h"
#include "bucle_rt_abi.h"

/* ── format constants ───────────────────────────────────────────────────────
 *
 * HAND-SYNC OBLIGATION, and it runs three ways: this block, the format
 * reference, and the code table in the language lowering that selects them
 * (languages/buchar/lowering/src/lower_ops.cpp). Nothing generates one from
 * another. Appending a code is safe; reusing one silently reinterprets every
 * file ever written with it, which is why the reference states that a code is
 * never reused for a different meaning. */

#define BUD_HEADER_BYTES    64
#define BUD_FRAME_PROLOGUE  20
#define BUD_FRAME_EPILOGUE  8

#define BUD_VERSION_MAJOR   1
#define BUD_VERSION_MINOR   0

#define BUD_FLAG_COUNT_VALID   0x00000001u
#define BUD_FLAG_FIXED_RECORDS 0x00000002u
#define BUD_FLAG_FOOTER_INDEX  0x00000004u
#define BUD_FLAG_SHARED_LEAVES 0x00000008u
#define BUD_FLAGS_KNOWN                                                        \
  (BUD_FLAG_COUNT_VALID | BUD_FLAG_FIXED_RECORDS | BUD_FLAG_FOOTER_INDEX       \
   | BUD_FLAG_SHARED_LEAVES)

#define BUD_KIND_SNAPSHOT   0
#define BUD_KIND_STREAM     1

/* Storage codes, which are also the descriptor's node codes for these four. */
#define BUD_SARRAY  0x50
#define BUD_DARRAY  0x51
#define BUD_COO     0x54
#define BUD_CSR     0x55

#define BUD_REC_MAGIC  0x01434552u   /* "REC" 0x01 */

/* BUCHAR/1-18C. The footer index a stream writes at a clean close: the offset
 * array, then a 24-byte trailer at the very end of the file, so a reader seeks
 * 24 bytes back from the end, checks the magic, and reaches the index in one
 * further seek. */
#define BUD_FOOTER_TRAILER 24
#define BUD_FOOTER_MAGIC   0x46445542u   /* "BUDF" */

/* The rank ceiling is what keeps every shape-sized buffer automatic. It bounds
 * the descriptor and shape buffers below - and the copies of them a stream
 * handle carries in its payload - and it is far above any rank a language
 * exposes: BUCHAR's dynarray rank is a compile-time constant in the low single
 * digits. A rank past it is refused rather than truncated. */
#define BUD_MAX_RANK 16

/* The widest descriptor block version 1 can produce for the storage classes
 * this file writes: two node-stream counts, a code, a rank, BUD_MAX_RANK
 * extents and an element code. Stated once so the automatic buffers that hold
 * one - in the snapshot pair, in the loader and in a stream handle's payload -
 * cannot disagree about its size. */
#define BUD_DESCRIPTOR_MAX (16 + 8 * BUD_MAX_RANK)

static const unsigned char kBudMagic[8] = {
  0x89, 0x42, 0x55, 0x44, 0x0D, 0x0A, 0x1A, 0x0A
};

/* ── CRC-32 ─────────────────────────────────────────────────────────────────
 *
 * IEEE 802.3, reflected, polynomial 0xEDB88320 - the zlib/gzip/PNG CRC. The
 * table is built once per program on first use rather than stored as 1 KiB of
 * initialized data, because a fragment's constant data travels into every
 * program that links the cluster whether or not it ever checksums anything.
 *
 * The lazy build is NOT a runtime-global in DG-1-18-D's sense, which forbids
 * shared mutable STATE a handle's behaviour depends on. This is a pure
 * function's memo: every writer of it writes the identical bytes, no observable
 * behaviour depends on whether it has been built yet, and there is no handle in
 * the picture at all. */
static uint32_t kBudCrcTable[256];
static int kBudCrcTableReady = 0;

static void bud_crc_init(void) {
  if (kBudCrcTableReady) return;
  for (uint32_t i = 0; i < 256; ++i) {
    uint32_t c = i;
    for (int bit = 0; bit < 8; ++bit)
      c = (c & 1u) ? (0xEDB88320u ^ (c >> 1)) : (c >> 1);
    kBudCrcTable[i] = c;
  }
  kBudCrcTableReady = 1;
}

static uint32_t bud_crc(const void* data, int64_t bytes) {
  bud_crc_init();
  const unsigned char* p = (const unsigned char*)data;
  uint32_t c = 0xFFFFFFFFu;
  for (int64_t i = 0; i < bytes; ++i)
    c = kBudCrcTable[(c ^ p[i]) & 0xFFu] ^ (c >> 8);
  return c ^ 0xFFFFFFFFu;
}

/* ── little-endian field access ─────────────────────────────────────────────
 *
 * Byte by byte, never a struct overlay and never a memcpy of a host integer.
 * That is design rule 2 of the reference, and it is what makes the metadata
 * independent of this compiler's padding and of the host's byte order: on a
 * big-endian port these functions are already correct and only the bulk PAYLOAD
 * transfer needs a swap. */

static void bud_put_u16(unsigned char* p, uint16_t v) {
  p[0] = (unsigned char)(v & 0xFF);
  p[1] = (unsigned char)((v >> 8) & 0xFF);
}

static void bud_put_u32(unsigned char* p, uint32_t v) {
  p[0] = (unsigned char)(v & 0xFF);
  p[1] = (unsigned char)((v >> 8) & 0xFF);
  p[2] = (unsigned char)((v >> 16) & 0xFF);
  p[3] = (unsigned char)((v >> 24) & 0xFF);
}

static void bud_put_u64(unsigned char* p, uint64_t v) {
  for (int i = 0; i < 8; ++i) p[i] = (unsigned char)((v >> (8 * i)) & 0xFF);
}

static uint16_t bud_get_u16(const unsigned char* p) {
  return (uint16_t)((uint16_t)p[0] | ((uint16_t)p[1] << 8));
}

static uint32_t bud_get_u32(const unsigned char* p) {
  return (uint32_t)p[0] | ((uint32_t)p[1] << 8)
       | ((uint32_t)p[2] << 16) | ((uint32_t)p[3] << 24);
}

static uint64_t bud_get_u64(const unsigned char* p) {
  uint64_t v = 0;
  for (int i = 7; i >= 0; --i) v = (v << 8) | (uint64_t)p[i];
  return v;
}

/* ── descriptor ─────────────────────────────────────────────────────────────
 *
 * Version 1's descriptor for the four storage classes this slice writes is one
 * composite node over one scalar child, so the whole grammar is a handful of
 * fields and needs no tree. A general walker builds a longer node stream into
 * the same block with the same header, which is what "1-18E adds no header
 * field" means in practice.
 *
 * An extent of 0 is dynamic and travels in each record; a nonzero extent is
 * fixed and is part of the schema. */

typedef struct {
  int32_t storage;
  int32_t elemClass;
  int64_t rank;
  int64_t extents[BUD_MAX_RANK];   /* declared: 0 where dynamic */
} BudSchema;

/* What a VALUE is, to this file: a schema plus the element width the language
 * knows and the file does not.
 *
 * Separate from BudSchema deliberately. BudSchema also stands for a schema
 * PARSED FROM A FILE, and an element width is not a field of the format - it is
 * implied by the element class - so a single struct carrying both would have one
 * member that is meaningful in only one of its two directions. Introduced by
 * BUCHAR/1-18C, where the record reader and writer each take one argument rather
 * than six and a stream handle holds one in its payload. */
typedef struct {
  int32_t storage;
  int32_t elemClass;
  int64_t elemSize;
  int64_t rank;
  int64_t declared[BUD_MAX_RANK];   /* 0 where the language declared it dynamic */
} BudDest;

/* Serialize a schema into `out`, returning its length. `out` must hold at least
 * 8 + 2 + 8 * BUD_MAX_RANK + 1 bytes. */
static int64_t bud_write_descriptor(const BudSchema* schema, unsigned char* out) {
  int64_t at = 0;
  bud_put_u32(out + at, 2u); at += 4;        /* node_count: composite + scalar */
  bud_put_u32(out + at, 0u); at += 4;        /* name_bytes: no names yet       */
  out[at++] = (unsigned char)schema->storage;

  if (schema->storage == BUD_CSR) {
    /* CSR states two dimensions rather than a rank and an extent vector: its
     * rank is 2 by construction and saying so twice would let a file disagree
     * with itself. */
    bud_put_u64(out + at, (uint64_t)schema->extents[0]); at += 8;
    bud_put_u64(out + at, (uint64_t)schema->extents[1]); at += 8;
  } else {
    out[at++] = (unsigned char)schema->rank;
    for (int64_t axis = 0; axis < schema->rank; ++axis) {
      bud_put_u64(out + at, (uint64_t)schema->extents[axis]);
      at += 8;
    }
  }
  out[at++] = (unsigned char)schema->elemClass;
  return at;
}

/* Parse a descriptor block into `out`. Returns BUCLE_IO_OK or BUCLE_IO_FORMAT.
 *
 * Every bound is checked before it is used. This is reader obligation 6, and it
 * runs before obligation 7 compares anything - a descriptor that does not parse
 * is refused as corrupt rather than compared field by field against a
 * destination it cannot describe. */
static int bud_read_descriptor(const unsigned char* block, int64_t bytes,
                               BudSchema* out) {
  if (bytes < 10) return BUCLE_IO_FORMAT;
  const uint32_t nodeCount = bud_get_u32(block);
  const uint32_t nameBytes = bud_get_u32(block + 4);
  if (nodeCount != 2u || nameBytes != 0u) return BUCLE_IO_FORMAT;

  int64_t at = 8;
  out->storage = (int32_t)block[at++];

  if (out->storage == BUD_CSR) {
    if (at + 16 > bytes) return BUCLE_IO_FORMAT;
    out->rank = 2;
    out->extents[0] = (int64_t)bud_get_u64(block + at); at += 8;
    out->extents[1] = (int64_t)bud_get_u64(block + at); at += 8;
  } else if (out->storage == BUD_SARRAY || out->storage == BUD_DARRAY
             || out->storage == BUD_COO) {
    if (at + 1 > bytes) return BUCLE_IO_FORMAT;
    out->rank = (int64_t)block[at++];
    if (out->rank < 1 || out->rank > BUD_MAX_RANK) return BUCLE_IO_FORMAT;
    if (at + 8 * out->rank > bytes) return BUCLE_IO_FORMAT;
    for (int64_t axis = 0; axis < out->rank; ++axis) {
      out->extents[axis] = (int64_t)bud_get_u64(block + at);
      at += 8;
    }
  } else {
    /* A node code this reader does not implement. It may be a perfectly valid
     * version-1 file written by a later slice, which is why the category is
     * FORMAT and not a claim that the file is corrupt. */
    return BUCLE_IO_FORMAT;
  }

  if (at + 1 > bytes) return BUCLE_IO_FORMAT;
  out->elemClass = (int32_t)block[at++];
  if (at != bytes) return BUCLE_IO_FORMAT;
  return BUCLE_IO_OK;
}

/* Obligation 7: is the file's schema the destination's?
 *
 * Storage class, element class and rank must agree exactly. An extent agrees
 * when the destination declared it dynamic - it is reconstructed - or when both
 * state the same fixed value. A destination that fixed an extent the file
 * disagrees with is refused, which is the contract's "fixed extents must match"
 * and the reason a load cannot silently reshape a `vector[float, 3]`. */
static int bud_schema_compatible(const BudSchema* file, const BudSchema* want) {
  if (file->storage != want->storage) return 0;
  if (file->elemClass != want->elemClass) return 0;
  if (file->rank != want->rank) return 0;
  for (int64_t axis = 0; axis < file->rank; ++axis) {
    if (want->extents[axis] == 0) continue;          /* dynamic: reconstructed */
    if (want->extents[axis] != file->extents[axis]) return 0;
  }
  return 1;
}

/* ── transfer helpers ───────────────────────────────────────────────────────
 *
 * Every failure below distinguishes a device fault from a malformed file. A
 * short write is the device (BUCLE_IO_FULL is what a full disk reports through
 * bucle_rt_io_category); a short read at a place the format says bytes must
 * exist is the file. */

static int bud_write_all(BucleRtFile* stream, const void* src, int64_t bytes) {
  if (bytes == 0) return BUCLE_IO_OK;
  const size_t moved = bucle_rt_file_write(stream, src, (size_t)bytes);
  if (moved != (size_t)bytes) {
    const int category = bucle_rt_io_category();
    return category == BUCLE_IO_OK ? BUCLE_IO_DEVICE : category;
  }
  return BUCLE_IO_OK;
}

static int bud_read_all(BucleRtFile* stream, void* dst, int64_t bytes) {
  if (bytes == 0) return BUCLE_IO_OK;
  const size_t moved = bucle_rt_file_read(stream, dst, (size_t)bytes);
  if (moved != (size_t)bytes) {
    /* Short of what the format promised. A device error is still possible and is
     * reported as itself; anything else is a truncated file. */
    if (bucle_rt_file_error(stream)) {
      const int category = bucle_rt_io_category();
      return category == BUCLE_IO_OK ? BUCLE_IO_DEVICE : category;
    }
    return BUCLE_IO_FORMAT;
  }
  return BUCLE_IO_OK;
}

/* The payload's element count for a storage class, given its actual extents. */
static int64_t bud_dense_count(const int64_t* extents, int64_t rank) {
  int64_t count = 1;
  for (int64_t axis = 0; axis < rank; ++axis) count *= extents[axis];
  return count;
}

/* Obligation 9b: do the index blocks MEAN anything?
 *
 * A checksum proves a file arrived as it was written; it says nothing about
 * whether what was written is a well-formed sparse structure. A CSR whose row
 * offsets do not ascend, or whose column indices are out of range, would be
 * loaded intact and then break the collection's binary search at the first
 * query - a crash arbitrarily far from the load that caused it. So the
 * structure is checked here, where the file can still be refused.
 *
 * This is not the container knowing a language's layout. COO and CSR are
 * storage classes OF THIS FORMAT, defined by the format reference, and these are
 * exactly the properties that reference states they have.
 */
static int bud_check_indices(int32_t storage, const int64_t* extents,
                             int64_t rank, int64_t nnz,
                             const int64_t* index0, const int64_t* index1) {
  if (storage == BUD_COO) {
    if (nnz > 0 && !index0) return BUCLE_IO_FORMAT;
    for (int64_t entry = 0; entry < nnz; ++entry)
      for (int64_t axis = 0; axis < rank; ++axis) {
        const int64_t at = index0[entry * rank + axis];
        if (at < 0 || at >= extents[axis]) return BUCLE_IO_FORMAT;
      }
    /* Duplicate coordinates are legal and are preserved: merging them is the
     * owning collection's finalisation step, and a container that did it
     * silently would change the value it was asked to restore. */
    return BUCLE_IO_OK;
  }

  if (storage == BUD_CSR) {
    const int64_t rows = extents[0];
    const int64_t cols = extents[1];
    if (!index0) return BUCLE_IO_FORMAT;
    if (index0[0] != 0 || index0[rows] != nnz) return BUCLE_IO_FORMAT;
    for (int64_t row = 0; row < rows; ++row)
      if (index0[row] > index0[row + 1]) return BUCLE_IO_FORMAT;
    if (nnz > 0 && !index1) return BUCLE_IO_FORMAT;
    for (int64_t row = 0; row < rows; ++row) {
      for (int64_t at = index0[row]; at < index0[row + 1]; ++at) {
        if (index1[at] < 0 || index1[at] >= cols) return BUCLE_IO_FORMAT;
        /* Strictly ascending within a row is what makes the binary search
         * valid, and it also rules out a duplicated entry, which CSR - unlike
         * COO - cannot represent. */
        if (at > index0[row] && index1[at] <= index1[at - 1])
          return BUCLE_IO_FORMAT;
      }
    }
    return BUCLE_IO_OK;
  }

  return BUCLE_IO_OK;
}

/* ── the write path ─────────────────────────────────────────────────────────
 *
 * One value, one record, one clean close. The header is written last-but-one
 * rather than patched afterwards: a snapshot knows its record count before it
 * begins, so nothing here has to seek back and rewrite what it already wrote.
 * A stream will, and that is exactly why the count is a flagged hint.
 */

/* Assemble the 64-byte header. Never a struct dump: each field is placed at its
 * stated offset in the stated order. */
static void bud_fill_header(unsigned char* header, int64_t descriptorBytes,
                            uint32_t descriptorCrc, uint32_t flags,
                            int32_t containerKind, int64_t recordFixedBytes,
                            int64_t recordCount) {
  for (int i = 0; i < BUD_HEADER_BYTES; ++i) header[i] = 0;
  for (int i = 0; i < 8; ++i) header[i] = kBudMagic[i];
  bud_put_u16(header + 8, (uint16_t)BUD_VERSION_MAJOR);
  bud_put_u16(header + 10, (uint16_t)BUD_VERSION_MINOR);
  bud_put_u32(header + 12, (uint32_t)BUD_HEADER_BYTES);
  bud_put_u32(header + 16, flags);
  bud_put_u32(header + 20, (uint32_t)descriptorBytes);
  bud_put_u64(header + 24, (uint64_t)BUD_HEADER_BYTES);
  bud_put_u32(header + 32, descriptorCrc);
  bud_put_u32(header + 36, (uint32_t)containerKind);
  bud_put_u64(header + 40, (uint64_t)recordFixedBytes);
  bud_put_u64(header + 48, (uint64_t)recordCount);
  bud_put_u32(header + 56, 0u);
  bud_put_u32(header + 60, bud_crc(header, 60));
}

/* One framed record, checksummed both ways.
 *
 * The payload arrives as up to three component runs - a shape prologue, an
 * index block, and the values - because that is what COO and CSR are, and
 * because assembling them into one temporary would mean allocating a copy of
 * the caller's data to write the caller's data. The checksum is therefore
 * accumulated across the runs rather than taken over one buffer. */
typedef struct {
  const void* data;
  int64_t     bytes;
} BudRun;

static uint32_t bud_crc_runs(const BudRun* runs, int count) {
  /* CRC-32 over a concatenation, computed run by run. Continuing a CRC across
   * buffers needs the raw register, so the two end steps are done by hand here
   * rather than by calling bud_crc per run - which would restart it and produce
   * a checksum of the last run alone. */
  bud_crc_init();
  uint32_t c = 0xFFFFFFFFu;
  for (int r = 0; r < count; ++r) {
    const unsigned char* p = (const unsigned char*)runs[r].data;
    for (int64_t i = 0; i < runs[r].bytes; ++i)
      c = kBudCrcTable[(c ^ p[i]) & 0xFFu] ^ (c >> 8);
  }
  return c ^ 0xFFFFFFFFu;
}

/* The component runs of one record's payload, plus the small automatic buffers
 * two of them point into.
 *
 * BUCHAR/1-18C introduced this so the snapshot writer and the stream writer
 * assemble a payload the same way. The buffers live in the struct rather than
 * in the caller's frame because two of the runs point AT them, so a caller that
 * kept them separately would have to keep them alive by hand - the kind of
 * lifetime obligation that survives review exactly once. */
typedef struct {
  BudRun        runs[5];
  int           count;
  int64_t       payloadBytes;
  unsigned char shapeBytes[8 * BUD_MAX_RANK];
  unsigned char nnzBytes[8];
} BudRecordRuns;

/* Assemble one record's payload runs from a value the language just handed us.
 *
 * `schema->declared` decides which extents travel: an axis the language
 * declared dynamic contributes its ACTUAL extent to the shape prologue, and a
 * fixed one contributes nothing because the descriptor already states it. The
 * nonzero count is part of the payload rather than of the schema for the same
 * reason - it is a property of the value, and two frames of one simulation
 * legitimately differ in it. */
static int bud_assemble_runs(BudRecordRuns* out, const BudDest* schema,
                             const int64_t* shape,
                             const void* values, int64_t count,
                             const int64_t* index0, int64_t index0Count,
                             const int64_t* index1, int64_t index1Count) {
  out->count = 0;
  out->payloadBytes = 0;

  int64_t dynamicCount = 0;
  for (int64_t axis = 0; axis < schema->rank; ++axis) {
    if (schema->declared[axis] != 0) continue;
    bud_put_u64(out->shapeBytes + 8 * dynamicCount, (uint64_t)shape[axis]);
    ++dynamicCount;
  }

  const int sparse = (schema->storage == BUD_COO || schema->storage == BUD_CSR);
  if (sparse) bud_put_u64(out->nnzBytes, (uint64_t)count);

  if (dynamicCount > 0) {
    out->runs[out->count].data = out->shapeBytes;
    out->runs[out->count].bytes = 8 * dynamicCount;
    ++out->count;
  }
  if (sparse) {
    out->runs[out->count].data = out->nnzBytes;
    out->runs[out->count].bytes = 8;
    ++out->count;
    if (index0Count > 0) {
      if (!index0) return BUCLE_IO_INVALID;
      out->runs[out->count].data = index0;
      out->runs[out->count].bytes = 8 * index0Count;
      ++out->count;
    }
    if (index1Count > 0) {
      if (!index1) return BUCLE_IO_INVALID;
      out->runs[out->count].data = index1;
      out->runs[out->count].bytes = 8 * index1Count;
      ++out->count;
    }
  }
  out->runs[out->count].data = values;
  out->runs[out->count].bytes = count * schema->elemSize;
  ++out->count;

  for (int r = 0; r < out->count; ++r) out->payloadBytes += out->runs[r].bytes;
  return BUCLE_IO_OK;
}

static int bud_write_record(BucleRtFile* stream, const BudRun* runs, int count) {
  int64_t payloadBytes = 0;
  for (int r = 0; r < count; ++r) payloadBytes += runs[r].bytes;

  unsigned char prologue[BUD_FRAME_PROLOGUE];
  bud_put_u32(prologue, BUD_REC_MAGIC);
  bud_put_u64(prologue + 4, (uint64_t)payloadBytes);
  bud_put_u32(prologue + 12, bud_crc(prologue, 12));
  bud_put_u32(prologue + 16, bud_crc_runs(runs, count));

  int status = bud_write_all(stream, prologue, BUD_FRAME_PROLOGUE);
  if (status != BUCLE_IO_OK) return status;
  for (int r = 0; r < count; ++r) {
    status = bud_write_all(stream, runs[r].data, runs[r].bytes);
    if (status != BUCLE_IO_OK) return status;
  }
  unsigned char epilogue[BUD_FRAME_EPILOGUE];
  bud_put_u64(epilogue, (uint64_t)payloadBytes);
  return bud_write_all(stream, epilogue, BUD_FRAME_EPILOGUE);
}

/* Write one whole value as a SNAPSHOT.
 *
 * `shape` carries the ACTUAL extents; `declared` carries the schema's, with 0
 * where the language declared the extent dynamic. The two differ exactly where
 * a dynamic extent's value has to travel in the record instead of the header.
 */
int64_t bucle_bud_save(const char* path,
                       int32_t storage, int32_t elemClass, int64_t elemSize,
                       int64_t rank, const int64_t* declared,
                       const int64_t* shape,
                       void* values, int64_t count,
                       const int64_t* index0, int64_t index0Count,
                       const int64_t* index1, int64_t index1Count) {
  if (!path || rank < 1 || rank > BUD_MAX_RANK || elemSize <= 0)
    return BUCLE_IO_INVALID;
  if (count < 0 || (count > 0 && !values)) return BUCLE_IO_INVALID;

  BudSchema schema;
  schema.storage = storage;
  schema.elemClass = elemClass;
  schema.rank = rank;
  for (int64_t axis = 0; axis < rank; ++axis) schema.extents[axis] = declared[axis];

  unsigned char descriptor[BUD_DESCRIPTOR_MAX];
  const int64_t descriptorBytes = bud_write_descriptor(&schema, descriptor);

  BudDest value;
  value.storage = storage;
  value.elemClass = elemClass;
  value.elemSize = elemSize;
  value.rank = rank;
  for (int64_t axis = 0; axis < rank; ++axis) value.declared[axis] = declared[axis];

  BudRecordRuns record;
  const int assembled = bud_assemble_runs(&record, &value, shape, values, count,
                                          index0, index0Count,
                                          index1, index1Count);
  if (assembled != BUCLE_IO_OK) return assembled;
  const int64_t payloadBytes = record.payloadBytes;

  BucleRtFile* stream = bucle_rt_file_open(path, 1 /* write */);
  if (!stream) {
    const int category = bucle_rt_io_category();
    return category == BUCLE_IO_OK ? BUCLE_IO_DEVICE : category;
  }

  unsigned char header[BUD_HEADER_BYTES];
  bud_fill_header(header, descriptorBytes, bud_crc(descriptor, descriptorBytes),
                  BUD_FLAG_COUNT_VALID | BUD_FLAG_FIXED_RECORDS,
                  BUD_KIND_SNAPSHOT, payloadBytes, 1);

  int status = bud_write_all(stream, header, BUD_HEADER_BYTES);
  if (status == BUCLE_IO_OK)
    status = bud_write_all(stream, descriptor, descriptorBytes);
  if (status == BUCLE_IO_OK)
    status = bud_write_record(stream, record.runs, record.count);

  /* Close reports too. A deferred write failure surfaces here and nowhere
   * earlier, so discarding it would tell a program its data arrived when the
   * final flush is exactly where a full disk is discovered. */
  const int closed = bucle_rt_file_close(stream);
  if (status == BUCLE_IO_OK && closed != 0) {
    const int category = bucle_rt_io_category();
    status = category == BUCLE_IO_OK ? BUCLE_IO_DEVICE : category;
  }
  return (int64_t)status;
}

/* ── the read path ──────────────────────────────────────────────────────────
 *
 * Obligations 1 through 9 of the reference, in its order. Nothing is allocated
 * and nothing in the destination is touched until the record's own checks have
 * passed, so a refused load leaves its destination exactly as it found it.
 *
 * `reshape` is the language's, and it is how a dynamic extent is reconstructed
 * without this file knowing what it is reconstructing. It is passed as a void*
 * and called through this type, which is the convention the collection element
 * witnesses already use.
 */
typedef int64_t (*BudReshapeFn)(void* owner, const int64_t* shape, int64_t rank,
                                int64_t count, int64_t index0Count,
                                int64_t index1Count, void** values,
                                int64_t** index0, int64_t** index1);

/* Obligations 8, 9 and 9b, over a stream already positioned at a record frame.
 *
 * BUCHAR/1-18C factored this out of bucle_bud_load rather than copying it into
 * the stream reader. A snapshot IS one record, so the two paths differ only in
 * how they arrive at the frame; two copies of this checksum arithmetic is
 * exactly the drift the format reference exists to prevent, and it would be
 * invisible until a file written by one path failed to load through the other.
 */
static int bud_read_one_record(BucleRtFile* stream, const BudDest* want,
                               void* values, int64_t capacity,
                               void* owner, void* reshape) {
  const int32_t storage = want->storage;
  const int64_t rank = want->rank;
  const int64_t elemSize = want->elemSize;
  const int64_t* declared = want->declared;
  int status = BUCLE_IO_OK;

  /* 8: the record frame. */
  unsigned char prologue[BUD_FRAME_PROLOGUE];
  int64_t payloadBytes = 0;
  status = bud_read_all(stream, prologue, BUD_FRAME_PROLOGUE);
  if (status == BUCLE_IO_OK) {
    if (bud_get_u32(prologue) != BUD_REC_MAGIC) status = BUCLE_IO_FORMAT;
    else if (bud_crc(prologue, 12) != bud_get_u32(prologue + 12))
      status = BUCLE_IO_FORMAT;
    else payloadBytes = (int64_t)bud_get_u64(prologue + 4);
  }

  /* The shape prologue, which is what a dynamic extent travels in. Reading it
   * before the reshape is what lets the destination be sized from the file. */
  int64_t actual[BUD_MAX_RANK];
  for (int64_t axis = 0; axis < rank; ++axis) actual[axis] = declared[axis];
  uint32_t payloadCrc = 0xFFFFFFFFu;
  int64_t consumed = 0;

  if (status == BUCLE_IO_OK) {
    bud_crc_init();
    payloadCrc = 0xFFFFFFFFu;
    for (int64_t axis = 0; axis < rank && status == BUCLE_IO_OK; ++axis) {
      if (declared[axis] != 0) continue;
      unsigned char slot[8];
      status = bud_read_all(stream, slot, 8);
      if (status != BUCLE_IO_OK) break;
      for (int i = 0; i < 8; ++i)
        payloadCrc = kBudCrcTable[(payloadCrc ^ slot[i]) & 0xFFu] ^ (payloadCrc >> 8);
      consumed += 8;
      const int64_t extent = (int64_t)bud_get_u64(slot);
      if (extent < 0) { status = BUCLE_IO_FORMAT; break; }
      actual[axis] = extent;
    }
  }

  /* The nonzero count for the sparse classes, read the same way. */
  const int sparse = (storage == BUD_COO || storage == BUD_CSR);
  int64_t nnz = 0;
  if (status == BUCLE_IO_OK && sparse) {
    unsigned char slot[8];
    status = bud_read_all(stream, slot, 8);
    if (status == BUCLE_IO_OK) {
      for (int i = 0; i < 8; ++i)
        payloadCrc = kBudCrcTable[(payloadCrc ^ slot[i]) & 0xFFu] ^ (payloadCrc >> 8);
      consumed += 8;
      nnz = (int64_t)bud_get_u64(slot);
      if (nnz < 0) status = BUCLE_IO_FORMAT;
    }
  }

  /* 9: does the payload's length agree with what the schema and those extents
   * predict? Asked BEFORE the destination is resized, so a file that lies about
   * its own size cannot make the program allocate on its word. */
  int64_t count = sparse ? nnz : bud_dense_count(actual, rank);
  int64_t index0Count = 0;
  int64_t index1Count = 0;
  if (storage == BUD_COO) {
    index0Count = nnz * rank;
  } else if (storage == BUD_CSR) {
    index0Count = actual[0] + 1;
    index1Count = nnz;
  }
  if (status == BUCLE_IO_OK) {
    const int64_t predicted =
        consumed + 8 * (index0Count + index1Count) + count * elemSize;
    if (predicted != payloadBytes) status = BUCLE_IO_FORMAT;
  }

  /* The destination. With no thunk the caller's buffer is it, and its capacity
   * must be exactly what the file holds - which is the fixed-extent case, where
   * obligation 7 has already proved the extents equal. With a thunk the language
   * sizes the collection and hands back the buffers it just made. */
  void* dstValues = values;
  int64_t* dstIndex0 = 0;
  int64_t* dstIndex1 = 0;
  if (status == BUCLE_IO_OK) {
    if (reshape) {
      BudReshapeFn fn = (BudReshapeFn)reshape;
      if (fn(owner, actual, rank, count, index0Count, index1Count,
             &dstValues, &dstIndex0, &dstIndex1) != 0)
        status = BUCLE_IO_DEVICE;
      else if (count > 0 && !dstValues)
        status = BUCLE_IO_DEVICE;
    } else if (count != capacity) {
      status = BUCLE_IO_FORMAT;
    }
  }

  /* The index blocks and the values, straight into the destination. This is the
   * bulk transfer the whole design exists for: one read per component run, no
   * per-element work, whatever the element count is. */
  if (status == BUCLE_IO_OK && index0Count > 0) {
    if (!dstIndex0) status = BUCLE_IO_INVALID;
    else {
      status = bud_read_all(stream, dstIndex0, 8 * index0Count);
      if (status == BUCLE_IO_OK) {
        const unsigned char* p = (const unsigned char*)dstIndex0;
        for (int64_t i = 0; i < 8 * index0Count; ++i)
          payloadCrc = kBudCrcTable[(payloadCrc ^ p[i]) & 0xFFu] ^ (payloadCrc >> 8);
      }
    }
  }
  if (status == BUCLE_IO_OK && index1Count > 0) {
    if (!dstIndex1) status = BUCLE_IO_INVALID;
    else {
      status = bud_read_all(stream, dstIndex1, 8 * index1Count);
      if (status == BUCLE_IO_OK) {
        const unsigned char* p = (const unsigned char*)dstIndex1;
        for (int64_t i = 0; i < 8 * index1Count; ++i)
          payloadCrc = kBudCrcTable[(payloadCrc ^ p[i]) & 0xFFu] ^ (payloadCrc >> 8);
      }
    }
  }
  if (status == BUCLE_IO_OK && count > 0) {
    status = bud_read_all(stream, dstValues, count * elemSize);
    if (status == BUCLE_IO_OK) {
      const unsigned char* p = (const unsigned char*)dstValues;
      for (int64_t i = 0; i < count * elemSize; ++i)
        payloadCrc = kBudCrcTable[(payloadCrc ^ p[i]) & 0xFFu] ^ (payloadCrc >> 8);
    }
  }

  /* The payload checksum and the trailing length. Both are checked AFTER the
   * bytes have landed, which is the honest cost of a bulk transfer that reads
   * straight into the destination: a corrupt payload is detected, reported, and
   * has already been written over the destination it was read into. The
   * alternative is a full-size temporary buffer per load, which would give up
   * the property the fast path exists for. A program that must not see damaged
   * data on a failed load checks the status - which the unused-result rule makes
   * it impossible to forget. */
  if (status == BUCLE_IO_OK) {
    /* payloadCrc is the running register; the stored value is the finalized
     * one, so the final XOR happens here and exactly once. */
    const uint32_t computed = payloadCrc ^ 0xFFFFFFFFu;
    if (computed != bud_get_u32(prologue + 16)) status = BUCLE_IO_FORMAT;
  }
  if (status == BUCLE_IO_OK) {
    unsigned char epilogue[BUD_FRAME_EPILOGUE];
    status = bud_read_all(stream, epilogue, BUD_FRAME_EPILOGUE);
    if (status == BUCLE_IO_OK
        && (int64_t)bud_get_u64(epilogue) != payloadBytes)
      status = BUCLE_IO_FORMAT;
  }

  /* Structure last, and only once the bytes are known to be the bytes that were
   * written: an index block that fails its checksum is corrupt rather than
   * malformed, and reporting it as malformed would send the reader looking for a
   * writer defect that is not there. */
  if (status == BUCLE_IO_OK && sparse)
    status = bud_check_indices(storage, actual, rank, nnz, dstIndex0, dstIndex1);

  return status;
}

int64_t bucle_bud_load(const char* path,
                       int32_t storage, int32_t elemClass, int64_t elemSize,
                       int64_t rank, const int64_t* declared,
                       void* values, int64_t capacity,
                       void* owner, void* reshape) {
  if (!path || rank < 1 || rank > BUD_MAX_RANK || elemSize <= 0)
    return BUCLE_IO_INVALID;

  BucleRtFile* stream = bucle_rt_file_open(path, 0 /* read */);
  if (!stream) {
    const int category = bucle_rt_io_category();
    return category == BUCLE_IO_OK ? BUCLE_IO_DEVICE : category;
  }

  int status = BUCLE_IO_OK;
  unsigned char header[BUD_HEADER_BYTES];

  /* 1: a header's worth of bytes, and the magic. */
  status = bud_read_all(stream, header, BUD_HEADER_BYTES);
  if (status == BUCLE_IO_OK) {
    for (int i = 0; i < 8; ++i)
      if (header[i] != kBudMagic[i]) { status = BUCLE_IO_FORMAT; break; }
  }

  /* 2: the version, strictly. A forward minor is refused as firmly as a forward
   * major: the flag bits are this container's growth room, so a minor that
   * meant anything a reader could skip would have nothing to say. */
  if (status == BUCLE_IO_OK) {
    if (bud_get_u16(header + 8) != BUD_VERSION_MAJOR) status = BUCLE_IO_FORMAT;
    else if (bud_get_u16(header + 10) > BUD_VERSION_MINOR) status = BUCLE_IO_FORMAT;
  }

  /* 3: no unknown flag bit. */
  uint32_t flags = 0;
  if (status == BUCLE_IO_OK) {
    flags = bud_get_u32(header + 16);
    if (flags & ~BUD_FLAGS_KNOWN) status = BUCLE_IO_FORMAT;
  }

  /* 4: the header's own checksum, before any field it guards is used. */
  if (status == BUCLE_IO_OK && bud_crc(header, 60) != bud_get_u32(header + 60))
    status = BUCLE_IO_FORMAT;

  /* 4b: the container kind. A snapshot reader refuses a record stream rather
   * than returning its first record, which is the complementary-pair rule the
   * reference states: a file is read by the complement of whatever wrote it. */
  if (status == BUCLE_IO_OK) {
    const uint32_t kind = bud_get_u32(header + 36);
    if (kind != (uint32_t)BUD_KIND_SNAPSHOT) status = BUCLE_IO_FORMAT;
  }

  /* 5 and 6: the descriptor, its checksum, and its parse. */
  BudSchema fileSchema;
  if (status == BUCLE_IO_OK) {
    const uint32_t descriptorBytes = bud_get_u32(header + 20);
    const uint64_t descriptorOffset = bud_get_u64(header + 24);
    unsigned char descriptor[BUD_DESCRIPTOR_MAX];
    if (descriptorOffset != (uint64_t)BUD_HEADER_BYTES
        || descriptorBytes > sizeof descriptor) {
      status = BUCLE_IO_FORMAT;
    } else {
      status = bud_read_all(stream, descriptor, (int64_t)descriptorBytes);
      if (status == BUCLE_IO_OK
          && bud_crc(descriptor, (int64_t)descriptorBytes)
               != bud_get_u32(header + 32))
        status = BUCLE_IO_FORMAT;
      if (status == BUCLE_IO_OK)
        status = bud_read_descriptor(descriptor, (int64_t)descriptorBytes,
                                     &fileSchema);
    }
  }

  /* 7: is this file's schema the destination's? */
  if (status == BUCLE_IO_OK) {
    BudSchema want;
    want.storage = storage;
    want.elemClass = elemClass;
    want.rank = rank;
    for (int64_t axis = 0; axis < rank; ++axis) want.extents[axis] = declared[axis];
    if (!bud_schema_compatible(&fileSchema, &want)) status = BUCLE_IO_FORMAT;
  }

  /* 8, 9 and 9b, over the single record a snapshot holds. */
  if (status == BUCLE_IO_OK) {
    BudDest want;
    want.storage = storage;
    want.elemClass = elemClass;
    want.elemSize = elemSize;
    want.rank = rank;
    for (int64_t axis = 0; axis < rank; ++axis) want.declared[axis] = declared[axis];
    status = bud_read_one_record(stream, &want, values, capacity, owner, reshape);
  }

  bucle_rt_file_close(stream);
  return (int64_t)status;
}

/* ══ BUCHAR/1-18C - persistent record streams ═══════════════════════════════
 *
 * The campaign's reason to exist: a time-dependent simulation writes one frame
 * per step, for a thousand steps, and reads them back. The snapshot pair above
 * cannot do it - it opens, writes one whole value and closes - so this is the
 * appendable half of the same container, and it adds not one byte to the
 * format. `STREAM` is a container kind version 1 already defines, the framing
 * and the checksums are the ones a snapshot already uses, and the footer index
 * and the trailing length were written into the reference before either of
 * these handles existed.
 *
 * TWO HANDLES, EACH ARC-MANAGED, EACH HOLDING ALL OF ITS OWN STATE. That is
 * DG-1-18-D, and it is what lets a program open a stream in one unit and close
 * it in another: there is no table anywhere that the two units would have to
 * agree about the address of. It is also what makes the destructor the safety
 * net it is - a writer the program never closed is closed here, footer and all,
 * when its last reference goes away.
 *
 * NO HEADER REWRITE PER APPEND. An append writes one framed record at the end
 * of the file and updates nothing else, which is what makes ten thousand frames
 * cost ten thousand writes rather than twenty thousand. The header's
 * `record_count` is therefore a hint until a clean close sets FLAG_COUNT_VALID,
 * and a file whose writer died mid-run is recovered from what is actually on
 * the disk - by stride when the records share one, by walking the frames when
 * they do not.
 *
 * THE INDEX EXISTS EXACTLY WHEN THE STRIDE DOES NOT. A clean close writes a
 * footer index only for a stream whose records are not all the same size;
 * where they are, FLAG_FIXED_RECORDS and `record_fixed_bytes` answer "where is
 * record 40 000" by multiplication, and eight bytes per record of index would
 * be eight bytes per record of nothing. The reference permits either - it says
 * FLAG_FOOTER_INDEX signals presence, never that presence is mandatory.
 *
 * WHAT IS DEFERRED, AND WHY IT IS A DEFERRAL RATHER THAN A LIMIT. A record here
 * is one value of the vocabulary the snapshot pair already carries: a dense
 * array, a heap collection, a COO or a CSR over a scalar element. A record of
 * several fields is a TUPLE descriptor node with children, and a record
 * containing a string or a list is a walk - both of which the general
 * serializer builds, and neither of which is worth building twice. The
 * container is ready for both: the node codes are defined, and nothing below
 * would change to admit them.
 */

/* ── shared stream machinery ─────────────────────────────────────────────── */

/* Latch a category on a handle's sticky status slot. The first failure wins and
 * is never overwritten, which is the property that makes a check-once loop
 * honest: the category a program reads is the category of the failure that
 * actually broke it. Spelled as a free function taking the slot because the two
 * handles below share the rule and share no type. */
static void bud_latch(int32_t* slot, int category) {
  if (category != BUCLE_IO_OK && *slot == BUCLE_IO_OK) *slot = (int32_t)category;
}

/* The category a failed CRT call reported, never BUCLE_IO_OK: a door that
 * failed and left errno clear is still a failure, and reporting success for it
 * would be the one lie this whole error model exists to prevent. */
static int bud_device_category(void) {
  const int category = bucle_rt_io_category();
  return category == BUCLE_IO_OK ? BUCLE_IO_DEVICE : category;
}

/* Grow an offset array to hold `need` entries.
 *
 * The checked door traps rather than returning null (RUNTIME-8), and the file
 * header states why that is not a breach of DG-1-18-C3: this is an exhausted
 * heap, not an I/O failure, and a program that cannot allocate eight more bytes
 * after writing a record to disk has no better answer available to it. */
static void bud_offsets_reserve(int64_t** offsets, int64_t* capacity,
                                int64_t need, const char* site) {
  if (need <= *capacity) return;
  int64_t next = *capacity > 0 ? *capacity : 64;
  while (next < need) next *= 2;
  *offsets = (int64_t*)bucle_rt_realloc_checked(*offsets, next,
                                                sizeof(int64_t), site);
  *capacity = next;
}

static void bud_offsets_free(int64_t** offsets, int64_t* capacity) {
  if (*offsets) bucle_rt_free(*offsets);
  *offsets = 0;
  *capacity = 0;
}

/* Is this file's schema the one being appended to, byte for byte?
 *
 * Reopening for append is NOT bud_schema_compatible's question. That one asks
 * whether a file can be READ into a destination, and it deliberately lets the
 * destination reconstruct an extent it declared dynamic. Appending has to be
 * stricter in both directions: a writer that declared an axis fixed may not
 * append to a file that left it dynamic, because the records already in the
 * file carry a shape prologue the new ones would not. */
static int bud_schema_identical(const BudSchema* a, const BudSchema* b) {
  if (a->storage != b->storage) return 0;
  if (a->elemClass != b->elemClass) return 0;
  if (a->rank != b->rank) return 0;
  for (int64_t axis = 0; axis < a->rank; ++axis)
    if (a->extents[axis] != b->extents[axis]) return 0;
  return 1;
}

/* Reader obligations 1 through 6, over a stream positioned at offset 0, plus
 * 4b's stream half. Shared by the reader's open and the writer's reopen: both
 * have to establish that the bytes in front of them are a `.bud` record stream
 * before either does anything else with them. */
static int bud_read_stream_header(BucleRtFile* stream, unsigned char* header,
                                  BudSchema* fileSchema, uint32_t* flagsOut,
                                  int64_t* descriptorBytesOut) {
  /* 1: a header's worth of bytes, and the magic. */
  int status = bud_read_all(stream, header, BUD_HEADER_BYTES);
  if (status != BUCLE_IO_OK) return status;
  for (int i = 0; i < 8; ++i)
    if (header[i] != kBudMagic[i]) return BUCLE_IO_FORMAT;

  /* 2: the version, strictly - a forward minor as firmly as a forward major. */
  if (bud_get_u16(header + 8) != BUD_VERSION_MAJOR) return BUCLE_IO_FORMAT;
  if (bud_get_u16(header + 10) > BUD_VERSION_MINOR) return BUCLE_IO_FORMAT;

  /* 3: no unknown flag bit. */
  const uint32_t flags = bud_get_u32(header + 16);
  if (flags & ~BUD_FLAGS_KNOWN) return BUCLE_IO_FORMAT;

  /* 4: the header's own checksum, before any field it guards is used. */
  if (bud_crc(header, 60) != bud_get_u32(header + 60)) return BUCLE_IO_FORMAT;

  /* 4b: the container kind. A stream reader refuses a snapshot exactly as the
   * snapshot loader refuses a stream, which is the complementary-pair rule the
   * reference states - and the reason a one-record stream is still not a
   * snapshot however identical every other header field is. */
  if (bud_get_u32(header + 36) != (uint32_t)BUD_KIND_STREAM)
    return BUCLE_IO_FORMAT;

  /* 5 and 6: the descriptor, its checksum, and its parse. */
  const uint32_t descriptorBytes = bud_get_u32(header + 20);
  const uint64_t descriptorOffset = bud_get_u64(header + 24);
  unsigned char descriptor[BUD_DESCRIPTOR_MAX];
  if (descriptorOffset != (uint64_t)BUD_HEADER_BYTES
      || descriptorBytes > sizeof descriptor)
    return BUCLE_IO_FORMAT;
  status = bud_read_all(stream, descriptor, (int64_t)descriptorBytes);
  if (status != BUCLE_IO_OK) return status;
  if (bud_crc(descriptor, (int64_t)descriptorBytes) != bud_get_u32(header + 32))
    return BUCLE_IO_FORMAT;
  status = bud_read_descriptor(descriptor, (int64_t)descriptorBytes, fileSchema);
  if (status != BUCLE_IO_OK) return status;

  *flagsOut = flags;
  *descriptorBytesOut = (int64_t)descriptorBytes;
  return BUCLE_IO_OK;
}

/* The file's length, with the position left at the end. */
static int bud_file_length(BucleRtFile* stream, int64_t* out) {
  if (bucle_rt_file_seek(stream, 0, BUCLE_RT_SEEK_END))
    return bud_device_category();
  const int64_t end = bucle_rt_file_tell(stream);
  if (end < 0) return bud_device_category();
  *out = end;
  return BUCLE_IO_OK;
}

/* Walk the record frames forward from `first`, recording where each one starts.
 *
 * This is the reference's variable-size recovery, and it is what the committed
 * length marker exists for. Each frame is validated as obligation 8 does SHORT
 * OF THE PAYLOAD CHECKSUM: magic, frame checksum, in-bounds length, and a
 * trailing length that agrees with the leading one. That is exactly the set a
 * torn write breaks - a half-written record ends inside its own payload, so its
 * trailing length is missing or wrong - and stopping short of the payload
 * checksum is deliberate rather than lax: verifying it here would read every
 * byte of the file twice on every open, to catch bit rot that reading the
 * record itself catches anyway, at the moment a program actually depends on it.
 *
 * `*torn` says the walk stopped before `end`. Everything recorded before that
 * point is the good prefix, which is the whole point of recovering rather than
 * refusing: a simulation killed at hour six still has five hours of frames.
 */
static void bud_scan_records(BucleRtFile* stream, int64_t first, int64_t end,
                             int64_t** offsets, int64_t* capacity,
                             int64_t* countOut, int64_t* uniformBytesOut,
                             int* uniformOut, int* torn) {
  int64_t at = first;
  int64_t count = 0;
  int64_t uniformBytes = -1;
  int uniform = 1;
  *torn = 0;

  while (at < end) {
    unsigned char prologue[BUD_FRAME_PROLOGUE];
    if (at + BUD_FRAME_PROLOGUE > end) { *torn = 1; break; }
    if (bucle_rt_file_seek(stream, at, BUCLE_RT_SEEK_SET)) { *torn = 1; break; }
    if (bud_read_all(stream, prologue, BUD_FRAME_PROLOGUE) != BUCLE_IO_OK)
      { *torn = 1; break; }
    if (bud_get_u32(prologue) != BUD_REC_MAGIC) { *torn = 1; break; }
    if (bud_crc(prologue, 12) != bud_get_u32(prologue + 12)) { *torn = 1; break; }

    const int64_t payload = (int64_t)bud_get_u64(prologue + 4);
    /* Bounded before it is added to anything: a corrupt length whose frame
     * checksum happened to pass must not be able to overflow the offset. */
    if (payload < 0 || payload > end) { *torn = 1; break; }
    const int64_t next = at + BUD_FRAME_PROLOGUE + payload + BUD_FRAME_EPILOGUE;
    if (next > end) { *torn = 1; break; }

    unsigned char epilogue[BUD_FRAME_EPILOGUE];
    if (bucle_rt_file_seek(stream, at + BUD_FRAME_PROLOGUE + payload,
                           BUCLE_RT_SEEK_SET)) { *torn = 1; break; }
    if (bud_read_all(stream, epilogue, BUD_FRAME_EPILOGUE) != BUCLE_IO_OK)
      { *torn = 1; break; }
    if ((int64_t)bud_get_u64(epilogue) != payload) { *torn = 1; break; }

    bud_offsets_reserve(offsets, capacity, count + 1, "bud.scan");
    (*offsets)[count] = at;
    if (uniformBytes < 0) uniformBytes = payload;
    else if (uniformBytes != payload) uniform = 0;
    ++count;
    at = next;
  }

  *countOut = count;
  *uniformBytesOut = uniformBytes;
  *uniformOut = uniform;
}

/* ── the writer ─────────────────────────────────────────────────────────────
 *
 * `schemaFixed` and `uniform` are two different claims and the difference is
 * load-bearing.
 *
 * `schemaFixed` is a property of the TYPE: every extent is fixed in the
 * descriptor, so no record can carry a shape prologue and every record is
 * provably the same size. It is written into the header as FLAG_FIXED_RECORDS
 * at CREATION, because that is the flag a crash-recovering reader needs and a
 * crash does not come back to set it later.
 *
 * `uniform` is a property of what has actually been APPENDED: every record so
 * far happened to be the same size. A heap collection's extents are runtime
 * state, so its stream is not schemaFixed even when every frame of the
 * simulation has identical shape - which is the overwhelmingly common case, and
 * the one this flag exists to keep cheap. A uniform stream needs no footer
 * index, and a clean close records the fact so the next reader gets the stride.
 * The moment a record of a different size arrives, the offsets of everything
 * before it are still arithmetic, so they are backfilled once and the index
 * becomes explicit from there.
 */

struct BucleBudWriter {
  BucleRtFile* stream;
  int32_t   status;         /* the sticky category                            */
  int32_t   schemaFixed;    /* every extent fixed: records provably uniform   */
  int32_t   uniform;        /* every record so far the same payload size      */
  int32_t   reserved;
  BudDest   schema;         /* fixed at creation, enforced on every append    */
  int64_t   descriptorBytes;
  int64_t   firstRecordOffset;
  int64_t   nextOffset;     /* where the next record's frame begins           */
  int64_t   recordCount;
  int64_t   uniformBytes;   /* the shared payload size, -1 before the first   */
  int64_t*  offsets;        /* the footer index, only once uniform is 0       */
  int64_t   offsetCapacity;
  unsigned char descriptor[BUD_DESCRIPTOR_MAX];
};

static const BucleArcTypeDesc kBucleBudWriterDesc = {
  "binwriter",
  sizeof(struct BucleBudWriter),
  bucle_bud_writer_arc_destructor,
  0, 0, 0
};

static uint32_t kBucleBudWriterTypeId = BUCLE_RT_ARC_UNREGISTERED;

void bucle_bud_writer_init(void) {
  if (kBucleBudWriterTypeId != BUCLE_RT_ARC_UNREGISTERED) return;
  kBucleBudWriterTypeId = bucle_arc_register_type((void*)&kBucleBudWriterDesc);
}

BucleBudWriter* bucle_bud_writer_open(const char* path, int64_t mode,
                                      int32_t storage, int32_t elemClass,
                                      int64_t elemSize, int64_t rank,
                                      const int64_t* declared) {
  bucle_bud_writer_init();
  /* RUNTIME-8's checked door, for bucle_file_open's reason: there is no handle
   * yet for an exhausted heap to become a status on, and this entry point
   * promises never to return null. */
  struct BucleBudWriter* w = (struct BucleBudWriter*)
      bucle_arc_alloc_checked(kBucleBudWriterTypeId, "binwriter.open");
  w->stream = 0;
  w->status = BUCLE_IO_OK;
  w->schemaFixed = 0;
  w->uniform = 1;
  w->reserved = 0;
  w->schema.storage = storage;
  w->schema.elemClass = elemClass;
  w->schema.elemSize = elemSize;
  w->schema.rank = 0;
  for (int64_t axis = 0; axis < BUD_MAX_RANK; ++axis) w->schema.declared[axis] = 0;
  w->descriptorBytes = 0;
  w->firstRecordOffset = 0;
  w->nextOffset = 0;
  w->recordCount = 0;
  w->uniformBytes = -1;
  w->offsets = 0;
  w->offsetCapacity = 0;

  if (!path || !declared || rank < 1 || rank > BUD_MAX_RANK || elemSize <= 0
      || (mode != 0 && mode != 1)) {
    w->status = BUCLE_IO_INVALID;
    return (BucleBudWriter*)w;
  }
  w->schema.rank = rank;
  for (int64_t axis = 0; axis < rank; ++axis) w->schema.declared[axis] = declared[axis];

  BudSchema want;
  want.storage = storage;
  want.elemClass = elemClass;
  want.rank = rank;
  for (int64_t axis = 0; axis < rank; ++axis) want.extents[axis] = declared[axis];
  w->descriptorBytes = bud_write_descriptor(&want, w->descriptor);
  const uint32_t descriptorCrc = bud_crc(w->descriptor, w->descriptorBytes);

  /* Is every record provably the same size? Only if no extent is dynamic AND
   * the storage class carries no per-record count of its own - a sparse record
   * states its nonzero count in the payload, so two frames of one simulation
   * legitimately differ in size however fixed their extents are. */
  int fixed = (storage != BUD_COO && storage != BUD_CSR);
  for (int64_t axis = 0; axis < rank && fixed; ++axis)
    if (declared[axis] == 0) fixed = 0;
  w->schemaFixed = fixed;
  const int64_t fixedBytes =
      fixed ? bud_dense_count(declared, rank) * elemSize : 0;
  if (fixed) w->uniformBytes = fixedBytes;

  if (mode == 0) {
    /* Create. The header claims nothing a crash could falsify: no valid count,
     * no footer index, and FLAG_FIXED_RECORDS only where the schema itself
     * guarantees it. */
    w->stream = bucle_rt_file_open(path, 1 /* write */);
    if (!w->stream) { w->status = (int32_t)bud_device_category(); return (BucleBudWriter*)w; }

    unsigned char header[BUD_HEADER_BYTES];
    bud_fill_header(header, w->descriptorBytes, descriptorCrc,
                    fixed ? BUD_FLAG_FIXED_RECORDS : 0u,
                    BUD_KIND_STREAM, fixedBytes, 0);
    int status = bud_write_all(w->stream, header, BUD_HEADER_BYTES);
    if (status == BUCLE_IO_OK)
      status = bud_write_all(w->stream, w->descriptor, w->descriptorBytes);
    if (status != BUCLE_IO_OK) {
      bud_latch(&w->status, status);
      (void)bucle_rt_file_close(w->stream);
      w->stream = 0;
      return (BucleBudWriter*)w;
    }
    w->firstRecordOffset = BUD_HEADER_BYTES + w->descriptorBytes;
    w->nextOffset = w->firstRecordOffset;
    return (BucleBudWriter*)w;
  }

  /* Reopen for append. Read+write rather than the CRT's append mode: this has
   * to read the header it is continuing, and it has to rewrite it - both to
   * withdraw the previous close's claims and, at the next close, to state new
   * ones. An append-mode stream can do neither. */
  w->stream = bucle_rt_file_open(path, 3 /* readwrite */);
  if (!w->stream) { w->status = (int32_t)bud_device_category(); return (BucleBudWriter*)w; }

  unsigned char header[BUD_HEADER_BYTES];
  BudSchema fileSchema;
  uint32_t flags = 0;
  int64_t fileDescriptorBytes = 0;
  int status = bud_read_stream_header(w->stream, header, &fileSchema, &flags,
                                      &fileDescriptorBytes);
  if (status == BUCLE_IO_OK && !bud_schema_identical(&fileSchema, &want))
    status = BUCLE_IO_FORMAT;
  /* The descriptor this writer would emit must occupy the same bytes as the one
   * already in the file, because the header rewritten at close states a length
   * and the records begin immediately after the block that length describes.
   * Identical schemas encode identically through one encoder, so this can only
   * fail on a file some other writer of this format produced - which is exactly
   * when refusing beats writing a header that disagrees with the file. */
  if (status == BUCLE_IO_OK && fileDescriptorBytes != w->descriptorBytes)
    status = BUCLE_IO_FORMAT;

  int64_t fileLength = 0;
  if (status == BUCLE_IO_OK) status = bud_file_length(w->stream, &fileLength);

  const int64_t first = BUD_HEADER_BYTES + fileDescriptorBytes;
  int64_t recordsEnd = fileLength;

  /* A previous clean close left a footer index at the end. The records stop
   * where it starts, and it is discarded: the next close writes a new one, or
   * declares the stream uniform and writes none. */
  if (status == BUCLE_IO_OK && (flags & BUD_FLAG_FOOTER_INDEX)) {
    if (fileLength < first + BUD_FOOTER_TRAILER) status = BUCLE_IO_FORMAT;
    else {
      unsigned char trailer[BUD_FOOTER_TRAILER];
      if (bucle_rt_file_seek(w->stream, fileLength - BUD_FOOTER_TRAILER,
                             BUCLE_RT_SEEK_SET))
        status = bud_device_category();
      else
        status = bud_read_all(w->stream, trailer, BUD_FOOTER_TRAILER);
      if (status == BUCLE_IO_OK) {
        const int64_t indexOffset = (int64_t)bud_get_u64(trailer);
        const int64_t indexCount = (int64_t)bud_get_u64(trailer + 8);
        if (bud_get_u32(trailer + 20) != BUD_FOOTER_MAGIC) status = BUCLE_IO_FORMAT;
        else if (indexOffset < first || indexCount < 0) status = BUCLE_IO_FORMAT;
        else if (indexOffset + 8 * indexCount
                 != fileLength - BUD_FOOTER_TRAILER) status = BUCLE_IO_FORMAT;
        else recordsEnd = indexOffset;
      }
    }
  }

  if (status == BUCLE_IO_OK) {
    if (flags & BUD_FLAG_FIXED_RECORDS) {
      /* Every record shares a stride, so the count is arithmetic and so is
       * every offset. */
      const int64_t recordFixedBytes = (int64_t)bud_get_u64(header + 40);
      const int64_t stride =
          BUD_FRAME_PROLOGUE + recordFixedBytes + BUD_FRAME_EPILOGUE;
      const int64_t span = recordsEnd - first;
      if (recordFixedBytes < 0 || span < 0) status = BUCLE_IO_FORMAT;
      else if (span % stride != 0) status = BUCLE_IO_FORMAT;  /* partial tail */
      else {
        w->recordCount = span / stride;
        w->uniform = 1;
        if (w->recordCount > 0) w->uniformBytes = recordFixedBytes;

        /* A file that HAD an index must get one back, even though a stride
         * would locate every record. Appending moves the end of the records
         * past where the old index began, and this writer has no truncate
         * door - so a close that wrote no index would leave the discarded one's
         * tail bytes after the last record, which the next reader would count
         * as a partial tail. The new index is at least as long as the old one,
         * because a stream only ever gains records, so writing it covers them.
         *
         * Our own writer never reaches this: it writes an index only for a
         * stream whose records differ in size, and such a stream comes back
         * from the walk below rather than from here. A file from another
         * writer of this format can, and the cost of being ready for it is
         * these few lines. */
        if (recordsEnd != fileLength && w->recordCount > 0) {
          bud_offsets_reserve(&w->offsets, &w->offsetCapacity, w->recordCount,
                              "bud.index");
          for (int64_t i = 0; i < w->recordCount; ++i)
            w->offsets[i] = first + i * stride;
          w->uniform = 0;
        }
      }
    } else {
      /* Records of differing sizes, or of one size the header never claimed.
       * Walk them, which also recovers a stream whose writer died. */
      int torn = 0;
      bud_scan_records(w->stream, first, recordsEnd, &w->offsets,
                       &w->offsetCapacity, &w->recordCount, &w->uniformBytes,
                       &w->uniform, &torn);
      /* Appending AFTER a torn tail would bury the damage under good records
       * and make the file unrecoverable, so this refuses instead. A reader may
       * still recover the prefix; a writer may not extend it. */
      if (torn) status = BUCLE_IO_FORMAT;
      else if (w->uniform) bud_offsets_free(&w->offsets, &w->offsetCapacity);
    }
  }

  if (status != BUCLE_IO_OK) {
    bud_latch(&w->status, status);
    bud_offsets_free(&w->offsets, &w->offsetCapacity);
    (void)bucle_rt_file_close(w->stream);
    w->stream = 0;
    return (BucleBudWriter*)w;
  }

  /* Withdraw the previous close's claims before a single new byte is written.
   * A crash after this point recovers by stride or by walking; a crash with the
   * old count still standing would recover a number that the appends since then
   * have made wrong. FLAG_FIXED_RECORDS survives only where the SCHEMA
   * guarantees it - a merely uniform stream may stop being uniform on the very
   * next append, and a stale stride is worse than none. */
  bud_fill_header(header, w->descriptorBytes, descriptorCrc,
                  w->schemaFixed ? BUD_FLAG_FIXED_RECORDS : 0u,
                  BUD_KIND_STREAM, w->schemaFixed ? fixedBytes : 0, 0);
  if (bucle_rt_file_seek(w->stream, 0, BUCLE_RT_SEEK_SET))
    status = bud_device_category();
  else
    status = bud_write_all(w->stream, header, BUD_HEADER_BYTES);
  if (status == BUCLE_IO_OK
      && bucle_rt_file_seek(w->stream, recordsEnd, BUCLE_RT_SEEK_SET))
    status = bud_device_category();

  if (status != BUCLE_IO_OK) {
    bud_latch(&w->status, status);
    bud_offsets_free(&w->offsets, &w->offsetCapacity);
    (void)bucle_rt_file_close(w->stream);
    w->stream = 0;
    return (BucleBudWriter*)w;
  }

  w->firstRecordOffset = first;
  w->nextOffset = recordsEnd;
  return (BucleBudWriter*)w;
}

/* One record, appended. The hot path of the whole campaign.
 *
 * The schema check is BUCLE_IO_INVALID rather than BUCLE_IO_FORMAT, and the
 * distinction is the one the file header states: the file is exactly what it
 * claims to be, and the CALL appended something else. One sends the programmer
 * to the code and the other to the file.
 */
int64_t bucle_bud_writer_append(BucleBudWriter* handle,
                                int32_t storage, int32_t elemClass,
                                int64_t elemSize, int64_t rank,
                                const int64_t* shape,
                                void* values, int64_t count,
                                const int64_t* index0, int64_t index0Count,
                                const int64_t* index1, int64_t index1Count) {
  struct BucleBudWriter* w = (struct BucleBudWriter*)handle;
  if (!w->stream) { bud_latch(&w->status, BUCLE_IO_CLOSED); return BUCLE_IO_CLOSED; }
  if (count < 0 || (count > 0 && !values) || !shape) {
    bud_latch(&w->status, BUCLE_IO_INVALID);
    return BUCLE_IO_INVALID;
  }
  if (storage != w->schema.storage || elemClass != w->schema.elemClass
      || elemSize != w->schema.elemSize || rank != w->schema.rank) {
    bud_latch(&w->status, BUCLE_IO_INVALID);
    return BUCLE_IO_INVALID;
  }
  /* A fixed extent is part of the schema, so a value that disagrees with one is
   * not this stream's record however well its rank matches. A dynamic extent is
   * not checked here because it is not a claim - it travels in the record. */
  for (int64_t axis = 0; axis < rank; ++axis) {
    if (w->schema.declared[axis] == 0) continue;
    if (shape[axis] != w->schema.declared[axis]) {
      bud_latch(&w->status, BUCLE_IO_INVALID);
      return BUCLE_IO_INVALID;
    }
  }

  BudRecordRuns record;
  int status = bud_assemble_runs(&record, &w->schema, shape, values, count,
                                 index0, index0Count, index1, index1Count);
  if (status == BUCLE_IO_OK)
    status = bud_write_record(w->stream, record.runs, record.count);
  if (status != BUCLE_IO_OK) {
    bud_latch(&w->status, status);
    return status;
  }

  const int64_t payloadBytes = record.payloadBytes;
  if (w->uniformBytes < 0) w->uniformBytes = payloadBytes;
  if (w->uniform && payloadBytes != w->uniformBytes) {
    /* The stream stops being uniform here, and every record before this one
     * still shares one stride - so their offsets are computed once, and the
     * index is explicit from now on. */
    const int64_t stride =
        BUD_FRAME_PROLOGUE + w->uniformBytes + BUD_FRAME_EPILOGUE;
    bud_offsets_reserve(&w->offsets, &w->offsetCapacity, w->recordCount + 1,
                        "bud.index");
    for (int64_t i = 0; i < w->recordCount; ++i)
      w->offsets[i] = w->firstRecordOffset + i * stride;
    w->uniform = 0;
  }
  if (!w->uniform) {
    bud_offsets_reserve(&w->offsets, &w->offsetCapacity, w->recordCount + 1,
                        "bud.index");
    w->offsets[w->recordCount] = w->nextOffset;
  }

  w->nextOffset += BUD_FRAME_PROLOGUE + payloadBytes + BUD_FRAME_EPILOGUE;
  ++w->recordCount;
  return BUCLE_IO_OK;
}

int64_t bucle_bud_writer_count(BucleBudWriter* handle) {
  return ((struct BucleBudWriter*)handle)->recordCount;
}

int64_t bucle_bud_writer_status(BucleBudWriter* handle) {
  return ((struct BucleBudWriter*)handle)->status;
}

void bucle_bud_writer_clear_status(BucleBudWriter* handle) {
  ((struct BucleBudWriter*)handle)->status = BUCLE_IO_OK;
}

int64_t bucle_bud_writer_flush(BucleBudWriter* handle) {
  struct BucleBudWriter* w = (struct BucleBudWriter*)handle;
  if (!w->stream) { bud_latch(&w->status, BUCLE_IO_CLOSED); return BUCLE_IO_CLOSED; }
  if (bucle_rt_file_flush(w->stream)) {
    const int category = bud_device_category();
    bud_latch(&w->status, category);
    return category;
  }
  return BUCLE_IO_OK;
}

/* The clean close, and the only place a stream's header states anything a
 * crash could have falsified.
 *
 * Order matters: the footer index is written first and the header last, so a
 * failure between them leaves a file whose header does not claim an index that
 * is not there. The reverse order would produce exactly that lie.
 *
 * Idempotent, and the status survives it (DG-1-18-C7). A second close reports
 * BUCLE_IO_CLOSED without latching it, for bucle_file_close's reason: closing
 * something already closed is idempotence working, and latching it would
 * fabricate a fault where none occurred.
 */
int64_t bucle_bud_writer_close(BucleBudWriter* handle) {
  struct BucleBudWriter* w = (struct BucleBudWriter*)handle;
  if (!w->stream) return BUCLE_IO_CLOSED;

  int status = BUCLE_IO_OK;
  int wroteIndex = 0;

  if (!w->uniform && w->recordCount > 0 && w->offsets) {
    if (bucle_rt_file_seek(w->stream, w->nextOffset, BUCLE_RT_SEEK_SET))
      status = bud_device_category();

    /* The offset array, checksummed as it is written. The CRC register is
     * carried by hand across the eight-byte slots for bud_crc_runs' reason:
     * calling bud_crc per slot would restart it and produce the checksum of the
     * last offset alone. */
    uint32_t indexCrc = 0xFFFFFFFFu;
    if (status == BUCLE_IO_OK) {
      bud_crc_init();
      for (int64_t i = 0; i < w->recordCount && status == BUCLE_IO_OK; ++i) {
        unsigned char slot[8];
        bud_put_u64(slot, (uint64_t)w->offsets[i]);
        for (int k = 0; k < 8; ++k)
          indexCrc = kBudCrcTable[(indexCrc ^ slot[k]) & 0xFFu] ^ (indexCrc >> 8);
        status = bud_write_all(w->stream, slot, 8);
      }
    }
    if (status == BUCLE_IO_OK) {
      unsigned char trailer[BUD_FOOTER_TRAILER];
      bud_put_u64(trailer, (uint64_t)w->nextOffset);
      bud_put_u64(trailer + 8, (uint64_t)w->recordCount);
      bud_put_u32(trailer + 16, indexCrc ^ 0xFFFFFFFFu);
      bud_put_u32(trailer + 20, BUD_FOOTER_MAGIC);
      status = bud_write_all(w->stream, trailer, BUD_FOOTER_TRAILER);
      wroteIndex = (status == BUCLE_IO_OK);
    }
  }

  if (status == BUCLE_IO_OK) {
    /* FLAG_FIXED_RECORDS is stated here for a merely uniform stream too - the
     * records are on the disk now and cannot stop being the same size, so the
     * next reader gets the stride and needs no index. */
    const int fixedFlag = w->schemaFixed || (w->uniform && w->recordCount > 0);
    uint32_t flags = BUD_FLAG_COUNT_VALID;
    if (fixedFlag) flags |= BUD_FLAG_FIXED_RECORDS;
    if (wroteIndex) flags |= BUD_FLAG_FOOTER_INDEX;
    const int64_t recordFixedBytes =
        (fixedFlag && w->uniformBytes >= 0) ? w->uniformBytes : 0;

    unsigned char header[BUD_HEADER_BYTES];
    bud_fill_header(header, w->descriptorBytes,
                    bud_crc(w->descriptor, w->descriptorBytes), flags,
                    BUD_KIND_STREAM, recordFixedBytes, w->recordCount);
    if (bucle_rt_file_seek(w->stream, 0, BUCLE_RT_SEEK_SET))
      status = bud_device_category();
    else
      status = bud_write_all(w->stream, header, BUD_HEADER_BYTES);
  }

  const int failed = bucle_rt_file_close(w->stream);
  w->stream = 0;
  bud_offsets_free(&w->offsets, &w->offsetCapacity);
  if (status == BUCLE_IO_OK && failed) status = bud_device_category();
  bud_latch(&w->status, status);
  return status;
}

/* The safety net, and the honest argument for closing explicitly: this closes
 * the file, writes the footer and states the count, and then discards whatever
 * that reported - because there is nobody left to tell. */
void bucle_bud_writer_arc_destructor(void* payload) {
  struct BucleBudWriter* w = (struct BucleBudWriter*)payload;
  if (w->stream) (void)bucle_bud_writer_close((BucleBudWriter*)w);
  bud_offsets_free(&w->offsets, &w->offsetCapacity);
}

/* ── the reader ─────────────────────────────────────────────────────────────
 *
 * `binreader(path)` takes no prototype, which is why the destination's schema
 * is checked per read rather than at open: the file's type is known here, and
 * the destination's is not known until a record is asked for. Obligation 7 is
 * therefore run by bud_reader_read_at, once per call, against the type the
 * language passes with the destination address.
 *
 * Exactly one of `stride` and `offsets` locates a record. A stream whose
 * records share a size needs no index and gets arithmetic; one whose records do
 * not gets the array, either read from the footer or rebuilt by walking.
 */

struct BucleBudReader {
  BucleRtFile* stream;
  int32_t   status;
  int32_t   reserved;
  BudSchema fileSchema;
  int64_t   recordCount;
  int64_t   cursor;             /* the next record a sequential read returns  */
  int64_t   firstRecordOffset;
  int64_t   stride;             /* frame stride, or 0 when offsets are used   */
  int64_t*  offsets;
  int64_t   offsetCapacity;
};

static const BucleArcTypeDesc kBucleBudReaderDesc = {
  "binreader",
  sizeof(struct BucleBudReader),
  bucle_bud_reader_arc_destructor,
  0, 0, 0
};

static uint32_t kBucleBudReaderTypeId = BUCLE_RT_ARC_UNREGISTERED;

void bucle_bud_reader_init(void) {
  if (kBucleBudReaderTypeId != BUCLE_RT_ARC_UNREGISTERED) return;
  kBucleBudReaderTypeId = bucle_arc_register_type((void*)&kBucleBudReaderDesc);
}

BucleBudReader* bucle_bud_reader_open(const char* path) {
  bucle_bud_reader_init();
  struct BucleBudReader* r = (struct BucleBudReader*)
      bucle_arc_alloc_checked(kBucleBudReaderTypeId, "binreader.open");
  r->stream = 0;
  r->status = BUCLE_IO_OK;
  r->reserved = 0;
  r->fileSchema.storage = 0;
  r->fileSchema.elemClass = 0;
  r->fileSchema.rank = 0;
  for (int64_t axis = 0; axis < BUD_MAX_RANK; ++axis) r->fileSchema.extents[axis] = 0;
  r->recordCount = 0;
  r->cursor = 0;
  r->firstRecordOffset = 0;
  r->stride = 0;
  r->offsets = 0;
  r->offsetCapacity = 0;

  if (!path) { r->status = BUCLE_IO_INVALID; return (BucleBudReader*)r; }
  r->stream = bucle_rt_file_open(path, 0 /* read */);
  if (!r->stream) { r->status = (int32_t)bud_device_category(); return (BucleBudReader*)r; }

  unsigned char header[BUD_HEADER_BYTES];
  uint32_t flags = 0;
  int64_t descriptorBytes = 0;
  int status = bud_read_stream_header(r->stream, header, &r->fileSchema, &flags,
                                      &descriptorBytes);

  int64_t fileLength = 0;
  if (status == BUCLE_IO_OK) status = bud_file_length(r->stream, &fileLength);

  const int64_t first = BUD_HEADER_BYTES + descriptorBytes;
  r->firstRecordOffset = first;

  /* A partial tail is REPORTED and the good prefix is still readable. That is
   * the sticky-status model doing exactly what it exists for: a simulation
   * killed at hour six has five hours of frames, and a program that would
   * rather have nothing than a truncated run reads r.status and stops. */
  int partialTail = 0;

  if (status == BUCLE_IO_OK && (flags & BUD_FLAG_FOOTER_INDEX)) {
    /* A clean close left the offsets at the end of the file: 24 bytes back for
     * the trailer, one more seek for the array. */
    if (fileLength < first + BUD_FOOTER_TRAILER) status = BUCLE_IO_FORMAT;
    else {
      unsigned char trailer[BUD_FOOTER_TRAILER];
      if (bucle_rt_file_seek(r->stream, fileLength - BUD_FOOTER_TRAILER,
                             BUCLE_RT_SEEK_SET))
        status = bud_device_category();
      else
        status = bud_read_all(r->stream, trailer, BUD_FOOTER_TRAILER);

      int64_t indexOffset = 0;
      int64_t indexCount = 0;
      if (status == BUCLE_IO_OK) {
        indexOffset = (int64_t)bud_get_u64(trailer);
        indexCount = (int64_t)bud_get_u64(trailer + 8);
        if (bud_get_u32(trailer + 20) != BUD_FOOTER_MAGIC) status = BUCLE_IO_FORMAT;
        else if (indexOffset < first || indexCount < 0) status = BUCLE_IO_FORMAT;
        else if (indexOffset + 8 * indexCount
                 != fileLength - BUD_FOOTER_TRAILER) status = BUCLE_IO_FORMAT;
      }
      if (status == BUCLE_IO_OK && indexCount > 0) {
        if (bucle_rt_file_seek(r->stream, indexOffset, BUCLE_RT_SEEK_SET))
          status = bud_device_category();
        else {
          bud_offsets_reserve(&r->offsets, &r->offsetCapacity, indexCount,
                              "bud.footer");
          uint32_t indexCrc = 0xFFFFFFFFu;
          bud_crc_init();
          for (int64_t i = 0; i < indexCount && status == BUCLE_IO_OK; ++i) {
            unsigned char slot[8];
            status = bud_read_all(r->stream, slot, 8);
            if (status != BUCLE_IO_OK) break;
            for (int k = 0; k < 8; ++k)
              indexCrc = kBudCrcTable[(indexCrc ^ slot[k]) & 0xFFu] ^ (indexCrc >> 8);
            const int64_t at = (int64_t)bud_get_u64(slot);
            if (at < first || at >= indexOffset) { status = BUCLE_IO_FORMAT; break; }
            r->offsets[i] = at;
          }
          if (status == BUCLE_IO_OK
              && (indexCrc ^ 0xFFFFFFFFu) != bud_get_u32(trailer + 16))
            status = BUCLE_IO_FORMAT;
        }
      }
      if (status == BUCLE_IO_OK) r->recordCount = indexCount;
    }
  } else if (status == BUCLE_IO_OK && (flags & BUD_FLAG_FIXED_RECORDS)) {
    /* One stride for every record: the count is division and every offset is
     * multiplication, so a million-record file answers "record 40 000" without
     * an index and without a walk. */
    const int64_t recordFixedBytes = (int64_t)bud_get_u64(header + 40);
    const int64_t stride =
        BUD_FRAME_PROLOGUE + recordFixedBytes + BUD_FRAME_EPILOGUE;
    const int64_t span = fileLength - first;
    if (recordFixedBytes < 0 || span < 0) status = BUCLE_IO_FORMAT;
    else {
      const int64_t available = span / stride;
      r->stride = stride;
      if (flags & BUD_FLAG_COUNT_VALID) {
        const int64_t claimed = (int64_t)bud_get_u64(header + 48);
        if (claimed < 0 || claimed > available) status = BUCLE_IO_FORMAT;
        else {
          r->recordCount = claimed;
          if (available != claimed || span % stride != 0) partialTail = 1;
        }
      } else {
        r->recordCount = available;
        if (span % stride != 0) partialTail = 1;
      }
    }
  } else if (status == BUCLE_IO_OK) {
    /* Neither an index nor a stride: the writer did not close cleanly, and the
     * records are recovered by walking their frames. */
    int64_t uniformBytes = -1;
    int uniform = 1;
    int torn = 0;
    bud_scan_records(r->stream, first, fileLength, &r->offsets,
                     &r->offsetCapacity, &r->recordCount, &uniformBytes,
                     &uniform, &torn);
    if (torn) partialTail = 1;
  }

  if (status != BUCLE_IO_OK) {
    bud_latch(&r->status, status);
    bud_offsets_free(&r->offsets, &r->offsetCapacity);
    (void)bucle_rt_file_close(r->stream);
    r->stream = 0;
    return (BucleBudReader*)r;
  }
  if (partialTail) bud_latch(&r->status, BUCLE_IO_FORMAT);
  return (BucleBudReader*)r;
}

/* Where record `index` begins. Exactly one of the two mechanisms is in play. */
static int bud_reader_offset(struct BucleBudReader* r, int64_t index,
                             int64_t* out) {
  if (index < 0 || index >= r->recordCount) return BUCLE_IO_INVALID;
  if (r->offsets) { *out = r->offsets[index]; return BUCLE_IO_OK; }
  if (r->stride <= 0) return BUCLE_IO_FORMAT;
  *out = r->firstRecordOffset + index * r->stride;
  return BUCLE_IO_OK;
}

static int bud_reader_read_at(struct BucleBudReader* r, int64_t index,
                              int32_t storage, int32_t elemClass,
                              int64_t elemSize, int64_t rank,
                              const int64_t* declared,
                              void* values, int64_t capacity,
                              void* owner, void* reshape) {
  if (!r->stream) return BUCLE_IO_CLOSED;
  if (!declared || rank < 1 || rank > BUD_MAX_RANK || elemSize <= 0)
    return BUCLE_IO_INVALID;

  /* Obligation 7, per read. */
  BudSchema want;
  want.storage = storage;
  want.elemClass = elemClass;
  want.rank = rank;
  for (int64_t axis = 0; axis < rank; ++axis) want.extents[axis] = declared[axis];
  if (!bud_schema_compatible(&r->fileSchema, &want)) return BUCLE_IO_FORMAT;

  int64_t at = 0;
  int status = bud_reader_offset(r, index, &at);
  if (status != BUCLE_IO_OK) return status;
  if (bucle_rt_file_seek(r->stream, at, BUCLE_RT_SEEK_SET))
    return bud_device_category();

  BudDest dst;
  dst.storage = storage;
  dst.elemClass = elemClass;
  dst.elemSize = elemSize;
  dst.rank = rank;
  for (int64_t axis = 0; axis < rank; ++axis) dst.declared[axis] = declared[axis];
  return bud_read_one_record(r->stream, &dst, values, capacity, owner, reshape);
}

/* The sequential read, and the reason it returns a bool rather than a status:
 * "there was another record" is not a failure. Reaching the end returns 0 and
 * latches nothing, so `while r.next(ref frame):` ends by itself; a failure also
 * returns 0, and the loop's exit condition therefore cannot tell the two apart,
 * which is exactly why the status is sticky and the idiom is to check it after
 * the loop rather than inside it. */
int64_t bucle_bud_reader_next(BucleBudReader* handle,
                              int32_t storage, int32_t elemClass,
                              int64_t elemSize, int64_t rank,
                              const int64_t* declared,
                              void* values, int64_t capacity,
                              void* owner, void* reshape) {
  struct BucleBudReader* r = (struct BucleBudReader*)handle;
  if (!r->stream) { bud_latch(&r->status, BUCLE_IO_CLOSED); return 0; }
  if (r->cursor >= r->recordCount) return 0;

  const int status = bud_reader_read_at(r, r->cursor, storage, elemClass,
                                        elemSize, rank, declared, values,
                                        capacity, owner, reshape);
  if (status != BUCLE_IO_OK) { bud_latch(&r->status, status); return 0; }
  ++r->cursor;
  return 1;
}

/* The indexed read. One seek, whatever the index - by the footer index or by
 * the stride - which is the property the whole footer exists to buy. */
int64_t bucle_bud_reader_at(BucleBudReader* handle, int64_t index,
                            int32_t storage, int32_t elemClass,
                            int64_t elemSize, int64_t rank,
                            const int64_t* declared,
                            void* values, int64_t capacity,
                            void* owner, void* reshape) {
  struct BucleBudReader* r = (struct BucleBudReader*)handle;
  if (!r->stream) { bud_latch(&r->status, BUCLE_IO_CLOSED); return BUCLE_IO_CLOSED; }

  const int status = bud_reader_read_at(r, index, storage, elemClass, elemSize,
                                        rank, declared, values, capacity, owner,
                                        reshape);
  if (status != BUCLE_IO_OK) { bud_latch(&r->status, status); return status; }
  r->cursor = index + 1;
  return BUCLE_IO_OK;
}

/* Reposition the sequential cursor without reading. `count` is admitted as the
 * one-past-the-end position, which is what a rewind-to-end means and what the
 * cursor already holds after a completed walk. */
int64_t bucle_bud_reader_seek(BucleBudReader* handle, int64_t index) {
  struct BucleBudReader* r = (struct BucleBudReader*)handle;
  if (!r->stream) { bud_latch(&r->status, BUCLE_IO_CLOSED); return BUCLE_IO_CLOSED; }
  if (index < 0 || index > r->recordCount) {
    bud_latch(&r->status, BUCLE_IO_INVALID);
    return BUCLE_IO_INVALID;
  }
  r->cursor = index;
  return BUCLE_IO_OK;
}

int64_t bucle_bud_reader_count(BucleBudReader* handle) {
  return ((struct BucleBudReader*)handle)->recordCount;
}

int64_t bucle_bud_reader_index(BucleBudReader* handle) {
  return ((struct BucleBudReader*)handle)->cursor;
}

int64_t bucle_bud_reader_status(BucleBudReader* handle) {
  return ((struct BucleBudReader*)handle)->status;
}

void bucle_bud_reader_clear_status(BucleBudReader* handle) {
  ((struct BucleBudReader*)handle)->status = BUCLE_IO_OK;
}

int64_t bucle_bud_reader_close(BucleBudReader* handle) {
  struct BucleBudReader* r = (struct BucleBudReader*)handle;
  if (!r->stream) return BUCLE_IO_CLOSED;
  const int failed = bucle_rt_file_close(r->stream);
  r->stream = 0;
  bud_offsets_free(&r->offsets, &r->offsetCapacity);
  if (failed) {
    const int category = bud_device_category();
    bud_latch(&r->status, category);
    return category;
  }
  return BUCLE_IO_OK;
}

void bucle_bud_reader_arc_destructor(void* payload) {
  struct BucleBudReader* r = (struct BucleBudReader*)payload;
  if (r->stream) {
    (void)bucle_rt_file_close(r->stream);
    r->stream = 0;
  }
  bud_offsets_free(&r->offsets, &r->offsetCapacity);
}
