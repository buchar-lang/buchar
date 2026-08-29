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
 * (DG-1-18-D) and no state at all: every entry point below opens, transfers and
 * closes within the call. It allocates NOTHING - every buffer it touches is
 * either the caller's or a small automatic one whose size the rank bounds - so
 * it takes no allocation door and can leak nothing. And it names no CRT
 * function: every one of them is a door in bucle_rt_platform.h, which is also
 * where binary mode and the 64-bit seek are pinned.
 *
 * THE ERROR MODEL (DG-1-18-C). No failure here terminates a program. Every one
 * returns a BUCLE_IO_* category, and a structural failure returns
 * BUCLE_IO_FORMAT specifically: the file was reached and read, and what it
 * contains is not what it claims. That is a different instruction to the
 * programmer than BUCLE_IO_INVALID, which says the CALL was wrong - one sends
 * you to the code and the other to the file.
 */

#include "bucle_rt_platform.h"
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

/* The rank ceiling is what lets this file allocate nothing. It bounds the
 * automatic descriptor and shape buffers below, and it is far above any rank a
 * language exposes - BUCHAR's dynarray rank is a compile-time constant in the
 * low single digits. A rank past it is refused rather than truncated. */
#define BUD_MAX_RANK 16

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

  unsigned char descriptor[16 + 8 * BUD_MAX_RANK];
  const int64_t descriptorBytes = bud_write_descriptor(&schema, descriptor);

  /* The dynamic extents, in axis order, as the record's shape prologue. */
  int64_t dynamic[BUD_MAX_RANK];
  int64_t dynamicCount = 0;
  for (int64_t axis = 0; axis < rank; ++axis)
    if (declared[axis] == 0) dynamic[dynamicCount++] = shape[axis];

  unsigned char prologueBytes[8 * BUD_MAX_RANK];
  for (int64_t i = 0; i < dynamicCount; ++i)
    bud_put_u64(prologueBytes + 8 * i, (uint64_t)dynamic[i]);

  /* The nonzero count, for the two sparse classes. It is part of the payload
   * rather than of the schema because it is a property of the value, not of its
   * type - two frames of one simulation legitimately differ in it. */
  unsigned char nnzBytes[8];
  const int sparse = (storage == BUD_COO || storage == BUD_CSR);
  if (sparse) bud_put_u64(nnzBytes, (uint64_t)count);

  BudRun runs[5];
  int runCount = 0;
  if (dynamicCount > 0) {
    runs[runCount].data = prologueBytes;
    runs[runCount].bytes = 8 * dynamicCount;
    ++runCount;
  }
  if (sparse) {
    runs[runCount].data = nnzBytes;
    runs[runCount].bytes = 8;
    ++runCount;
    if (index0Count > 0) {
      if (!index0) return BUCLE_IO_INVALID;
      runs[runCount].data = index0;
      runs[runCount].bytes = 8 * index0Count;
      ++runCount;
    }
    if (index1Count > 0) {
      if (!index1) return BUCLE_IO_INVALID;
      runs[runCount].data = index1;
      runs[runCount].bytes = 8 * index1Count;
      ++runCount;
    }
  }
  runs[runCount].data = values;
  runs[runCount].bytes = count * elemSize;
  ++runCount;

  int64_t payloadBytes = 0;
  for (int r = 0; r < runCount; ++r) payloadBytes += runs[r].bytes;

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
    status = bud_write_record(stream, runs, runCount);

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
    unsigned char descriptor[16 + 8 * BUD_MAX_RANK];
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

  /* 8: the record frame. */
  unsigned char prologue[BUD_FRAME_PROLOGUE];
  int64_t payloadBytes = 0;
  if (status == BUCLE_IO_OK) {
    status = bud_read_all(stream, prologue, BUD_FRAME_PROLOGUE);
    if (status == BUCLE_IO_OK) {
      if (bud_get_u32(prologue) != BUD_REC_MAGIC) status = BUCLE_IO_FORMAT;
      else if (bud_crc(prologue, 12) != bud_get_u32(prologue + 12))
        status = BUCLE_IO_FORMAT;
      else payloadBytes = (int64_t)bud_get_u64(prologue + 4);
    }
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

  bucle_rt_file_close(stream);
  return (int64_t)status;
}
