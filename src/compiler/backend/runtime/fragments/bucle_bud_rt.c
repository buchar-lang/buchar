/* =============================================
 * File: src\compiler\backend\runtime\fragments\bucle_bud_rt.c
 * =============================================
 * This file is part of the Buchar and Bucle Project.
 * SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
 * SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
 * BUCLE's Unified Chassis for Language Engineering
 *
 * Derivation: derived from the public-domain CRC-32 sample code printed in
 * RFC 1952 section 8 and the PNG specification's Annex D, for the CRC routine
 * alone, as its own comment names. The .bud reader and writer around it
 * implement this project's own format and are original.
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

/* The descriptor's node codes, in the reference's own table order.
 *
 * BUCHAR/1-18B needed only the four storage codes, because a dense record is
 * one composite over one scalar and the scalar's code travelled as a separate
 * `elemClass` argument. BUCHAR/1-18E parses a general tree, so every code the
 * reference defines is named here, and BUCHAR/1-36 gave the last two - `assoc`
 * (0x71) and `variant` (0x70) - an arity and a walk, so version 1's vocabulary
 * is now implemented entire. A code this reader does not know still has no
 * arity entry and is refused as unimplemented rather than silently mis-walked,
 * which is what reader obligation 6 asks for. */
#define BUD_I8      0x01
#define BUD_I16     0x02
#define BUD_I32     0x03
#define BUD_I64     0x04
#define BUD_U8      0x05
#define BUD_U16     0x06
#define BUD_U32     0x07
#define BUD_U64     0x08
#define BUD_F32     0x10
#define BUD_F64     0x11
#define BUD_C64     0x18
#define BUD_C128    0x19
#define BUD_BOOL    0x20
#define BUD_CHAR    0x21
#define BUD_ENUM    0x22
#define BUD_FIXSTR  0x30
#define BUD_STR     0x40
#define BUD_SARRAY  0x50
#define BUD_DARRAY  0x51
#define BUD_LIST    0x52
#define BUD_SET     0x53
#define BUD_COO     0x54
#define BUD_CSR     0x55
#define BUD_RECORD  0x60
#define BUD_TUPLE   0x61
#define BUD_VARIANT 0x70
#define BUD_ASSOC   0x71

/* The back-reference marker of DG-1-18-J1, where a heap leaf's payload would
 * begin. A file containing one sets FLAG_SHARED_LEAVES, so a reader that does
 * not implement them refuses the file at the header rather than reading 0xF0
 * as a length byte. */
#define BUD_BACKREF 0xF0

#define BUD_REC_MAGIC  0x01434552u   /* "REC" 0x01 */

/* BUCHAR/1-18C. The footer index a stream writes at a clean close: the offset
 * array, then a 24-byte trailer at the very end of the file, so a reader seeks
 * 24 bytes back from the end, checks the magic, and reaches the index in one
 * further seek. */
#define BUD_FOOTER_TRAILER 24
#define BUD_FOOTER_MAGIC   0x46445542u   /* "BUDF" */

/* The two modes bucle_bud_writer_open acts on, named for what each does to a
 * file that is already there rather than for any surface word.
 *
 * BUCLE/RUNTIME-13. They were `if (mode == 0)` and its else, with the meaning
 * in the branch's comment, so a surface language could renumber its own two
 * words and quietly turn every append into a truncation. Naming them is what
 * tests/runtime/check_vocabulary_agreement.py compares a language's folded
 * ordinal against; the pairing between a word and one of these names lives in
 * that checker and in neither tree, because a language's vocabulary must not
 * enter this file (LA1) and an ordinal is an agreed interface rather than a
 * shared one. */
#define BUD_STREAM_MODE_CREATE 0  /* a new file, or an existing one replaced  */
#define BUD_STREAM_MODE_APPEND 1  /* reopen and continue the records present  */

/* The rank ceiling is what keeps every shape-sized buffer automatic. It bounds
 * the descriptor and shape buffers below - and the copies of them a stream
 * handle carries in its payload - and it is far above any rank a language
 * exposes: BUCHAR's dynarray rank is a compile-time constant in the low single
 * digits. A rank past it is refused rather than truncated. */
#define BUD_MAX_RANK 16

/* The ceilings a general descriptor tree is parsed within.
 *
 * They are the container's, and the compiler holds the same two: a type whose
 * descriptor would exceed either is refused with a located semantic diagnostic
 * long before a file exists. That is the STATIC half of DG-1-18-J2's guard -
 * the walker cannot recurse forever because the tree it walks was bounded when
 * it was built - and it is why the dynamic half below only has to catch a
 * back-reference graph, not an unbounded type.
 *
 * BUD_MAX_NODES also bounds a RECORD's field count, so the two name tables the
 * parser holds while stamping names onto children stay automatic. */
#define BUD_MAX_NODES    64
#define BUD_MAX_EXTENTS  64

/* The widest descriptor block this file will hold inline.
 *
 * BUCHAR/1-18B sized this for the two-node dense shape alone. A general tree is
 * a node stream plus a name pool, so the bound is now stated as a budget rather
 * than derived from one shape: BUD_MAX_NODES nodes at their widest fixed cost,
 * plus a name pool. Stated once so the automatic buffers that hold one - in the
 * snapshot pair, in the loader and in a stream handle's payload - cannot
 * disagree about its size. A descriptor past it is refused by the compiler, so
 * a program never reaches this file with one. */
#define BUD_DESCRIPTOR_MAX 4096

/* The scratch BUCHAR/1-28's verifying pass streams a dense payload through.
 * Fixed and on the stack, because the whole point is that verification costs no
 * allocation and no payload-sized buffer: the payload is READ TWICE instead. */
#define BUD_VERIFY_SCRATCH 4096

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
 * The lazy table build and the byte-at-a-time loop below are the form printed
 * in RFC 1952 section 8 and in the PNG specification's Annex D, both of which
 * place their sample code in the PUBLIC DOMAIN and state so in the document.
 * Naming them is the point of this paragraph: this is the only sensible
 * expression of the algorithm, so an unattributed copy of it resembles every
 * other copy, and a reader auditing where this file's code came from should
 * find the derivation written down rather than have to guess at it.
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
 * A descriptor block is a preorder node stream plus a name pool, exactly as
 * docs/references/architecture/bud_format_reference.md states it. BUCHAR/1-18B
 * wrote only the two-node shape a dense storage class needs and parsed only
 * that shape back; BUCHAR/1-18E generalizes both directions without touching a
 * single header field, which is what the reference means when it says the
 * general serializer adds nothing to the container.
 *
 * THE BLOCK IS BUILT BY THE COMPILER, NOT HERE. A descriptor describes a TYPE,
 * and a type is a compile-time fact - so the language walks it once while
 * compiling and hands the finished bytes across, exactly as it already hands
 * across an element width. This file parses a block, compares two of them, and
 * decides whether the shape they describe is one the bulk path can carry. That
 * is what keeps the last piece of type knowledge out of the container: nothing
 * below knows what a `record` is, only that node code 0x60 has children and
 * that its children's names live in the pool.
 *
 * An extent of 0 is dynamic and travels in each record; a nonzero extent is
 * fixed and is part of the schema.
 */

/* A parsed node. `extentAt` indexes the tree's shared extent vector rather than
 * carrying BUD_MAX_RANK slots inline: sixteen extents in every node would make
 * a tree too large to be the automatic it has to be here and in a stream
 * handle's payload, for the sake of a rank that is almost always 1. */
typedef struct {
  int32_t code;         /* BUD_* type code                                     */
  int32_t childCount;   /* RECORD/TUPLE field count; 1 for a container; else 0  */
  int32_t firstChild;   /* index of the first child, or -1                      */
  /* One past the last node of THIS node's subtree.
   *
   * A preorder stream does not place siblings adjacently - child k is followed
   * by the whole of its own subtree, not by child k+1 - so a sibling walk needs
   * this and cannot be `firstChild + k`. That mistake is silent for every node
   * with one child, which is every shape BUCHAR/1-18B wrote, and wrong for the
   * first record with two fields. */
  int32_t subtreeEnd;
  int32_t width;        /* ENUM width, FIXSTR capacity; 0 otherwise             */
  int32_t rank;         /* SARRAY/DARRAY/COO axis count; CSR 2; else 0          */
  int32_t extentAt;     /* index into BudTree::ext, or -1                       */
  int32_t nameOffset;   /* a RECORD field's name, carried on the CHILD          */
  int32_t nameLength;
} BudNode;

typedef struct {
  int32_t              nodeCount;
  int32_t              extentCount;
  int32_t              nameBytes;
  const unsigned char* names;      /* into the caller's descriptor block       */
  BudNode              nodes[BUD_MAX_NODES];
  int64_t              ext[BUD_MAX_EXTENTS];
} BudTree;

/* What a VALUE is, to this file: a schema plus the element width the language
 * knows and the file does not.
 *
 * Separate from the parsed tree deliberately. A tree also stands for a schema
 * PARSED FROM A FILE, and an element width is not a field of the format - it is
 * implied by the element class - so a single struct carrying both would have
 * one member meaningful in only one of its two directions. Introduced by
 * BUCHAR/1-18C, where the record reader and writer each take one argument
 * rather than six. Reduced by 1-18E to the bulk path's own vocabulary: it is
 * now DERIVED from a parsed tree by bud_dense_dest rather than passed in beside
 * one, so a dense file and a walked file are described to this container the
 * same way and only the transfer strategy differs. */
typedef struct {
  int32_t storage;
  int32_t elemClass;
  int64_t elemSize;
  int64_t rank;
  int64_t declared[BUD_MAX_RANK];   /* 0 where the language declared it dynamic */
} BudDest;

/* The canonical encoded width of a scalar node code, or 0 when the code is not
 * a scalar. This is format knowledge and belongs here: the reference fixes
 * these widths, and a language's in-memory width is compared against them to
 * decide whether a run of elements may be bulk-transferred at all. */
static int64_t bud_scalar_width(int32_t code) {
  switch (code) {
    case BUD_I8: case BUD_U8: case BUD_BOOL: case BUD_CHAR: return 1;
    case BUD_I16: case BUD_U16: return 2;
    case BUD_I32: case BUD_U32: case BUD_F32: return 4;
    case BUD_I64: case BUD_U64: case BUD_F64: case BUD_C64: return 8;
    case BUD_C128: return 16;
    default: return 0;
  }
}

/* How many children a node code declares, given the count a composite carries.
 * Returns -1 for a code this reader does not implement, which is reader
 * obligation 6's "no unknown type code appears". */
static int bud_code_arity(int32_t code, int32_t declaredCount) {
  switch (code) {
    case BUD_I8: case BUD_I16: case BUD_I32: case BUD_I64:
    case BUD_U8: case BUD_U16: case BUD_U32: case BUD_U64:
    case BUD_F32: case BUD_F64: case BUD_C64: case BUD_C128:
    case BUD_BOOL: case BUD_CHAR: case BUD_ENUM: case BUD_FIXSTR:
    case BUD_STR:
      return 0;
    case BUD_SARRAY: case BUD_DARRAY: case BUD_LIST: case BUD_SET:
    case BUD_COO: case BUD_CSR:
      return 1;
    case BUD_RECORD: case BUD_TUPLE:
      return declaredCount;
    /* BUCHAR/1-36: two children, key then value. The count is fixed by the
     * code rather than declared, exactly as a LIST's one child is. */
    case BUD_ASSOC:
      return 2;
    /* BUCHAR/1-36: as many children as it declares, like a TUPLE - a tag is
     * an index into them. */
    case BUD_VARIANT:
      return declaredCount;
    default:
      return -1;
  }
}

/* Parse one node and its subtree, preorder, appending to `t`. `at` walks the
 * block; every bound is checked before it is used.
 *
 * Recursive, and bounded by BUD_MAX_NODES rather than by trust: a block
 * claiming more nodes than the ceiling is refused before the recursion that
 * would honour the claim. That ceiling is also the compiler's, so a type whose
 * descriptor would not fit is refused with a located diagnostic long before a
 * file exists - which is the static half of DG-1-18-J2's guard. */
static int bud_parse_node(const unsigned char* block, int64_t bytes,
                          int64_t* at, BudTree* t, int32_t* out) {
  if (t->nodeCount >= BUD_MAX_NODES) return BUCLE_IO_FORMAT;
  if (*at + 1 > bytes) return BUCLE_IO_FORMAT;

  const int32_t self = t->nodeCount++;
  t->nodes[self].code = (int32_t)block[(*at)++];
  t->nodes[self].childCount = 0;
  t->nodes[self].firstChild = -1;
  t->nodes[self].subtreeEnd = self + 1;
  t->nodes[self].width = 0;
  t->nodes[self].rank = 0;
  t->nodes[self].extentAt = -1;
  t->nodes[self].nameOffset = 0;
  t->nodes[self].nameLength = 0;

  const int32_t code = t->nodes[self].code;
  int32_t declaredCount = 0;

  switch (code) {
    case BUD_ENUM: {
      /* The declared width, then the enumeration's own name. */
      if (*at + 7 > bytes) return BUCLE_IO_FORMAT;
      t->nodes[self].width = (int32_t)block[(*at)++];
      t->nodes[self].nameOffset = (int32_t)bud_get_u32(block + *at); *at += 4;
      t->nodes[self].nameLength = (int32_t)bud_get_u16(block + *at); *at += 2;
      if (t->nodes[self].nameOffset + t->nodes[self].nameLength > t->nameBytes)
        return BUCLE_IO_FORMAT;
      break;
    }
    case BUD_FIXSTR: {
      if (*at + 4 > bytes) return BUCLE_IO_FORMAT;
      t->nodes[self].width = (int32_t)bud_get_u32(block + *at); *at += 4;
      if (t->nodes[self].width < 0) return BUCLE_IO_FORMAT;
      break;
    }
    case BUD_SARRAY: case BUD_DARRAY: case BUD_COO: {
      if (*at + 1 > bytes) return BUCLE_IO_FORMAT;
      t->nodes[self].rank = (int32_t)block[(*at)++];
      if (t->nodes[self].rank < 1 || t->nodes[self].rank > BUD_MAX_RANK)
        return BUCLE_IO_FORMAT;
      if (*at + 8 * (int64_t)t->nodes[self].rank > bytes) return BUCLE_IO_FORMAT;
      if (t->extentCount + t->nodes[self].rank > BUD_MAX_EXTENTS)
        return BUCLE_IO_FORMAT;
      t->nodes[self].extentAt = t->extentCount;
      for (int32_t axis = 0; axis < t->nodes[self].rank; ++axis) {
        const int64_t e = (int64_t)bud_get_u64(block + *at); *at += 8;
        if (e < 0) return BUCLE_IO_FORMAT;
        t->ext[t->extentCount++] = e;
      }
      break;
    }
    case BUD_CSR: {
      /* CSR states two dimensions rather than a rank and an extent vector: its
       * rank is 2 by construction and saying so twice would let a file
       * disagree with itself. */
      if (*at + 16 > bytes) return BUCLE_IO_FORMAT;
      if (t->extentCount + 2 > BUD_MAX_EXTENTS) return BUCLE_IO_FORMAT;
      t->nodes[self].rank = 2;
      t->nodes[self].extentAt = t->extentCount;
      for (int i = 0; i < 2; ++i) {
        const int64_t e = (int64_t)bud_get_u64(block + *at); *at += 8;
        if (e < 0) return BUCLE_IO_FORMAT;
        t->ext[t->extentCount++] = e;
      }
      break;
    }
    /* The three codes that DECLARE how many children they have. A VARIANT
     * states its alternative count exactly as a TUPLE states its element count,
     * and its tag is an index into them (BUCHAR/1-36); an ASSOC declares
     * nothing, its two children being fixed by the code. */
    case BUD_RECORD: case BUD_TUPLE: case BUD_VARIANT: {
      if (*at + 2 > bytes) return BUCLE_IO_FORMAT;
      declaredCount = (int32_t)bud_get_u16(block + *at); *at += 2;
      if (declaredCount > BUD_MAX_NODES) return BUCLE_IO_FORMAT;
      /* An alternative-less union names nothing a tag could select. */
      if (code == BUD_VARIANT && declaredCount < 1) return BUCLE_IO_FORMAT;
      break;
    }
    default:
      break;
  }

  const int arity = bud_code_arity(code, declaredCount);
  if (arity < 0) return BUCLE_IO_FORMAT;

  /* A RECORD's field-name table sits between its count and its children, so it
   * is consumed before the recursion and stamped onto the children after. A
   * name belongs to a FIELD, and a child carrying none could not be compared
   * against a renamed one. */
  int32_t nameAt[BUD_MAX_NODES];
  int32_t nameLen[BUD_MAX_NODES];
  if (code == BUD_RECORD) {
    if (*at + 6 * (int64_t)arity > bytes) return BUCLE_IO_FORMAT;
    for (int32_t f = 0; f < arity; ++f) {
      nameAt[f] = (int32_t)bud_get_u32(block + *at); *at += 4;
      nameLen[f] = (int32_t)bud_get_u16(block + *at); *at += 2;
      /* Reader obligation 6: every name reference lies inside the pool. */
      if (nameAt[f] < 0 || nameLen[f] < 0
          || nameAt[f] + nameLen[f] > t->nameBytes)
        return BUCLE_IO_FORMAT;
    }
  }

  t->nodes[self].childCount = arity;
  if (arity > 0) t->nodes[self].firstChild = t->nodeCount;
  for (int32_t k = 0; k < arity; ++k) {
    int32_t childIndex = 0;
    const int status = bud_parse_node(block, bytes, at, t, &childIndex);
    if (status != BUCLE_IO_OK) return status;
    if (code == BUD_RECORD) {
      t->nodes[childIndex].nameOffset = nameAt[k];
      t->nodes[childIndex].nameLength = nameLen[k];
    }
  }
  t->nodes[self].subtreeEnd = t->nodeCount;

  *out = self;
  return BUCLE_IO_OK;
}

/* Parse a descriptor block into `out`. Returns BUCLE_IO_OK or BUCLE_IO_FORMAT.
 *
 * Every bound is checked before it is used. This is reader obligation 6, and it
 * runs before obligation 7 compares anything - a descriptor that does not parse
 * is refused as corrupt rather than compared node by node against a destination
 * it cannot describe. */
static int bud_parse_descriptor(const unsigned char* block, int64_t bytes,
                                BudTree* out) {
  out->nodeCount = 0;
  out->extentCount = 0;
  out->nameBytes = 0;
  out->names = 0;

  if (bytes < 8) return BUCLE_IO_FORMAT;
  const uint32_t nodeCount = bud_get_u32(block);
  const uint32_t nameBytes = bud_get_u32(block + 4);
  if (nodeCount == 0u || nodeCount > (uint32_t)BUD_MAX_NODES)
    return BUCLE_IO_FORMAT;
  if (nameBytes > (uint32_t)(bytes - 8)) return BUCLE_IO_FORMAT;

  out->nameBytes = (int32_t)nameBytes;
  /* The pool trails the node stream, so its base is known before the stream is
   * walked and a name reference can be bounds-checked as it is read. */
  const int64_t streamEnd = bytes - (int64_t)nameBytes;
  out->names = block + streamEnd;

  int64_t at = 8;
  int32_t root = 0;
  const int status = bud_parse_node(block, streamEnd, &at, out, &root);
  if (status != BUCLE_IO_OK) return status;

  /* Obligation 6's "node_count nodes are consumed exactly": the stream holds
   * one tree and nothing after it, and the count in the block agrees with the
   * count the walk produced. */
  if (at != streamEnd) return BUCLE_IO_FORMAT;
  if (out->nodeCount != (int32_t)nodeCount) return BUCLE_IO_FORMAT;
  return BUCLE_IO_OK;
}

/* Two names in two pools, byte for byte. */
static int bud_name_equal(const BudTree* a, const BudNode* an,
                          const BudTree* b, const BudNode* bn) {
  if (an->nameLength != bn->nameLength) return 0;
  for (int32_t i = 0; i < an->nameLength; ++i)
    if (a->names[an->nameOffset + i] != b->names[bn->nameOffset + i]) return 0;
  return 1;
}

/* Obligation 7, over two subtrees: is the file's schema the destination's?
 *
 * Code, arity, rank and declared width must agree exactly. An extent agrees
 * when the destination declared it dynamic - it is reconstructed - or when both
 * state the same fixed value. A destination that fixed an extent the file
 * disagrees with is refused, which is the contract's "fixed extents must match"
 * and the reason a load cannot silently reshape a `vector[float, 3]`.
 *
 * NAMES DO NOT PARTICIPATE IN THE VERDICT, and the reference is explicit about
 * why: a renamed field with an identical layout is a compatible file. They are
 * carried so a diagnostic CAN name what moved, and `mismatch` reports the
 * destination node at which the two trees first part company, so a surface that
 * grows a message channel finds the answer already computed. */
static int bud_tree_compatible(const BudTree* file, int32_t fileAt,
                               const BudTree* want, int32_t wantAt,
                               int32_t* mismatch) {
  const BudNode* f = &file->nodes[fileAt];
  const BudNode* w = &want->nodes[wantAt];

  if (f->code != w->code || f->childCount != w->childCount
      || f->rank != w->rank || f->width != w->width) {
    *mismatch = wantAt;
    return 0;
  }
  for (int32_t axis = 0; axis < f->rank; ++axis) {
    const int64_t wantExtent = want->ext[w->extentAt + axis];
    if (wantExtent == 0) continue;                 /* dynamic: reconstructed */
    if (wantExtent != file->ext[f->extentAt + axis]) {
      *mismatch = wantAt;
      return 0;
    }
  }
  int32_t fChild = f->firstChild;
  int32_t wChild = w->firstChild;
  for (int32_t k = 0; k < f->childCount; ++k) {
    if (!bud_tree_compatible(file, fChild, want, wChild, mismatch)) return 0;
    fChild = file->nodes[fChild].subtreeEnd;
    wChild = want->nodes[wChild].subtreeEnd;
  }
  return 1;
}

/* Is this file's schema the one being appended to, node for node?
 *
 * Reopening for append is NOT bud_tree_compatible's question. That one asks
 * whether a file can be READ into a destination, and it deliberately lets the
 * destination reconstruct an extent it declared dynamic. Appending has to be
 * stricter in both directions: a writer that declared an axis fixed may not
 * append to a file that left it dynamic, because the records already in the
 * file carry a shape prologue the new ones would not. */
static int bud_tree_identical(const BudTree* a, int32_t aAt,
                              const BudTree* b, int32_t bAt) {
  const BudNode* x = &a->nodes[aAt];
  const BudNode* y = &b->nodes[bAt];
  if (x->code != y->code || x->childCount != y->childCount
      || x->rank != y->rank || x->width != y->width) return 0;
  for (int32_t axis = 0; axis < x->rank; ++axis)
    if (a->ext[x->extentAt + axis] != b->ext[y->extentAt + axis]) return 0;
  if (!bud_name_equal(a, x, b, y)) return 0;
  int32_t xChild = x->firstChild;
  int32_t yChild = y->firstChild;
  for (int32_t k = 0; k < x->childCount; ++k) {
    if (!bud_tree_identical(a, xChild, b, yChild)) return 0;
    xChild = a->nodes[xChild].subtreeEnd;
    yChild = b->nodes[yChild].subtreeEnd;
  }
  return 1;
}

/* Can this tree's root be carried by the BULK path?
 *
 * The reference states the test and this is it, unchanged in meaning from
 * 1-18B: a dense or sparse storage class over a scalar element whose canonical
 * encoding equals the language's in-memory representation. `elemSize` is the
 * language's width and is the half this container cannot derive - which is
 * exactly why it is still a parameter and not a lookup.
 *
 * A root that fails this test is walked instead. Nothing else distinguishes the
 * two and no caller chooses: the descriptor decides, which is what makes the
 * fast path a property of the encoding rather than a special case somebody has
 * to remember to take. */
static int bud_dense_dest(const BudTree* t, int64_t elemSize, BudDest* out) {
  if (t->nodeCount < 2) return 0;
  const BudNode* root = &t->nodes[0];
  if (root->code != BUD_SARRAY && root->code != BUD_DARRAY
      && root->code != BUD_COO && root->code != BUD_CSR)
    return 0;
  if (root->childCount != 1) return 0;

  const BudNode* elem = &t->nodes[root->firstChild];
  const int64_t canonical = bud_scalar_width(elem->code);
  if (canonical == 0) return 0;              /* a composite element: walk it  */
  if (canonical != elemSize) return 0;       /* representations differ: walk  */

  out->storage = root->code;
  out->elemClass = elem->code;
  out->elemSize = elemSize;
  out->rank = root->rank;
  for (int64_t axis = 0; axis < BUD_MAX_RANK; ++axis) out->declared[axis] = 0;
  for (int32_t axis = 0; axis < root->rank; ++axis)
    out->declared[axis] = t->ext[root->extentAt + axis];
  return 1;
}

/* ── transfer helpers ───────────────────────────────────────────────────────
 *
 * Every failure below distinguishes a device fault from a malformed file. A
 * short write is the device (BUCLE_IO_FULL is what a full disk reports through
 * bucle_rt_io_category); a short read at a place the format says bytes must
 * exist is the file. */

/* The category a failed CRT call reported, never BUCLE_IO_OK: a door that
 * failed and left errno clear is still a failure, and reporting success for it
 * would be the one lie this whole error model exists to prevent. */
static int bud_device_category(void) {
  const int category = bucle_rt_io_category();
  return category == BUCLE_IO_OK ? BUCLE_IO_DEVICE : category;
}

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

/* Accept a compiler-built descriptor block and derive the bulk path's view of
 * it.
 *
 * BUCHAR/1-18E moved descriptor CONSTRUCTION to the compiler, so every entry
 * point below receives a finished block rather than the handful of scalars a
 * dense shape used to be described by. This is the one place that turns those
 * bytes back into the vocabulary the bulk transfer speaks, and it is also the
 * place that refuses a block describing a shape the bulk path cannot carry -
 * which for these entry points is a CALL error rather than a file error: the
 * compiler selects the strategy, so a walked descriptor arriving here means the
 * two disagreed, not that anything is wrong with a file. */
static int bud_accept_descriptor(const uint8_t* descriptor, int64_t descriptorBytes,
                                 int64_t elemSize, BudTree* tree, BudDest* dest) {
  if (!descriptor || descriptorBytes <= 0
      || descriptorBytes > BUD_DESCRIPTOR_MAX)
    return BUCLE_IO_INVALID;
  const int status = bud_parse_descriptor((const unsigned char*)descriptor,
                                          descriptorBytes, tree);
  if (status != BUCLE_IO_OK) return status;
  if (!bud_dense_dest(tree, elemSize, dest)) return BUCLE_IO_INVALID;
  return BUCLE_IO_OK;
}

/* Write one whole value as a SNAPSHOT.
 *
 * `shape` carries the ACTUAL extents; the descriptor carries the schema's, with
 * 0 where the language declared the extent dynamic. The two differ exactly
 * where a dynamic extent's value has to travel in the record instead of the
 * header.
 */
int64_t bucle_bud_save(const char* path,
                       const uint8_t* descriptor, int64_t descriptorBytes,
                       int64_t elemSize,
                       const int64_t* shape,
                       void* values, int64_t count,
                       const int64_t* index0, int64_t index0Count,
                       const int64_t* index1, int64_t index1Count) {
  if (!path || elemSize <= 0 || !shape) return BUCLE_IO_INVALID;
  if (count < 0 || (count > 0 && !values)) return BUCLE_IO_INVALID;

  BudTree tree;
  BudDest value;
  {
    const int accepted = bud_accept_descriptor(descriptor, descriptorBytes,
                                               elemSize, &tree, &value);
    if (accepted != BUCLE_IO_OK) return (int64_t)accepted;
  }

  BudRecordRuns record;
  const int assembled = bud_assemble_runs(&record, &value, shape, values, count,
                                          index0, index0Count,
                                          index1, index1Count);
  if (assembled != BUCLE_IO_OK) return assembled;
  const int64_t payloadBytes = record.payloadBytes;

  BucleRtFile* stream = bucle_rt_file_open(path, BUCLE_RT_FILE_MODE_TRUNCATE);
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

/* Obligation 8's payload checksum, computed WITHOUT a destination.
 *
 * BUCHAR/1-28. The dense path's transfer reads straight into the destination,
 * so a payload checksummed on the way in is checksummed after it has already
 * been written - and a heap destination has been RESIZED before that, so the
 * previous contents are gone whatever the verdict. The format reference
 * promises the opposite: nothing in the destination is mutated before the
 * record's obligations pass.
 *
 * The promise is bought with an extra sequential READ rather than with a
 * payload-sized buffer or a per-element loop, either of which would give up the
 * property the fast path exists for. The stream is left positioned wherever the
 * pass stopped; the caller seeks back.
 */
static int bud_verify_payload(BucleRtFile* stream, int64_t payloadBytes,
                              uint32_t stored) {
  unsigned char scratch[BUD_VERIFY_SCRATCH];
  uint32_t crc = 0xFFFFFFFFu;
  int64_t left = payloadBytes;
  bud_crc_init();
  while (left > 0) {
    const int64_t take = left < BUD_VERIFY_SCRATCH ? left : BUD_VERIFY_SCRATCH;
    const int status = bud_read_all(stream, scratch, take);
    if (status != BUCLE_IO_OK) return status;
    for (int64_t i = 0; i < take; ++i)
      crc = kBudCrcTable[(crc ^ scratch[i]) & 0xFFu] ^ (crc >> 8);
    left -= take;
  }
  return (crc ^ 0xFFFFFFFFu) == stored ? BUCLE_IO_OK : BUCLE_IO_FORMAT;
}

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

  /* THE PAYLOAD IS VERIFIED BEFORE IT IS READ, by reading it twice
   * (BUCHAR/1-28). The first pass streams it through a fixed stack scratch and
   * proves obligation 8's checksum; the second is the bulk transfer below,
   * unchanged and with no checksum arithmetic on it at all. Between them the
   * stream seeks back to where the payload began.
   *
   * A mismatch reports io_format having touched nothing - not the destination's
   * bytes and, for a heap destination, not its extents either. */
  const int64_t payloadAt = (status == BUCLE_IO_OK)
                                ? bucle_rt_file_tell(stream) : -1;
  if (status == BUCLE_IO_OK && payloadAt < 0) status = bud_device_category();
  if (status == BUCLE_IO_OK)
    status = bud_verify_payload(stream, payloadBytes,
                                bud_get_u32(prologue + 16));
  if (status == BUCLE_IO_OK
      && bucle_rt_file_seek(stream, payloadAt, BUCLE_RT_SEEK_SET))
    status = bud_device_category();

  /* The shape prologue, which is what a dynamic extent travels in. Reading it
   * before the reshape is what lets the destination be sized from the file. */
  int64_t actual[BUD_MAX_RANK];
  for (int64_t axis = 0; axis < rank; ++axis) actual[axis] = declared[axis];
  int64_t consumed = 0;

  if (status == BUCLE_IO_OK) {
    for (int64_t axis = 0; axis < rank && status == BUCLE_IO_OK; ++axis) {
      if (declared[axis] != 0) continue;
      unsigned char slot[8];
      status = bud_read_all(stream, slot, 8);
      if (status != BUCLE_IO_OK) break;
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
   * per-element work, whatever the element count is - and, since 1-28, no
   * checksum arithmetic either, because the verifying pass above has already
   * proved these bytes are the bytes that were written. */
  if (status == BUCLE_IO_OK && index0Count > 0) {
    if (!dstIndex0) status = BUCLE_IO_INVALID;
    else status = bud_read_all(stream, dstIndex0, 8 * index0Count);
  }
  if (status == BUCLE_IO_OK && index1Count > 0) {
    if (!dstIndex1) status = BUCLE_IO_INVALID;
    else status = bud_read_all(stream, dstIndex1, 8 * index1Count);
  }
  if (status == BUCLE_IO_OK && count > 0)
    status = bud_read_all(stream, dstValues, count * elemSize);

  /* The trailing length, which the verifying pass did not consume. */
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
                       const uint8_t* descriptor, int64_t descriptorBytes,
                       int64_t elemSize,
                       void* values, int64_t capacity,
                       void* owner, void* reshape) {
  if (!path || elemSize <= 0) return BUCLE_IO_INVALID;

  /* The DESTINATION's descriptor, parsed before the file is opened: a call this
   * container cannot serve is a call error, and diagnosing it after a failed
   * open would report the file's problem instead of the program's. */
  BudTree want;
  BudDest dest;
  {
    const int accepted = bud_accept_descriptor(descriptor, descriptorBytes,
                                               elemSize, &want, &dest);
    if (accepted != BUCLE_IO_OK) return (int64_t)accepted;
  }

  BucleRtFile* stream = bucle_rt_file_open(path, BUCLE_RT_FILE_MODE_READ);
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

  /* 5 and 6: the descriptor, its checksum, and its parse.
   *
   * `block` is function-scoped because `fileTree`'s name pool points into it
   * and obligation 7 below compares names out of both trees. A block scoped to
   * the parse alone would leave those references dangling at exactly the step
   * that reads them. */
  BudTree fileTree;
  unsigned char block[BUD_DESCRIPTOR_MAX];
  if (status == BUCLE_IO_OK) {
    const uint32_t fileDescriptorBytes = bud_get_u32(header + 20);
    const uint64_t descriptorOffset = bud_get_u64(header + 24);
    if (descriptorOffset != (uint64_t)BUD_HEADER_BYTES
        || fileDescriptorBytes > (uint32_t)sizeof block) {
      status = BUCLE_IO_FORMAT;
    } else {
      status = bud_read_all(stream, block, (int64_t)fileDescriptorBytes);
      if (status == BUCLE_IO_OK
          && bud_crc(block, (int64_t)fileDescriptorBytes)
               != bud_get_u32(header + 32))
        status = BUCLE_IO_FORMAT;
      if (status == BUCLE_IO_OK)
        status = bud_parse_descriptor(block, (int64_t)fileDescriptorBytes,
                                      &fileTree);
    }
  }

  /* 7: is this file's schema the destination's? */
  if (status == BUCLE_IO_OK) {
    int32_t mismatch = 0;
    if (!bud_tree_compatible(&fileTree, 0, &want, 0, &mismatch))
      status = BUCLE_IO_FORMAT;
  }

  /* 8, 9 and 9b, over the single record a snapshot holds. */
  if (status == BUCLE_IO_OK)
    status = bud_read_one_record(stream, &dest, values, capacity, owner, reshape);

  bucle_rt_file_close(stream);
  return (int64_t)status;
}

/* ══ BUCHAR/1-18E - the general walk ════════════════════════════════════════
 *
 * Everything above transfers a value whose payload is one contiguous run whose
 * size the container can predict. This is the other half: a value whose payload
 * it cannot, because a `string`, a `list` or a `set` carries a length that is
 * data rather than schema.
 *
 * WHAT WALKS, AND WHAT DOES THE WALKING. Not this file. A per-type function
 * `__bud_witness_<T>(i64 op, i8* slot, i8* walk)` is emitted by the compiler
 * from a compile-time structural walk of the type - the third instance of a
 * pattern core already emits for ARC elements (`__arc_elem_witness_<T>`) and
 * for set keys (`__set_key_witness_<T>`) - and it is the witness that knows
 * where a field sits and how a collection is resized. This file supplies the
 * primitives it calls: move these bytes, transfer this count, transfer this
 * string. Nothing here is discovered at run time, so the 1-18B constraint
 * against a "reflective per-element serializer" is honoured exactly: what that
 * was protecting against is a runtime inspecting metadata per element, and this
 * is its opposite.
 *
 * THE DENSE PATH IS UNTOUCHED. A descriptor whose root is a dense or sparse
 * storage class over a scalar of matching width never reaches here -
 * bud_dense_dest accepts it and the bulk transfer above carries it in one read
 * or write. The reference requires that ("a walker that visits a million
 * doubles one at a time is a defect here even though it produces identical
 * bytes"), and the compiler enforces it by choosing the entry point.
 *
 * WHY THE READ DIRECTION STREAMS RATHER THAN BUFFERS. A walked payload's size
 * is not known until the walk has produced it, so the checksum cannot be
 * verified before the value is rebuilt. Buffering the payload would restore
 * that order at the cost of one payload-sized allocation per record, and it is
 * not needed: the walk reconstructs into a TEMPORARY of the destination's type
 * and the language commits it only on success, releasing a half-built value
 * through that type's own ARC witness otherwise. Reader obligation 9 therefore
 * holds exactly as written - "a failed load leaves its destination as it found
 * it" - with no buffer at all.
 *
 * WHY THE WRITE DIRECTION PATCHES RATHER THAN MEASURES. A frame states its
 * payload length before its payload. The alternatives were a measuring pass -
 * walking the value twice, and rolling the identity table back between the two
 * so the second pass makes the same back-reference decisions as the first - or
 * a payload buffer. Both cost more than a seek: the prologue is written with a
 * placeholder, the payload is streamed, and the prologue is patched from the
 * walk's own running totals. Every stream this file writes is a seekable file,
 * and the header rewrite at a stream's close already depends on that.
 */

/* The compiler-emitted per-type walker. `op` is 0 to write and 1 to read. */
typedef void (*BudWitnessFn)(int64_t op, void* slot, void* walk);

/* One record's payload, in flight.
 *
 * STATUS IS LATCHED AND EVERY PRIMITIVE IS A NO-OP ONCE IT IS SET. That is what
 * lets an emitted witness be straight-line code with no error branch after
 * every field: a failure part-way through a record stops moving bytes, the walk
 * runs to its end doing nothing, and the caller reads the status once. A check
 * between every field would double the size of every witness to buy nothing,
 * because there is no partial record to salvage either way.
 */
typedef struct BudWalk {
  BucleRtFile* stream;
  int32_t   writing;
  int32_t   status;        /* latched; the first failure wins                 */
  uint32_t  crc;           /* the running register, finalized by the caller   */
  int64_t   moved;         /* payload bytes transferred so far                */
  int64_t   limit;         /* read side: payload_bytes the frame declared     */
  int32_t   shared;        /* a back-reference was emitted or resolved        */
  void**    leaves;        /* DG-1-18-J1's identity table                     */
  int64_t   leafCount;
  int64_t   leafCap;
  unsigned char* scratch;  /* one reusable staging buffer per walk            */
  int64_t   scratchCap;
} BudWalk;

/* DG-1-18-J2's dynamic guard is bucle_bud_walk_bound and the frame check in
 * bud_walk_read_record, and it used to be a recursion DEPTH ceiling of 256.
 *
 * The ceiling could not fire, and BUCHAR/1-18F removed it rather than restate
 * it. The emitted bracket it counted was entered once per WITNESS call, so it
 * measured the type's nesting, which BUD_MAX_NODES bounds at 64; and the case
 * it was written for - a file whose back-references form a cycle - never
 * recursed at all, because resolving a back-reference installs a pointer. A
 * guard that cannot fire is worse than none, because it reads as a discharged
 * obligation.
 *
 * What a damaged file does control is how many elements it claims and how long
 * it says its record is. Both are now bounded before anything is built from
 * them, both refuse with BUCLE_IO_FORMAT, and both are proved by a committed
 * fixture - which is what the obligation asked for. */

static void bud_walk_fail(BudWalk* w, int category) {
  if (category != BUCLE_IO_OK && w->status == BUCLE_IO_OK)
    w->status = (int32_t)category;
}

/* Move `bytes` between the stream and `slot`, accumulating the payload
 * checksum. The one primitive every other is built on. */
static void bud_walk_move(BudWalk* w, void* slot, int64_t bytes) {
  if (w->status != BUCLE_IO_OK || bytes <= 0) return;
  if (w->writing) {
    const int status = bud_write_all(w->stream, slot, bytes);
    if (status != BUCLE_IO_OK) { bud_walk_fail(w, status); return; }
  } else {
    /* Obligation 9's bound, applied per primitive rather than once. A walked
     * payload's length is not predictable, so "the payload is exactly as long
     * as its schema says" becomes "no primitive reads past the length the frame
     * declared". A file claiming a longer string than its own frame holds is
     * refused here instead of consuming the next record's bytes. */
    if (w->moved + bytes > w->limit) {
      bud_walk_fail(w, BUCLE_IO_FORMAT);
      return;
    }
    const int status = bud_read_all(w->stream, slot, bytes);
    if (status != BUCLE_IO_OK) { bud_walk_fail(w, status); return; }
  }
  bud_crc_init();
  {
    const unsigned char* p = (const unsigned char*)slot;
    uint32_t c = w->crc;
    for (int64_t i = 0; i < bytes; ++i)
      c = kBudCrcTable[(c ^ p[i]) & 0xFFu] ^ (c >> 8);
    w->crc = c;
  }
  w->moved += bytes;
}

/* A u64 in the payload's own little-endian form, never a host integer copied
 * byte-wise: design rule 2, and the reason a big-endian port needs no change
 * here. */
static void bud_walk_u64(BudWalk* w, int64_t* value) {
  unsigned char slot[8];
  if (w->writing) bud_put_u64(slot, (uint64_t)*value);
  bud_walk_move(w, slot, 8);
  if (!w->writing && w->status == BUCLE_IO_OK) {
    const int64_t v = (int64_t)bud_get_u64(slot);
    if (v < 0) { bud_walk_fail(w, BUCLE_IO_FORMAT); return; }
    *value = v;
  }
}

/* One reusable staging buffer per walk, grown on demand.
 *
 * A string is reconstructed through bucle_string_arc_from_bytes, which takes a
 * byte run rather than handing back an uninitialized payload to read into, so
 * the bytes have to land somewhere first. Keeping ONE buffer on the walk makes
 * that an amortized nothing - a record with ten thousand strings grows it to
 * the longest of them and reuses it - where a buffer per string would be a
 * malloc/free pair per element. */
static unsigned char* bud_walk_scratch(BudWalk* w, int64_t bytes) {
  if (bytes <= w->scratchCap) return w->scratch;
  int64_t next = w->scratchCap > 0 ? w->scratchCap : 64;
  while (next < bytes) next *= 2;
  w->scratch = (unsigned char*)bucle_rt_realloc_checked(w->scratch, next, 1,
                                                        "bud.walk.scratch");
  w->scratchCap = next;
  return w->scratch;
}

/* ── the identity table (DG-1-18-J1) ────────────────────────────────────────
 *
 * Two elements of one list may hold the SAME pointer, because copy-in on a heap
 * leaf retains rather than clones. A naive walk writes the payload twice and
 * the reader materializes two independent objects.
 *
 * WHETHER THAT MATTERS DEPENDS ON WHETHER THE LEAF IS MUTABLE, and the
 * reference says so in as many words. A `string` is immutable, so a shared one
 * and a copied one behave identically and the sharing is unobservable - which
 * is why a string is written by value here and costs no table entry. A `list`
 * or a `set` is mutable and shared by retain, so writing it twice would
 * silently split one object into two and change program meaning on reload:
 * mutating one element would no longer be visible through the other. Those are
 * the leaves the table carries.
 *
 * The reference permits exactly this reading - a writer MAY emit a
 * back-reference where a heap leaf's payload would begin - and the narrower
 * table is also what keeps the lookup honest: a linear scan over the distinct
 * nested COLLECTIONS in one record is a handful of comparisons, where a scan
 * over every string in a hundred-thousand-element list would be quadratic.
 *
 * The table lives on the walk, which lives on the writer handle for a stream,
 * so it is never a runtime-global (DG-1-18-D). */

static int64_t bud_walk_leaf_id(BudWalk* w, void* leaf) {
  for (int64_t i = 0; i < w->leafCount; ++i)
    if (w->leaves[i] == leaf) return i;
  return -1;
}

static int64_t bud_walk_leaf_add(BudWalk* w, void* leaf) {
  if (w->leafCount >= w->leafCap) {
    int64_t next = w->leafCap > 0 ? w->leafCap * 2 : 16;
    w->leaves = (void**)bucle_rt_realloc_checked(w->leaves, next, sizeof(void*),
                                                 "bud.walk.identity");
    w->leafCap = next;
  }
  w->leaves[w->leafCount] = leaf;
  return w->leafCount++;
}

static void bud_walk_begin(BudWalk* w, BucleRtFile* stream, int writing,
                           int64_t limit) {
  w->stream = stream;
  w->writing = writing;
  w->status = BUCLE_IO_OK;
  w->crc = 0xFFFFFFFFu;
  w->moved = 0;
  w->limit = limit;
  w->shared = 0;
  /* The identity table is per RECORD, not per file, and that is a deliberate
   * narrowing of the reference's "counting from 0 across this file's payload
   * stream". A stream's records are independently readable - the whole point of
   * the footer index is that record 40 000 is reachable without reading 39 999
   * - so a back-reference into an earlier record would make a seekable format
   * sequential. Sharing is preserved WITHIN a record, which is where a value's
   * own aliasing lives. */
  w->leafCount = 0;
}

static void bud_walk_free(BudWalk* w) {
  if (w->leaves) bucle_rt_free(w->leaves);
  if (w->scratch) bucle_rt_free(w->scratch);
  w->leaves = 0;
  w->leafCount = 0;
  w->leafCap = 0;
  w->scratch = 0;
  w->scratchCap = 0;
}

static void bud_walk_init(BudWalk* w) {
  w->stream = 0;
  w->writing = 0;
  w->status = BUCLE_IO_OK;
  w->crc = 0xFFFFFFFFu;
  w->moved = 0;
  w->limit = 0;
  w->shared = 0;
  w->leaves = 0;
  w->leafCount = 0;
  w->leafCap = 0;
  w->scratch = 0;
  w->scratchCap = 0;
}

/* ── the primitives an emitted witness calls ────────────────────────────────
 *
 * These are the whole of the interface between a compiled walker and this
 * container. Each is neutral: it names no language type, and it learns a
 * layout only by being handed an address and a width the compiler computed.
 */

/* A run of raw bytes at `slot`: one scalar, one fixed string's inline storage,
 * or a whole contiguous run of POD elements. The dense fast path INSIDE a
 * walked value is this call with a large width - an `array[float, 1000]` field
 * of a record moves in one transfer, not in a thousand. */
void bucle_bud_walk_bytes(void* walk, void* slot, int64_t bytes) {
  bud_walk_move((BudWalk*)walk, slot, bytes);
}

/* A FIXED STRING, whose stated length is bounded by its CAPACITY.
 *
 * BUCHAR/1-28D found this by handing the walked reader a `string[8]` whose
 * payload stated length 9. It used to be one raw move of `4 + capacity` bytes -
 * the format's u32 length followed by the capacity block, which is the language's
 * inline representation exactly - so the length landed verbatim and the load
 * reported success. The destination then claimed nine characters in an
 * eight-byte buffer, and the first operation that trusted the length read past
 * it; with a length of a megabyte the program died. A file made a
 * correctly-written program crash after a load that said io_success, which is
 * the whole class of failure this container exists to prevent.
 *
 * The bound is the SCHEMA'S, not the frame's, and that is what makes this its
 * own primitive rather than a use of bucle_bud_walk_bound. A `string`'s length
 * can be anything the record has room for, so bucle_bud_walk_str bounds it by
 * the bytes left; a `string[n]`'s length cannot exceed n whatever the record
 * holds, because the capacity travels in the descriptor and the compiler passes
 * it in here. Refusing at the capacity is therefore strictly sharper than any
 * frame arithmetic could be, and it is the same question the format reference
 * asks of a FIXSTR - "unused bytes zeroed", over `capacity` of them.
 *
 * The write direction moves the same bytes it always did. A length past the
 * capacity there would be a violated invariant of the language's own value
 * rather than a lie in a file, so it is refused too, in the direction where the
 * program can still be told. */
void bucle_bud_walk_fixstr(void* walk, void* slot, int64_t capacity) {
  BudWalk* w = (BudWalk*)walk;
  unsigned char* base = (unsigned char*)slot;
  if (w->status != BUCLE_IO_OK) return;
  if (capacity < 0) { bud_walk_fail(w, BUCLE_IO_INVALID); return; }

  /* The length field first, in whichever direction, so that reading can refuse
   * before the capacity block is moved and writing cannot emit a payload this
   * reader would decline. */
  bud_walk_move(w, base, 4);
  if (w->status != BUCLE_IO_OK) return;
  if ((int64_t)bud_get_u32(base) > capacity) {
    bud_walk_fail(w, BUCLE_IO_FORMAT);
    return;
  }
  bud_walk_move(w, base + 4, capacity);
}

/* A scalar the language holds WIDER than the format encodes it.
 *
 * `char` is the case that exists: BUCHAR keeps one in eight bytes, because
 * `char` is not in the integer family and so takes `bir_type`'s i64 arm, while
 * the format's CHAR is one byte. A raw byte move would transfer eight bytes and
 * describe them as one.
 *
 * Both directions rely on the payload being little-endian, which it is by
 * definition: the low `fileWidth` bytes of the slot are the value. The read
 * direction clears the whole slot first, so the bytes above the encoded ones
 * are zero rather than whatever the slot held - which is what makes this exact
 * for an unsigned value and is why a signed narrowing does not use this door.
 * No scalar needs one today: every signed narrow integer is stored at its own
 * declared width and moves as raw bytes. */
void bucle_bud_walk_narrow(void* walk, void* slot, int64_t storageWidth,
                           int64_t fileWidth) {
  BudWalk* w = (BudWalk*)walk;
  if (w->status != BUCLE_IO_OK) return;
  if (storageWidth < fileWidth || fileWidth <= 0) {
    bud_walk_fail(w, BUCLE_IO_INVALID);
    return;
  }
  if (!w->writing) {
    unsigned char* p = (unsigned char*)slot;
    for (int64_t i = 0; i < storageWidth; ++i) p[i] = 0;
  }
  bud_walk_move(w, slot, fileWidth);
}

/* An element or byte count. Writing returns what it was given; reading returns
 * what the file said, which is what a collection is then resized to. */
int64_t bucle_bud_walk_count(void* walk, int64_t count) {
  BudWalk* w = (BudWalk*)walk;
  int64_t value = count;
  bud_walk_u64(w, &value);
  if (w->status != BUCLE_IO_OK) return 0;
  return value;
}

/* Bound an element count against the bytes the frame has left, before anything
 * is built from it. DG-1-18-J2's guard, anchored where a damaged file can
 * actually reach it (BUCHAR/1-18F).
 *
 * WHY THIS IS THE BOUND AND NOT A CONSTANT. Every element of every collection
 * this format encodes costs at least one byte of payload - the smallest is a
 * one-byte scalar, and a nested collection is at minimum its presence tag - so
 * a count larger than the bytes remaining in this record describes a payload
 * the file does not contain. A ceiling picked as a number would either refuse a
 * legitimate ten-million-element list or admit a fabricated one; this refuses
 * exactly the counts no file of this size can honour, and it needs to know
 * nothing about the type being read.
 *
 * It is the count that has to be checked rather than the allocation it leads
 * to, because the allocation is the LANGUAGE's: a witness resizes a collection
 * through its own runtime, whose checked doors abort the program on a request
 * they cannot serve. That is right for a program that asked for too much and
 * wrong for a file that lied, and a container may not turn the second into the
 * first (DG-1-18-C). Returning 0 on refusal keeps the latched-no-op discipline:
 * the witness tests bucle_bud_walk_failed and rebuilds nothing.
 *
 * Writing is unbounded, because a count being written is a property of a value
 * that exists. */
int64_t bucle_bud_walk_bound(void* walk, int64_t count, int64_t factor) {
  BudWalk* w = (BudWalk*)walk;
  if (w->status != BUCLE_IO_OK) return 0;
  if (count < 0 || factor < 0) { bud_walk_fail(w, BUCLE_IO_FORMAT); return 0; }
  /* The product is formed HERE rather than by the caller, because a rank-N
   * shape multiplies extents the file chose and a wrapped product is a small
   * positive number that every later check would accept. */
  if (factor != 0 && count > 0x7FFFFFFFFFFFFFFFll / factor) {
    bud_walk_fail(w, BUCLE_IO_FORMAT);
    return 0;
  }
  const int64_t total = count * factor;
  if (!w->writing && total > w->limit - w->moved) {
    bud_walk_fail(w, BUCLE_IO_FORMAT);
    return 0;
  }
  return total;
}

/* Has this walk already failed? The witness needs this in exactly one place -
 * before it acts on a COUNT it just read, because a count of zero from a failed
 * read and a genuine zero are indistinguishable, and resizing a collection to a
 * garbage length is the one thing a latched no-op cannot make harmless. */
int64_t bucle_bud_walk_failed(void* walk) {
  return ((BudWalk*)walk)->status != BUCLE_IO_OK ? 1 : 0;
}

/* A VARIANT's discriminator, bounded against the alternatives its type has
 * (BUCHAR/1-36). The exact analogue of bucle_bud_walk_bound, and it exists for
 * the same reason: a witness may not branch on a number a file chose.
 *
 * The tag is an INDEX into the descriptor node's children, so a tag outside
 * [0, count) names an alternative the type does not have. Selecting on one
 * would read the bytes of whatever alternative the jump landed in - a type
 * confusion the checksums cannot see, because the payload bytes are perfectly
 * valid for the type the file was written from and merely wrong for this one.
 *
 * Returns 0 on refusal, which is a legitimate tag, so a witness must test
 * bucle_bud_walk_failed before it acts - the same contract bucle_bud_walk_count
 * carries, and for the same reason: 0 is indistinguishable from a genuine
 * first alternative.
 *
 * Writing is unbounded, because a tag being written is a property of a value
 * that exists. */
int64_t bucle_bud_walk_tag(void* walk, int64_t tag, int64_t count) {
  BudWalk* w = (BudWalk*)walk;
  if (w->status != BUCLE_IO_OK) return 0;
  int64_t value = tag;
  bud_walk_u64(w, &value);
  if (w->status != BUCLE_IO_OK) return 0;
  if (!w->writing && (value < 0 || value >= count)) {
    bud_walk_fail(w, BUCLE_IO_FORMAT);
    return 0;
  }
  return value;
}

/* A `string` leaf. `slot` is the address of the language's string handle.
 *
 * Reachable at all only because of the ARC-string adapter protocol of
 * bucle_rt_string.h: BUCLE declares the five functions and the owning language
 * defines them, so this reads and reconstructs a BUCHAR string without knowing
 * one thing about BUCHAR. That is why a string is a leaf this container carries
 * and a list is one the witness has to walk - there is a neutral protocol for
 * the first and not yet for the second.
 *
 * The read direction installs the new payload at +1 and releases whatever the
 * slot held, which is copyin_arc_decl_value's discipline and J3's obligation. */
void bucle_bud_walk_str(void* walk, void* slot) {
  BudWalk* w = (BudWalk*)walk;
  if (w->status != BUCLE_IO_OK) return;
  void** handle = (void**)slot;

  if (w->writing) {
    void* s = *handle;
    int64_t length = s ? bucle_string_arc_length(s) : 0;
    bud_walk_u64(w, &length);
    if (w->status != BUCLE_IO_OK) return;
    if (length > 0) bud_walk_move(w, bucle_string_arc_data(s), length);
    return;
  }

  int64_t length = 0;
  bud_walk_u64(w, &length);
  if (w->status != BUCLE_IO_OK) return;
  /* The length is bounded by the frame before a byte is allocated on its word,
   * which is the half of obligation 9 a streamed walk can still keep in full:
   * a corrupt length cannot make the program allocate gigabytes. */
  if (w->moved + length > w->limit) { bud_walk_fail(w, BUCLE_IO_FORMAT); return; }

  unsigned char* bytes = length > 0 ? bud_walk_scratch(w, length + 1) : 0;
  if (length > 0) {
    bud_walk_move(w, bytes, length);
    if (w->status != BUCLE_IO_OK) return;
    bytes[length] = 0;
  }
  void* built = bucle_string_arc_from_bytes(length > 0 ? (const char*)bytes : "",
                                            length);
  void* previous = *handle;
  *handle = built;
  if (previous) bucle_arc_release(previous);
}

/* A mutable heap leaf's identity, per DG-1-18-J1.
 *
 * WRITE: answers -1 when the leaf is new, having entered it into the table, and
 * its ordinal when it has been written before - in which case the marker and
 * the ordinal have already been emitted and the witness must not walk it again.
 * READ: answers -1 for a leaf whose payload follows, and the ordinal of a
 * back-reference for one that does not.
 *
 * A null leaf is never a back-reference: it has no payload to share. */
int64_t bucle_bud_walk_shared(void* walk, void* leaf) {
  BudWalk* w = (BudWalk*)walk;
  if (w->status != BUCLE_IO_OK) return -1;

  if (w->writing) {
    if (!leaf) { unsigned char tag = 0; bud_walk_move(w, &tag, 1); return -1; }
    const int64_t seen = bud_walk_leaf_id(w, leaf);
    if (seen >= 0) {
      /* A REPEAT IS DECLINED RATHER THAN ENCODED (BUCHAR/1-18F). Emitting the
       * back-reference here would write a file this reader refuses below, which
       * is the one outcome worse than declining: a save that reports success
       * and a load that reports io_format. The category is io_invalid because
       * the fault is in the VALUE handed to the call, not in any file.
       *
       * Unreachable from BUCHAR today - collection copy-in deep-clones a
       * collection leaf, so no two slots of one value hold one pointer - and
       * the table still earns its place by terminating the walk of a value that
       * did share, instead of following it forever. */
      bud_walk_fail(w, BUCLE_IO_INVALID);
      return -1;
    }
    unsigned char tag = 1;
    bud_walk_move(w, &tag, 1);
    (void)bud_walk_leaf_add(w, leaf);
    return -1;
  }

  unsigned char tag = 0;
  bud_walk_move(w, &tag, 1);
  if (w->status != BUCLE_IO_OK) return -1;
  if (tag == (unsigned char)BUD_BACKREF) {
    /* RESERVED IN THE FORMAT, DECLINED BY THIS READER (BUCHAR/1-18F).
     *
     * DG-1-18-J1 promised that two elements holding one pointer still hold one
     * pointer after a reload. This container cannot keep that promise, and the
     * reason is not in this file: a collection is rebuilt through the owning
     * language's own insertion, and an insertion COPIES IN - deep-cloning a
     * collection leaf - so two elements installed from one object come back as
     * two objects whatever the file said. Worse, the object a back-reference
     * would name is the staging value the insertion cloned and then released,
     * so resolving one retained freed memory.
     *
     * The encoding stays reserved in the format reference, because the promise
     * is deliverable by a language whose insertion can adopt rather than copy,
     * and that language's phase owns both halves of it. Until then a file
     * carrying one is refused where a reader can still say why. */
    bud_walk_fail(w, BUCLE_IO_FORMAT);
    return -1;
  }
  if (tag != 0 && tag != 1) { bud_walk_fail(w, BUCLE_IO_FORMAT); return -1; }
  return -1;
}

/* THE READ SIDE OF THE IDENTITY TABLE IS GONE (BUCHAR/1-28), and the two entry
 * points that served it with it: `bucle_bud_walk_shared_at`, which resolved a
 * back-reference to the object it named, and `bucle_bud_walk_shared_note`,
 * which registered a leaf the reader had just built so a later one could.
 *
 * 1-18F made this reader decline every back-reference, for a reason that is a
 * property of the language rather than of the format: a collection is rebuilt
 * through the owning language's own insertion, an insertion copies in, and a
 * copy-in deep-clones a collection leaf. `shared_at` therefore had no caller at
 * all from that phase onward, and `shared_note` had one - the emitted witness
 * registered every collection of every record - whose entries nothing ever
 * looked up. That was a per-record allocation with no reader.
 *
 * The WRITE side's table stays, above, in bucle_bud_walk_shared. It is what
 * detects a repeat and reports BUCLE_IO_INVALID, so that no writer here can
 * produce a file this reader refuses, and what terminates the walk of a value
 * that really does share a leaf instead of following it forever.
 *
 * The phase that delivers DG-1-18-J1 - which needs an insertion that can adopt
 * a leaf rather than copy it, a language capability - restores the read half
 * with the semantics it decides on. Keeping a dead symbol against that day
 * would be speculative, and a symbol nothing calls is a symbol nothing keeps
 * honest. */

/* ── one walked record, framed ──────────────────────────────────────────── */

/* Write one framed record whose payload a witness produces.
 *
 * The prologue is written with a placeholder length and checksums, the payload
 * is streamed, and the prologue is patched from the walk's own totals. See the
 * section header for why this beats a measuring pass and a payload buffer. */
static int bud_walk_write_record(BucleRtFile* stream, BudWalk* w,
                                 void* value, void* witness,
                                 int64_t* payloadBytesOut) {
  const int64_t frameAt = bucle_rt_file_tell(stream);
  if (frameAt < 0) return bud_device_category();

  unsigned char prologue[BUD_FRAME_PROLOGUE];
  bud_put_u32(prologue, BUD_REC_MAGIC);
  bud_put_u64(prologue + 4, 0u);
  bud_put_u32(prologue + 12, 0u);
  bud_put_u32(prologue + 16, 0u);
  int status = bud_write_all(stream, prologue, BUD_FRAME_PROLOGUE);
  if (status != BUCLE_IO_OK) return status;

  bud_walk_begin(w, stream, 1, 0);
  ((BudWitnessFn)witness)(0 /* write */, value, (void*)w);
  if (w->status != BUCLE_IO_OK) return w->status;

  const int64_t payloadBytes = w->moved;
  unsigned char epilogue[BUD_FRAME_EPILOGUE];
  bud_put_u64(epilogue, (uint64_t)payloadBytes);
  status = bud_write_all(stream, epilogue, BUD_FRAME_EPILOGUE);
  if (status != BUCLE_IO_OK) return status;

  const int64_t endAt = bucle_rt_file_tell(stream);
  if (endAt < 0) return bud_device_category();

  bud_put_u64(prologue + 4, (uint64_t)payloadBytes);
  bud_put_u32(prologue + 12, bud_crc(prologue, 12));
  bud_put_u32(prologue + 16, w->crc ^ 0xFFFFFFFFu);
  if (bucle_rt_file_seek(stream, frameAt, BUCLE_RT_SEEK_SET))
    return bud_device_category();
  status = bud_write_all(stream, prologue, BUD_FRAME_PROLOGUE);
  if (status != BUCLE_IO_OK) return status;
  if (bucle_rt_file_seek(stream, endAt, BUCLE_RT_SEEK_SET))
    return bud_device_category();

  *payloadBytesOut = payloadBytes;
  return BUCLE_IO_OK;
}

/* Read one framed record, reconstructing through a witness.
 *
 * `value` is a TEMPORARY of the destination's type, never the destination: the
 * caller commits it on BUCLE_IO_OK and destroys it otherwise, which is what
 * keeps obligation 9 true without buffering the payload. */
static int bud_walk_read_record(BucleRtFile* stream, BudWalk* w,
                                void* value, void* witness) {
  unsigned char prologue[BUD_FRAME_PROLOGUE];
  int status = bud_read_all(stream, prologue, BUD_FRAME_PROLOGUE);
  if (status != BUCLE_IO_OK) return status;
  if (bud_get_u32(prologue) != BUD_REC_MAGIC) return BUCLE_IO_FORMAT;
  if (bud_crc(prologue, 12) != bud_get_u32(prologue + 12)) return BUCLE_IO_FORMAT;
  const int64_t payloadBytes = (int64_t)bud_get_u64(prologue + 4);
  if (payloadBytes < 0) return BUCLE_IO_FORMAT;

  /* Obligation 8, applied BEFORE the walk rather than during it
   * (BUCHAR/1-18F). The dense path predicts a payload's length from the schema
   * and so meets a truncated file at its own arithmetic; a walked payload has
   * no predicted length, and its declared one becomes the bound every count in
   * the record is measured against. A frame claiming more bytes than the file
   * holds would make that bound a fiction - a 200-byte file could declare a
   * terabyte and license any count inside it - so the claim is measured against
   * the file first, and a frame that overruns is refused where a reader can
   * still say why. */
  {
    const int64_t at = bucle_rt_file_tell(stream);
    if (at < 0) return bud_device_category();
    if (bucle_rt_file_seek(stream, 0, BUCLE_RT_SEEK_END))
      return bud_device_category();
    const int64_t size = bucle_rt_file_tell(stream);
    if (size < 0) return bud_device_category();
    if (bucle_rt_file_seek(stream, at, BUCLE_RT_SEEK_SET))
      return bud_device_category();
    if (payloadBytes > size - at) return BUCLE_IO_FORMAT;
  }

  bud_walk_begin(w, stream, 0, payloadBytes);
  ((BudWitnessFn)witness)(1 /* read */, value, (void*)w);
  if (w->status != BUCLE_IO_OK) return w->status;

  /* Obligation 9 for a walked payload: the walk consumed the frame exactly. A
   * payload longer or shorter than the value it claims to hold is refused
   * rather than truncated, which is the same promise the dense path keeps by
   * predicting the length instead of measuring it. */
  if (w->moved != payloadBytes) return BUCLE_IO_FORMAT;
  if ((w->crc ^ 0xFFFFFFFFu) != bud_get_u32(prologue + 16)) return BUCLE_IO_FORMAT;

  unsigned char epilogue[BUD_FRAME_EPILOGUE];
  status = bud_read_all(stream, epilogue, BUD_FRAME_EPILOGUE);
  if (status != BUCLE_IO_OK) return status;
  if ((int64_t)bud_get_u64(epilogue) != payloadBytes) return BUCLE_IO_FORMAT;
  return BUCLE_IO_OK;
}

/* ── the walked snapshot pair ───────────────────────────────────────────── */

/* Write one whole value as a SNAPSHOT, through a witness.
 *
 * The complement of bucle_bud_save, and everything except the payload's
 * production is identical to it: same header, same descriptor block, same
 * framing, same clean close. A file written here is read by bucle_bud_load_walk
 * and is indistinguishable to any other reader of this format. */
int64_t bucle_bud_save_walk(const char* path,
                            const uint8_t* descriptor, int64_t descriptorBytes,
                            void* value, void* witness) {
  if (!path || !descriptor || descriptorBytes <= 0
      || descriptorBytes > BUD_DESCRIPTOR_MAX || !witness)
    return BUCLE_IO_INVALID;

  BudTree tree;
  if (bud_parse_descriptor(descriptor, descriptorBytes, &tree) != BUCLE_IO_OK)
    return BUCLE_IO_INVALID;

  BucleRtFile* stream = bucle_rt_file_open(path, BUCLE_RT_FILE_MODE_TRUNCATE);
  if (!stream) return bud_device_category();

  /* FLAG_FIXED_RECORDS is never claimed for a walked snapshot: a walked
   * payload's size is a property of the VALUE, not of the schema, so the one
   * record here proves nothing about a record a later writer might append. */
  unsigned char header[BUD_HEADER_BYTES];
  bud_fill_header(header, descriptorBytes,
                  bud_crc(descriptor, descriptorBytes),
                  BUD_FLAG_COUNT_VALID, BUD_KIND_SNAPSHOT, 0, 1);

  int status = bud_write_all(stream, header, BUD_HEADER_BYTES);
  if (status == BUCLE_IO_OK)
    status = bud_write_all(stream, descriptor, descriptorBytes);

  BudWalk walk;
  bud_walk_init(&walk);
  int64_t payloadBytes = 0;
  if (status == BUCLE_IO_OK)
    status = bud_walk_write_record(stream, &walk, value, witness, &payloadBytes);

  /* A record carrying a back-reference sets FLAG_SHARED_LEAVES, so a reader
   * that does not implement them refuses the file at its header rather than
   * reading 0xF0 as a length byte. It is known only after the walk, which is
   * why the header is rewritten here and only here. */
  if (status == BUCLE_IO_OK && walk.shared) {
    bud_fill_header(header, descriptorBytes,
                    bud_crc(descriptor, descriptorBytes),
                    BUD_FLAG_COUNT_VALID | BUD_FLAG_SHARED_LEAVES,
                    BUD_KIND_SNAPSHOT, 0, 1);
    if (bucle_rt_file_seek(stream, 0, BUCLE_RT_SEEK_SET))
      status = bud_device_category();
    else
      status = bud_write_all(stream, header, BUD_HEADER_BYTES);
  }
  bud_walk_free(&walk);

  const int closed = bucle_rt_file_close(stream);
  if (status == BUCLE_IO_OK && closed != 0) status = bud_device_category();
  return (int64_t)status;
}

/* Read a walked SNAPSHOT into a temporary, performing obligations 1 through 9.
 *
 * `value` is the language's temporary of the destination's type. On
 * BUCLE_IO_OK the language commits it; on anything else it destroys it, which
 * is what makes a failed load leave its destination untouched. */
int64_t bucle_bud_load_walk(const char* path,
                            const uint8_t* descriptor, int64_t descriptorBytes,
                            void* value, void* witness) {
  if (!path || !descriptor || descriptorBytes <= 0
      || descriptorBytes > BUD_DESCRIPTOR_MAX || !witness)
    return BUCLE_IO_INVALID;

  BudTree want;
  if (bud_parse_descriptor(descriptor, descriptorBytes, &want) != BUCLE_IO_OK)
    return BUCLE_IO_INVALID;

  BucleRtFile* stream = bucle_rt_file_open(path, BUCLE_RT_FILE_MODE_READ);
  if (!stream) return bud_device_category();

  unsigned char header[BUD_HEADER_BYTES];
  unsigned char block[BUD_DESCRIPTOR_MAX];
  BudTree fileTree;
  int status = bud_read_all(stream, header, BUD_HEADER_BYTES);

  if (status == BUCLE_IO_OK)
    for (int i = 0; i < 8; ++i)
      if (header[i] != kBudMagic[i]) { status = BUCLE_IO_FORMAT; break; }
  if (status == BUCLE_IO_OK
      && (bud_get_u16(header + 8) != (uint16_t)BUD_VERSION_MAJOR
          || bud_get_u16(header + 10) > (uint16_t)BUD_VERSION_MINOR))
    status = BUCLE_IO_FORMAT;
  if (status == BUCLE_IO_OK && (bud_get_u32(header + 16) & ~BUD_FLAGS_KNOWN))
    status = BUCLE_IO_FORMAT;
  if (status == BUCLE_IO_OK && bud_crc(header, 60) != bud_get_u32(header + 60))
    status = BUCLE_IO_FORMAT;
  if (status == BUCLE_IO_OK
      && bud_get_u32(header + 36) != (uint32_t)BUD_KIND_SNAPSHOT)
    status = BUCLE_IO_FORMAT;

  if (status == BUCLE_IO_OK) {
    const uint32_t fileDescriptorBytes = bud_get_u32(header + 20);
    if (bud_get_u64(header + 24) != (uint64_t)BUD_HEADER_BYTES
        || fileDescriptorBytes > (uint32_t)sizeof block) {
      status = BUCLE_IO_FORMAT;
    } else {
      status = bud_read_all(stream, block, (int64_t)fileDescriptorBytes);
      if (status == BUCLE_IO_OK
          && bud_crc(block, (int64_t)fileDescriptorBytes)
               != bud_get_u32(header + 32))
        status = BUCLE_IO_FORMAT;
      if (status == BUCLE_IO_OK)
        status = bud_parse_descriptor(block, (int64_t)fileDescriptorBytes,
                                      &fileTree);
    }
  }
  if (status == BUCLE_IO_OK) {
    int32_t mismatch = 0;
    if (!bud_tree_compatible(&fileTree, 0, &want, 0, &mismatch))
      status = BUCLE_IO_FORMAT;
  }

  BudWalk walk;
  bud_walk_init(&walk);
  if (status == BUCLE_IO_OK)
    status = bud_walk_read_record(stream, &walk, value, witness);
  bud_walk_free(&walk);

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

/* Reader obligations 1 through 6, over a stream positioned at offset 0, plus
 * 4b's stream half. Shared by the reader's open and the writer's reopen: both
 * have to establish that the bytes in front of them are a `.bud` record stream
 * before either does anything else with them. */
static int bud_read_stream_header(BucleRtFile* stream, unsigned char* header,
                                  unsigned char* block, BudTree* fileTree,
                                  uint32_t* flagsOut,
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

  /* 5 and 6: the descriptor, its checksum, and its parse.
   *
   * The block is the CALLER'S buffer, not an automatic here, and that is a
   * lifetime requirement rather than a convenience: a parsed tree's name pool
   * points into the block it was parsed from, so a tree outliving its block
   * would carry dangling name references into obligation 7's comparison. Both
   * callers already keep the block - a stream handle stores it in its payload -
   * so nothing is copied for this. */
  const uint32_t descriptorBytes = bud_get_u32(header + 20);
  const uint64_t descriptorOffset = bud_get_u64(header + 24);
  if (descriptorOffset != (uint64_t)BUD_HEADER_BYTES
      || descriptorBytes > (uint32_t)BUD_DESCRIPTOR_MAX)
    return BUCLE_IO_FORMAT;
  status = bud_read_all(stream, block, (int64_t)descriptorBytes);
  if (status != BUCLE_IO_OK) return status;
  if (bud_crc(block, (int64_t)descriptorBytes) != bud_get_u32(header + 32))
    return BUCLE_IO_FORMAT;
  status = bud_parse_descriptor(block, (int64_t)descriptorBytes, fileTree);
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
 *
 * A NULL handle is a third state below both of them, and every writer and
 * reader door below tests for it before it tests the stream - that test is
 * itself a dereference. It is what `var w: binwriter;` holds: the surface
 * declares an ARC slot and the slot is null until an open handle is assigned
 * into it. A null handle is not a closed one, so it answers BUCLE_IO_INVALID
 * rather than BUCLE_IO_CLOSED, with nowhere to latch it and nothing to
 * remember - the same convention bucle_io_rt.c states in full beside
 * payload_of, and the one bucle_text_rt.c and buchar_net_rt.c already kept.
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
  /* BUCHAR/1-18E. `isDense` says which append this stream takes; a walked
   * stream has no BudDest at all, so `schema` is meaningless on one and the
   * flag is what says so. The cursor lives on the HANDLE rather than on the
   * call so its identity table and staging buffer are allocated once per
   * stream instead of once per record - and, per DG-1-18-D, so that every byte
   * of a stream's state is reachable only through the stream. */
  int32_t   isDense;
  int32_t   sharedLeaves;   /* any record carried a back-reference            */
  BudWalk   walk;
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
                                      const uint8_t* descriptor,
                                      int64_t descriptorBytes,
                                      int64_t elemSize) {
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
  w->schema.storage = 0;
  w->schema.elemClass = 0;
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
  w->isDense = 0;
  w->sharedLeaves = 0;
  bud_walk_init(&w->walk);

  if (!path || !descriptor || descriptorBytes <= 0
      || descriptorBytes > BUD_DESCRIPTOR_MAX || elemSize <= 0
      || (mode != BUD_STREAM_MODE_CREATE && mode != BUD_STREAM_MODE_APPEND)) {
    w->status = BUCLE_IO_INVALID;
    return (BucleBudWriter*)w;
  }

  /* The block is COPIED into the handle before it is parsed, so the tree's name
   * pool points at storage that lives as long as the handle does. The caller's
   * block is a compile-time constant in the program's image today, but a
   * handle that depended on that would be one inlining decision away from a
   * dangling pool. */
  for (int64_t i = 0; i < descriptorBytes; ++i)
    w->descriptor[i] = ((const unsigned char*)descriptor)[i];
  w->descriptorBytes = descriptorBytes;

  BudTree want;
  if (bud_parse_descriptor(w->descriptor, w->descriptorBytes, &want)
        != BUCLE_IO_OK) {
    w->status = BUCLE_IO_INVALID;
    return (BucleBudWriter*)w;
  }
  /* A descriptor the bulk path cannot carry is not an error here - it is a
   * WALKED stream, and the only difference is which append it takes. A walked
   * record's size is a property of the value, so such a stream is never
   * schema-fixed and its extents never travel in a shape prologue. */
  w->isDense = bud_dense_dest(&want, elemSize, &w->schema) ? 1 : 0;
  const uint32_t descriptorCrc = bud_crc(w->descriptor, w->descriptorBytes);
  const int32_t storage = w->schema.storage;
  const int64_t rank = w->schema.rank;
  const int64_t* declared = w->schema.declared;

  /* Is every record provably the same size? Only if no extent is dynamic AND
   * the storage class carries no per-record count of its own - a sparse record
   * states its nonzero count in the payload, so two frames of one simulation
   * legitimately differ in size however fixed their extents are. A walked
   * record never qualifies: its size is a property of the value. */
  int fixed = w->isDense && (storage != BUD_COO && storage != BUD_CSR);
  for (int64_t axis = 0; axis < rank && fixed; ++axis)
    if (declared[axis] == 0) fixed = 0;
  w->schemaFixed = fixed;
  const int64_t fixedBytes =
      fixed ? bud_dense_count(declared, rank) * elemSize : 0;
  if (fixed) w->uniformBytes = fixedBytes;

  if (mode == BUD_STREAM_MODE_CREATE) {
    /* Create. The header claims nothing a crash could falsify: no valid count,
     * no footer index, and FLAG_FIXED_RECORDS only where the schema itself
     * guarantees it. */
    w->stream = bucle_rt_file_open(path, BUCLE_RT_FILE_MODE_TRUNCATE);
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
  w->stream = bucle_rt_file_open(path, BUCLE_RT_FILE_MODE_UPDATE);
  if (!w->stream) { w->status = (int32_t)bud_device_category(); return (BucleBudWriter*)w; }

  unsigned char header[BUD_HEADER_BYTES];
  unsigned char fileBlock[BUD_DESCRIPTOR_MAX];
  BudTree fileTree;
  uint32_t flags = 0;
  int64_t fileDescriptorBytes = 0;
  int status = bud_read_stream_header(w->stream, header, fileBlock, &fileTree,
                                      &flags, &fileDescriptorBytes);
  if (status == BUCLE_IO_OK && !bud_tree_identical(&fileTree, 0, &want, 0))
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
/* Everything a stream records about a framed record it has just written.
 *
 * Shared by the bulk and the walked append, because a stream's stride and its
 * footer index are properties of what was written and not of how: a reader
 * locating record 40 000 must not have to know which entry point produced it.
 */
static void bud_writer_note_record(struct BucleBudWriter* w,
                                   int64_t payloadBytes) {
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
}

int64_t bucle_bud_writer_append(BucleBudWriter* handle,
                                const uint8_t* descriptor, int64_t descriptorBytes,
                                int64_t elemSize,
                                const int64_t* shape,
                                void* values, int64_t count,
                                const int64_t* index0, int64_t index0Count,
                                const int64_t* index1, int64_t index1Count) {
  struct BucleBudWriter* w = (struct BucleBudWriter*)handle;
  if (!w) return BUCLE_IO_INVALID;
  if (!w->stream) { bud_latch(&w->status, BUCLE_IO_CLOSED); return BUCLE_IO_CLOSED; }
  if (count < 0 || (count > 0 && !values) || !shape) {
    bud_latch(&w->status, BUCLE_IO_INVALID);
    return BUCLE_IO_INVALID;
  }

  /* The appended value's descriptor must be the stream's own, byte for byte.
   * Comparing the BLOCKS rather than re-parsing into a tree is exact and
   * cheaper: both were produced by the same compiler-side encoder, so equal
   * schemas encode identically, and an inequality here is a call whose record
   * type is not the one the stream was opened for. */
  if (!descriptor || descriptorBytes != w->descriptorBytes
      || elemSize != w->schema.elemSize) {
    bud_latch(&w->status, BUCLE_IO_INVALID);
    return BUCLE_IO_INVALID;
  }
  for (int64_t i = 0; i < descriptorBytes; ++i) {
    if (w->descriptor[i] != ((const unsigned char*)descriptor)[i]) {
      bud_latch(&w->status, BUCLE_IO_INVALID);
      return BUCLE_IO_INVALID;
    }
  }
  const int64_t rank = w->schema.rank;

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

  bud_writer_note_record(w, record.payloadBytes);
  return BUCLE_IO_OK;
}

/* BUCHAR/1-18E - the walked append.
 *
 * The complement of bucle_bud_writer_append for a record whose payload size is
 * data rather than schema. Everything after the payload is produced is the same
 * bookkeeping, which is why that half is a shared helper rather than a second
 * copy: a stream whose records happen to be uniform must be located by stride
 * whichever entry point wrote them. */
int64_t bucle_bud_writer_append_walk(BucleBudWriter* handle,
                                     const uint8_t* descriptor,
                                     int64_t descriptorBytes,
                                     void* value, void* witness) {
  struct BucleBudWriter* w = (struct BucleBudWriter*)handle;
  if (!w) return BUCLE_IO_INVALID;
  if (!w->stream) { bud_latch(&w->status, BUCLE_IO_CLOSED); return BUCLE_IO_CLOSED; }
  if (!witness || !descriptor || descriptorBytes != w->descriptorBytes) {
    bud_latch(&w->status, BUCLE_IO_INVALID);
    return BUCLE_IO_INVALID;
  }
  for (int64_t i = 0; i < descriptorBytes; ++i) {
    if (w->descriptor[i] != descriptor[i]) {
      bud_latch(&w->status, BUCLE_IO_INVALID);
      return BUCLE_IO_INVALID;
    }
  }

  int64_t payloadBytes = 0;
  const int status = bud_walk_write_record(w->stream, &w->walk, value, witness,
                                           &payloadBytes);
  if (status != BUCLE_IO_OK) {
    bud_latch(&w->status, status);
    return status;
  }
  if (w->walk.shared) w->sharedLeaves = 1;
  bud_writer_note_record(w, payloadBytes);
  return BUCLE_IO_OK;
}

int64_t bucle_bud_writer_count(BucleBudWriter* handle) {
  struct BucleBudWriter* w = (struct BucleBudWriter*)handle;
  return w ? w->recordCount : 0;
}

int64_t bucle_bud_writer_status(BucleBudWriter* handle) {
  struct BucleBudWriter* w = (struct BucleBudWriter*)handle;
  return w ? w->status : BUCLE_IO_INVALID;
}

void bucle_bud_writer_clear_status(BucleBudWriter* handle) {
  struct BucleBudWriter* w = (struct BucleBudWriter*)handle;
  if (w) w->status = BUCLE_IO_OK;
}

int64_t bucle_bud_writer_flush(BucleBudWriter* handle) {
  struct BucleBudWriter* w = (struct BucleBudWriter*)handle;
  if (!w) return BUCLE_IO_INVALID;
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
  if (!w) return BUCLE_IO_INVALID;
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
    /* BUCHAR/1-18E, DG-1-18-J1: a stream any of whose records carried a
     * back-reference says so, so a reader that does not implement them refuses
     * the file at its header rather than reading 0xF0 as a length byte. Known
     * only once every record has been written, which is exactly what a clean
     * close is the last chance to record. */
    if (w->sharedLeaves) flags |= BUD_FLAG_SHARED_LEAVES;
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
  bud_walk_free(&w->walk);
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
  /* The file's schema, kept BOTH as the block it arrived in and as the tree
   * parsed out of it. The block is not redundant: a tree's name pool points
   * into its block, and obligation 7 runs once per read against a destination
   * this handle has not seen yet, so the block has to outlive the open that
   * read it. */
  unsigned char descriptor[BUD_DESCRIPTOR_MAX];
  int64_t   descriptorBytes;
  BudTree   fileTree;
  int64_t   recordCount;
  int64_t   cursor;             /* the next record a sequential read returns  */
  int64_t   firstRecordOffset;
  int64_t   stride;             /* frame stride, or 0 when offsets are used   */
  int64_t*  offsets;
  int64_t   offsetCapacity;
  /* BUCHAR/1-18E, for the same reason the writer carries one: allocated once
   * per stream rather than once per record, and reachable only through the
   * handle. */
  BudWalk   walk;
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
  r->descriptorBytes = 0;
  bud_walk_init(&r->walk);
  r->fileTree.nodeCount = 0;
  r->fileTree.extentCount = 0;
  r->fileTree.nameBytes = 0;
  r->fileTree.names = 0;
  r->recordCount = 0;
  r->cursor = 0;
  r->firstRecordOffset = 0;
  r->stride = 0;
  r->offsets = 0;
  r->offsetCapacity = 0;

  if (!path) { r->status = BUCLE_IO_INVALID; return (BucleBudReader*)r; }
  r->stream = bucle_rt_file_open(path, BUCLE_RT_FILE_MODE_READ);
  if (!r->stream) { r->status = (int32_t)bud_device_category(); return (BucleBudReader*)r; }

  unsigned char header[BUD_HEADER_BYTES];
  uint32_t flags = 0;
  int64_t descriptorBytes = 0;
  int status = bud_read_stream_header(r->stream, header, r->descriptor,
                                      &r->fileTree, &flags, &descriptorBytes);
  if (status == BUCLE_IO_OK) r->descriptorBytes = descriptorBytes;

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
                              const uint8_t* descriptor, int64_t descriptorBytes,
                              int64_t elemSize,
                              void* values, int64_t capacity,
                              void* owner, void* reshape) {
  if (!r->stream) return BUCLE_IO_CLOSED;

  /* The DESTINATION's descriptor, which a reader learns only now: a stream is
   * opened without one, and each read states the type it is reading into. */
  BudTree want;
  BudDest dst;
  {
    const int accepted = bud_accept_descriptor(descriptor, descriptorBytes,
                                               elemSize, &want, &dst);
    if (accepted != BUCLE_IO_OK) return accepted;
  }

  /* Obligation 7, per read. */
  {
    int32_t mismatch = 0;
    if (!bud_tree_compatible(&r->fileTree, 0, &want, 0, &mismatch))
      return BUCLE_IO_FORMAT;
  }

  int64_t at = 0;
  int status = bud_reader_offset(r, index, &at);
  if (status != BUCLE_IO_OK) return status;
  if (bucle_rt_file_seek(r->stream, at, BUCLE_RT_SEEK_SET))
    return bud_device_category();

  return bud_read_one_record(r->stream, &dst, values, capacity, owner, reshape);
}

/* The sequential read, and the reason it returns a bool rather than a status:
 * "there was another record" is not a failure. Reaching the end returns 0 and
 * latches nothing, so `while r.next(ref frame):` ends by itself; a failure also
 * returns 0, and the loop's exit condition therefore cannot tell the two apart,
 * which is exactly why the status is sticky and the idiom is to check it after
 * the loop rather than inside it. */
int64_t bucle_bud_reader_next(BucleBudReader* handle,
                              const uint8_t* descriptor, int64_t descriptorBytes,
                              int64_t elemSize,
                              void* values, int64_t capacity,
                              void* owner, void* reshape) {
  struct BucleBudReader* r = (struct BucleBudReader*)handle;
  if (!r) return 0;
  if (!r->stream) { bud_latch(&r->status, BUCLE_IO_CLOSED); return 0; }
  if (r->cursor >= r->recordCount) return 0;

  const int status = bud_reader_read_at(r, r->cursor, descriptor,
                                        descriptorBytes, elemSize, values,
                                        capacity, owner, reshape);
  if (status != BUCLE_IO_OK) { bud_latch(&r->status, status); return 0; }
  ++r->cursor;
  return 1;
}

/* The indexed read. One seek, whatever the index - by the footer index or by
 * the stride - which is the property the whole footer exists to buy. */
int64_t bucle_bud_reader_at(BucleBudReader* handle, int64_t index,
                            const uint8_t* descriptor, int64_t descriptorBytes,
                            int64_t elemSize,
                            void* values, int64_t capacity,
                            void* owner, void* reshape) {
  struct BucleBudReader* r = (struct BucleBudReader*)handle;
  if (!r) return BUCLE_IO_INVALID;
  if (!r->stream) { bud_latch(&r->status, BUCLE_IO_CLOSED); return BUCLE_IO_CLOSED; }

  const int status = bud_reader_read_at(r, index, descriptor, descriptorBytes,
                                        elemSize, values, capacity, owner,
                                        reshape);
  if (status != BUCLE_IO_OK) { bud_latch(&r->status, status); return status; }
  r->cursor = index + 1;
  return BUCLE_IO_OK;
}

/* Reposition the sequential cursor without reading. `count` is admitted as the
 * one-past-the-end position, which is what a rewind-to-end means and what the
 * cursor already holds after a completed walk. */
/* BUCHAR/1-18E - the walked reads.
 *
 * The complement of bucle_bud_reader_next and _at for a record whose payload
 * size is data rather than schema. `value` is the language's TEMPORARY of the
 * destination's type, never the destination: on BUCLE_IO_OK the language
 * commits it, and otherwise destroys it, which is what keeps obligation 9 true
 * for a streamed payload. Obligation 7 runs here exactly as it does for a bulk
 * read - the destination's descriptor against the file's parsed one. */
static int bud_reader_read_walk_at(struct BucleBudReader* r, int64_t index,
                                   const uint8_t* descriptor,
                                   int64_t descriptorBytes,
                                   void* value, void* witness) {
  if (!r->stream) return BUCLE_IO_CLOSED;
  if (!witness || !descriptor || descriptorBytes <= 0
      || descriptorBytes > BUD_DESCRIPTOR_MAX)
    return BUCLE_IO_INVALID;

  BudTree want;
  if (bud_parse_descriptor(descriptor, descriptorBytes, &want) != BUCLE_IO_OK)
    return BUCLE_IO_INVALID;
  {
    int32_t mismatch = 0;
    if (!bud_tree_compatible(&r->fileTree, 0, &want, 0, &mismatch))
      return BUCLE_IO_FORMAT;
  }

  int64_t at = 0;
  const int status = bud_reader_offset(r, index, &at);
  if (status != BUCLE_IO_OK) return status;
  if (bucle_rt_file_seek(r->stream, at, BUCLE_RT_SEEK_SET))
    return bud_device_category();
  return bud_walk_read_record(r->stream, &r->walk, value, witness);
}

int64_t bucle_bud_reader_next_walk(BucleBudReader* handle,
                                   const uint8_t* descriptor,
                                   int64_t descriptorBytes,
                                   void* value, void* witness) {
  struct BucleBudReader* r = (struct BucleBudReader*)handle;
  if (!r) return 0;
  if (!r->stream) { bud_latch(&r->status, BUCLE_IO_CLOSED); return 0; }
  if (r->cursor >= r->recordCount) return 0;
  const int status = bud_reader_read_walk_at(r, r->cursor, descriptor,
                                             descriptorBytes, value, witness);
  if (status != BUCLE_IO_OK) { bud_latch(&r->status, status); return 0; }
  ++r->cursor;
  return 1;
}

int64_t bucle_bud_reader_at_walk(BucleBudReader* handle, int64_t index,
                                 const uint8_t* descriptor,
                                 int64_t descriptorBytes,
                                 void* value, void* witness) {
  struct BucleBudReader* r = (struct BucleBudReader*)handle;
  if (!r) return BUCLE_IO_INVALID;
  if (!r->stream) { bud_latch(&r->status, BUCLE_IO_CLOSED); return BUCLE_IO_CLOSED; }
  const int status = bud_reader_read_walk_at(r, index, descriptor,
                                             descriptorBytes, value, witness);
  if (status != BUCLE_IO_OK) { bud_latch(&r->status, status); return status; }
  r->cursor = index + 1;
  return BUCLE_IO_OK;
}

int64_t bucle_bud_reader_seek(BucleBudReader* handle, int64_t index) {
  struct BucleBudReader* r = (struct BucleBudReader*)handle;
  if (!r) return BUCLE_IO_INVALID;
  if (!r->stream) { bud_latch(&r->status, BUCLE_IO_CLOSED); return BUCLE_IO_CLOSED; }
  if (index < 0 || index > r->recordCount) {
    bud_latch(&r->status, BUCLE_IO_INVALID);
    return BUCLE_IO_INVALID;
  }
  r->cursor = index;
  return BUCLE_IO_OK;
}

int64_t bucle_bud_reader_count(BucleBudReader* handle) {
  struct BucleBudReader* r = (struct BucleBudReader*)handle;
  return r ? r->recordCount : 0;
}

int64_t bucle_bud_reader_index(BucleBudReader* handle) {
  struct BucleBudReader* r = (struct BucleBudReader*)handle;
  return r ? r->cursor : 0;
}

int64_t bucle_bud_reader_status(BucleBudReader* handle) {
  struct BucleBudReader* r = (struct BucleBudReader*)handle;
  return r ? r->status : BUCLE_IO_INVALID;
}

void bucle_bud_reader_clear_status(BucleBudReader* handle) {
  struct BucleBudReader* r = (struct BucleBudReader*)handle;
  if (r) r->status = BUCLE_IO_OK;
}

int64_t bucle_bud_reader_close(BucleBudReader* handle) {
  struct BucleBudReader* r = (struct BucleBudReader*)handle;
  if (!r) return BUCLE_IO_INVALID;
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
  bud_walk_free(&r->walk);
}
