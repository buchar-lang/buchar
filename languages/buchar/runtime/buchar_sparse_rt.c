/* =============================================
 * File: languages\buchar\runtime\buchar_sparse_rt.c
 * =============================================
 * This file is part of the Buchar and Bucle Project.
 * SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
 * SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
 * BUCHAR's Universal Computational Hammer for Analysis and Research
 *
 * Derivation: original. Written for this runtime; no other implementation was
 * a source.
 *
 * BUCLE/RUNTIME-6 - the BUCHAR sparse runtime (BUCHAR/5-8a, DG-5-C), as a
 * runtime fragment.
 *
 * A fragment of its own, and the cut is the sharpest one this slice makes.
 * Sparse elements are numeric - semantics rejects anything else - so neither
 * payload carries an ARC element descriptor, neither needs a witness, and
 * nothing here reaches the dynarray/list/set closure or is reached from it. A
 * program that assembles a stiffness matrix and factorises it therefore links
 * this file and not an open-addressing hash table; the two fragments meet only
 * at `bucle_arc_alloc` and at the three error reporters in buchar_rt.c, which
 * every BUCHAR program that prints already has. `BucharSparseElem` below is a
 * description of an element too, and deliberately a different kind of one: it
 * carries width, arithmetic and signedness, owns nothing, and reaches no
 * registry.
 *
 * Two representations, because assembly and computation want opposite things.
 * COO is O(1) per contribution and tolerates duplicates; CSR is ordered,
 * duplicate-free and binary-searchable. `buchar_sparsematrix_finalize` is the
 * one-way door between them, and it is where the defined semantics of the
 * conversion live: validate, sort, merge duplicates by summation, drop explicit
 * zeros.
 *
 * Faithfulness. Every body reproduces what the IRBuilder definers emitted, and
 * two places where the shape changed without the bytes changing are recorded at
 * their sites: the insertion sort's guard and the merge step's
 * previous-column read are short-circuited here, where the emitted IR computed
 * both operands before combining them - which in the sort's case meant reading
 * one element before the start of the column buffer on every row that begins at
 * index zero. The value was discarded either way, so no program could observe
 * it; in C it would be undefined behaviour rather than a harmless load, and a
 * conversion does not get to leave that in.
 */

#include "bucle_rt_platform.h"
#include "bucle_rt_arc.h"
#include "bucle_rt_alloc.h"
#include "buchar_rt_abi.h"

/* -- the two payloads ------------------------------------------------------
 *
 * Both put every owned pointer first, which is not cosmetic: it is what lets
 * one destructor shape serve both.
 *
 * COO, rank N. `coords` is interleaved as coords[k * rank + axis] rather than
 * one array per axis, so an entry is one contiguous run - which is what both
 * appending and the permutation step of finalisation touch. The
 * structure-of-arrays layout pays off only in a vectorised sort, which is not
 * what this phase builds. Duplicates are legal and merge at finalisation. */
struct BucharSparseArray {
  int64_t* coords;    /* cap * rank coordinates */
  void*    values;    /* cap * elemSize bytes   */
  int64_t* shape;     /* rank extents           */
  int64_t  rank;
  int64_t  nnz;       /* live entries, duplicates included */
  int64_t  cap;       /* allocated entry slots, doubling from 8 */
  int64_t  elemSize;
};

/* CSR, rank 2. Row r occupies [rowOffsets[r], rowOffsets[r + 1]) and its column
 * indices ascend, which is what makes the binary search below valid. */
struct BucharSparseMatrix {
  int64_t* rowOffsets;    /* rows + 1 entries */
  int64_t* colIndices;    /* nnz entries      */
  void*    values;        /* nnz * elemSize bytes */
  int64_t  rows;
  int64_t  cols;
  int64_t  nnz;
  int64_t  elemSize;
};

/* Sparse finalization is the one collection boundary that may change element
 * width. These tags are language-local ABI values; NumericDomain's enum ordinal
 * is deliberately not an ABI contract. */
enum {
  BUCHAR_SPARSE_DOMAIN_INTEGER = 0,
  BUCHAR_SPARSE_DOMAIN_REAL = 1,
  BUCHAR_SPARSE_DOMAIN_COMPLEX = 2
};

/* -- the element descriptor (BUCHAR/1-31) ----------------------------------
 *
 * The domain alone used to describe an element, and a narrow integer was
 * refused for exactly that reason (DG-1-23-A): the domain answers which
 * arithmetic to do, but not how many bytes the value buffers are strided at,
 * and not which extension a read out of a narrow slot needs. Three facts
 * describe an element - domain, declared storage width, signedness - and every
 * numeric site below now takes all three.
 *
 * They travel as ONE packed int64 because that is what the two `finalize` tags
 * already were: the ABI keeps one parameter per element, the caller computes
 * the description once, and this file decodes it once. A separate parameter per
 * fact would have said the same thing in three places and let two of them
 * disagree.
 *
 *   bits 0..7    domain, one of the three tags above
 *   bits 8..15   declared storage size in BYTES (1, 2, 4, 8 or 16)
 *   bit  16      set when an integer element is unsigned
 */
enum {
  BUCHAR_SPARSE_ELEM_DOMAIN_MASK = 0xFF,
  BUCHAR_SPARSE_ELEM_SIZE_SHIFT = 8,
  BUCHAR_SPARSE_ELEM_SIZE_MASK = 0xFF,
  BUCHAR_SPARSE_ELEM_UNSIGNED = 1 << 16
};

typedef struct {
  int64_t domain;
  int64_t size;         /* bytes one stored element occupies */
  int     isUnsigned;   /* integer domain only */
} BucharSparseElem;

static BucharSparseElem sparse_elem_decode(int64_t tag) {
  BucharSparseElem elem;
  elem.domain = tag & BUCHAR_SPARSE_ELEM_DOMAIN_MASK;
  elem.size =
      (tag >> BUCHAR_SPARSE_ELEM_SIZE_SHIFT) & BUCHAR_SPARSE_ELEM_SIZE_MASK;
  elem.isUnsigned = (tag & BUCHAR_SPARSE_ELEM_UNSIGNED) != 0;
  return elem;
}

typedef struct {
  int64_t integer;
  double real;
  double imaginary;
} BucharSparseNumber;

/* == shared helpers ======================================================== */

/* Copy `bytes` through a fresh allocation. A zero length yields null, which is
 * exactly what an empty sparse buffer already holds. */
static void* dup_buffer(const void* source, int64_t bytes) {
  if (bytes == 0) return 0;
  void* buffer = bucle_rt_alloc_checked(bytes, "sparse");
  bucle_rt_copy(buffer, source, (size_t)bytes);
  return buffer;
}

/* Reduce a 64-bit intermediate to what the declared width can hold, extended
 * the way a read out of that width extends. The narrow integer rule lives here
 * and nowhere else, because both directions need the same answer: this is what
 * a store into `elem.size` bytes leaves behind, and what the next load out of
 * those bytes produces.
 *
 * BUCHAR/1-13 invariant W is the rule being obeyed - storage is `elem.size`
 * bytes wide, every value in flight is 64 bits - and it is also where the
 * duplicate-merge overflow width comes from: a merged sum wraps at the DECLARED
 * width, not at 64 bits, because that is the width the program declared. */
static int64_t sparse_narrow_integer(int64_t value, BucharSparseElem elem) {
  switch (elem.size) {
    case 1:
      return elem.isUnsigned ? (int64_t)(uint8_t)value : (int64_t)(int8_t)value;
    case 2:
      return elem.isUnsigned ? (int64_t)(uint16_t)value
                             : (int64_t)(int16_t)value;
    case 4:
      return elem.isUnsigned ? (int64_t)(uint32_t)value
                             : (int64_t)(int32_t)value;
    default:
      return value;
  }
}

/* Load one integer element. Copying through a same-width object rather than
 * into the low bytes of an int64 keeps this endian-neutral, which reading a
 * byte buffer as a wider integer would not be. */
static int64_t sparse_load_integer(const void* slot, BucharSparseElem elem) {
  int64_t raw = 0;
  switch (elem.size) {
    case 1: {
      uint8_t byte = 0;
      bucle_rt_copy(&byte, slot, sizeof(byte));
      raw = (int64_t)byte;
      break;
    }
    case 2: {
      uint16_t half = 0;
      bucle_rt_copy(&half, slot, sizeof(half));
      raw = (int64_t)half;
      break;
    }
    case 4: {
      uint32_t word = 0;
      bucle_rt_copy(&word, slot, sizeof(word));
      raw = (int64_t)word;
      break;
    }
    default:
      bucle_rt_copy(&raw, slot, sizeof(raw));
      break;
  }
  return sparse_narrow_integer(raw, elem);
}

/* Store one integer element, truncating to the declared width exactly as BIR's
 * typed store does - which is what makes this file's arithmetic wrap where the
 * program's own does. */
static void sparse_store_integer(void* slot, BucharSparseElem elem,
                                 int64_t value) {
  switch (elem.size) {
    case 1: {
      uint8_t byte = (uint8_t)(uint64_t)value;
      bucle_rt_copy(slot, &byte, sizeof(byte));
      return;
    }
    case 2: {
      uint16_t half = (uint16_t)(uint64_t)value;
      bucle_rt_copy(slot, &half, sizeof(half));
      return;
    }
    case 4: {
      uint32_t word = (uint32_t)(uint64_t)value;
      bucle_rt_copy(slot, &word, sizeof(word));
      return;
    }
    default:
      bucle_rt_copy(slot, &value, sizeof(value));
      return;
  }
}

/* Both payloads keep their values as raw bytes. Copying into aligned fields
 * avoids unaligned loads and C aliasing assumptions about the byte buffer. */
static BucharSparseNumber value_at(const void* values, int64_t index,
                                   BucharSparseElem elem) {
  BucharSparseNumber number = {0, 0.0, 0.0};
  const char* source = (const char*)values + index * elem.size;
  if (elem.domain == BUCHAR_SPARSE_DOMAIN_INTEGER)
    number.integer = sparse_load_integer(source, elem);
  else {
    bucle_rt_copy(&number.real, source, sizeof(double));
    if (elem.domain == BUCHAR_SPARSE_DOMAIN_COMPLEX)
      bucle_rt_copy(&number.imaginary, source + sizeof(double), sizeof(double));
  }
  return number;
}

static void set_value_at(void* values, int64_t index, BucharSparseElem elem,
                         BucharSparseNumber number) {
  char* destination = (char*)values + index * elem.size;
  if (elem.domain == BUCHAR_SPARSE_DOMAIN_INTEGER)
    sparse_store_integer(destination, elem, number.integer);
  else {
    bucle_rt_copy(destination, &number.real, sizeof(double));
    if (elem.domain == BUCHAR_SPARSE_DOMAIN_COMPLEX)
      bucle_rt_copy(destination + sizeof(double), &number.imaginary,
                    sizeof(double));
  }
}

static BucharSparseNumber convert_value(BucharSparseNumber value,
                                        BucharSparseElem source,
                                        BucharSparseElem destination) {
  if (source.domain == BUCHAR_SPARSE_DOMAIN_INTEGER
      && destination.domain != BUCHAR_SPARSE_DOMAIN_INTEGER)
    /* Signedness decides this too, and only at the full width: an unsigned
     * 64-bit element above INT64_MAX has a bit pattern a signed conversion
     * reads as negative. A narrow unsigned value arrives zero-extended, so
     * both arms already agree about it. */
    value.real = source.isUnsigned ? (double)(uint64_t)value.integer
                                   : (double)value.integer;
  if (destination.domain == BUCHAR_SPARSE_DOMAIN_COMPLEX
      && source.domain != BUCHAR_SPARSE_DOMAIN_COMPLEX)
    value.imaginary = 0.0;
  return value;
}

static BucharSparseNumber add_values(BucharSparseNumber left,
                                     BucharSparseNumber right,
                                     BucharSparseElem elem) {
  BucharSparseNumber sum = {0, 0.0, 0.0};
  if (elem.domain == BUCHAR_SPARSE_DOMAIN_INTEGER)
    /* Unsigned addition, so an overflowing merge wraps rather than being
     * undefined, and then narrowed so the sum in flight is the sum the
     * following store leaves behind. Without the second step the zero test that
     * drops a cancelled entry would answer about a wider number than the
     * program has. */
    sum.integer = sparse_narrow_integer(
        (int64_t)((uint64_t)left.integer + (uint64_t)right.integer), elem);
  else {
    sum.real = left.real + right.real;
    if (elem.domain == BUCHAR_SPARSE_DOMAIN_COMPLEX)
      sum.imaginary = left.imaginary + right.imaginary;
  }
  return sum;
}

static int value_is_zero(BucharSparseNumber value, BucharSparseElem elem) {
  if (elem.domain == BUCHAR_SPARSE_DOMAIN_INTEGER) return value.integer == 0;
  if (elem.domain == BUCHAR_SPARSE_DOMAIN_COMPLEX)
    return value.real == 0.0 && value.imaginary == 0.0;
  return value.real == 0.0;
}

/* == sparsearray (COO) ===================================================== */

static const BucleArcTypeDesc kBucharSparseArrayDesc = {
  "sparsearray",
  sizeof(struct BucharSparseArray),
  buchar_sparsearray_arc_destructor,
  0, 0, 0
};

/* File-scope, so internal - RUNTIME-1 gave the program one runtime module, so
 * one definition and one registry slot. See buchar_collections_rt.c for the
 * full argument. */
static uint32_t kBucharSparseArrayTypeId = BUCLE_RT_ARC_UNREGISTERED;

void buchar_sparsearray_init(void) {
  if (kBucharSparseArrayTypeId != BUCLE_RT_ARC_UNREGISTERED) return;
  kBucharSparseArrayTypeId =
      bucle_arc_register_type((void*)&kBucharSparseArrayDesc);
}

/* free(NULL) is well defined, so an empty payload needs no special case. */
void buchar_sparsearray_arc_destructor(void* payload) {
  struct BucharSparseArray* self = (struct BucharSparseArray*)payload;
  bucle_rt_free(self->coords);
  bucle_rt_free(self->values);
  bucle_rt_free(self->shape);
}

BucharSparseArray* buchar_sparsearray_new(int64_t rank, int64_t elem_size) {
  buchar_sparsearray_init();
  struct BucharSparseArray* self =
      bucle_arc_alloc_checked(kBucharSparseArrayTypeId, "sparsearray");
  self->coords   = 0;
  self->values   = 0;
  self->shape    = bucle_rt_alloc_zeroed_checked(rank, sizeof(int64_t),
                                                 "sparsearray");
  self->rank     = rank;
  self->nnz      = 0;
  self->cap      = 0;
  self->elemSize = elem_size;
  return (BucharSparseArray*)self;
}

/* A negative extent is refused where the value is created, as
 * buchar_dynarray_new_shaped refuses one (BUCHAR/1-87). Stored, it accepted
 * every coordinate and reached the program only at conversion, as a coordinate
 * outside a shape nobody wrote. */
void buchar_sparsearray_set_extent(BucharSparseArray* self, int64_t axis,
                                   int64_t extent) {
  if (extent < 0) bucle_rt_extent_error("sparsearray", extent);
  self->shape[axis] = extent;
}

int64_t buchar_sparsearray_extent(BucharSparseArray* self, int64_t axis) {
  return self->shape[axis];
}

int64_t buchar_sparsearray_nnz(BucharSparseArray* self) { return self->nnz; }

/* Drops every entry but keeps the buffers: an assembly loop that clears and
 * refills should not re-pay the growth, and the shape is unchanged. */
void buchar_sparsearray_clear(BucharSparseArray* self) { self->nnz = 0; }

/* Append one coordinate/value pair. No search and no ordering: that is what
 * makes assembly O(1) per contribution, and the whole reason COO exists as a
 * separate type. Growth doubles from 8, so a full assembly is amortised
 * linear. */
void buchar_sparsearray_add(BucharSparseArray* self, void* coordinates,
                            void* value) {
  const int64_t rank = self->rank;
  const int64_t nnz  = self->nnz;
  const int64_t elem_size = self->elemSize;
  if ((uint64_t)nnz >= (uint64_t)self->cap) {
    const int64_t capacity = self->cap == 0 ? 8 : self->cap * 2;
    self->coords = bucle_rt_realloc_checked(self->coords, capacity * rank, 8,
                                            "sparsearray.add");
    self->values = bucle_rt_realloc_checked(self->values, capacity,
                                            (size_t)elem_size,
                                            "sparsearray.add");
    self->cap    = capacity;
  }
  bucle_rt_copy(self->coords + nnz * rank, coordinates, (size_t)(rank * 8));
  bucle_rt_copy((char*)self->values + nnz * elem_size, value,
                (size_t)elem_size);
  self->nnz = nnz + 1;
}

/* Deep copy: BUCHAR collections are value types (DG-5-N), so `var b = a` must
 * not alias - two ARC-owning slots pointing at one payload would double-free.
 * The clone's capacity is an exact fit rather than the source's growth ladder. */
BucharSparseArray* buchar_sparsearray_clone(BucharSparseArray* source) {
  struct BucharSparseArray* src = (struct BucharSparseArray*)source;
  const int64_t rank = src->rank;
  const int64_t nnz  = src->nnz;
  const int64_t elem_size = src->elemSize;
  struct BucharSparseArray* dst =
      (struct BucharSparseArray*)buchar_sparsearray_new(rank, elem_size);
  /* `new` already allocated rank * 8 zeroed bytes, so copy over them. */
  bucle_rt_copy(dst->shape, src->shape, (size_t)(rank * 8));
  dst->coords = dup_buffer(src->coords, nnz * rank * 8);
  dst->values = dup_buffer(src->values, nnz * elem_size);
  dst->nnz = nnz;
  dst->cap = nnz;
  return (BucharSparseArray*)dst;
}

/* BUCHAR/6-12 (DG-6-12-A): `target = source` from a borrowed sparse array,
 * under the contract of bucle_string_arc_append - the caller's reference to
 * `target` is consumed and the returned handle is stored in its place. A target
 * nothing else holds, of the source's rank and element, whose buffers fit the
 * source's entries keeps them and its capacity; any other target is replaced by
 * a clone. The count proves the target unshared because every borrow retains
 * (DG-1-58-A). */
BucharSparseArray* buchar_sparsearray_assign(BucharSparseArray* target,
                                             BucharSparseArray* source) {
  struct BucharSparseArray* dst = (struct BucharSparseArray*)target;
  struct BucharSparseArray* src = (struct BucharSparseArray*)source;
  if (dst == src) return target;
  if (!dst || bucle_arc_refcount(dst) != 1 || dst->rank != src->rank
      || dst->elemSize != src->elemSize || dst->cap < src->nnz) {
    BucharSparseArray* copy = buchar_sparsearray_clone(source);
    if (dst) bucle_arc_release(dst);
    return copy;
  }
  const int64_t rank = src->rank;
  const int64_t nnz  = src->nnz;
  bucle_rt_copy(dst->shape, src->shape, (size_t)(rank * 8));
  if (nnz > 0) {
    bucle_rt_copy(dst->coords, src->coords, (size_t)(nnz * rank * 8));
    bucle_rt_copy(dst->values, src->values, (size_t)(nnz * src->elemSize));
  }
  dst->nnz = nnz;
  return target;
}

/* == sparsematrix (CSR) ==================================================== */

static const BucleArcTypeDesc kBucharSparseMatrixDesc = {
  "sparsematrix",
  sizeof(struct BucharSparseMatrix),
  buchar_sparsematrix_arc_destructor,
  0, 0, 0
};

static uint32_t kBucharSparseMatrixTypeId = BUCLE_RT_ARC_UNREGISTERED;

void buchar_sparsematrix_init(void) {
  if (kBucharSparseMatrixTypeId != BUCLE_RT_ARC_UNREGISTERED) return;
  kBucharSparseMatrixTypeId =
      bucle_arc_register_type((void*)&kBucharSparseMatrixDesc);
}

void buchar_sparsematrix_arc_destructor(void* payload) {
  struct BucharSparseMatrix* self = (struct BucharSparseMatrix*)payload;
  bucle_rt_free(self->rowOffsets);
  bucle_rt_free(self->colIndices);
  bucle_rt_free(self->values);
}

/* An empty CSR matrix. `rowOffsets` is rows + 1 zeros, which is the valid
 * encoding of "every row empty" - so a freshly built matrix is already
 * canonical, not a special case the readers must test for.
 *
 * Each extent is refused before the offsets are counted (BUCHAR/1-87): through
 * rows + 1, a row count of -1 asked for no offsets and was accepted, -3 was
 * reported as -2, a negative column count was never looked at, and INT64_MAX
 * rows overflowed the count. A declaration and a conversion both build here. */
BucharSparseMatrix* buchar_sparsematrix_new(int64_t rows, int64_t columns,
                                            int64_t elem_size) {
  if (rows < 0 || rows == INT64_MAX)
    bucle_rt_extent_error("sparsematrix", rows);
  if (columns < 0) bucle_rt_extent_error("sparsematrix", columns);
  buchar_sparsematrix_init();
  struct BucharSparseMatrix* self =
      bucle_arc_alloc_checked(kBucharSparseMatrixTypeId, "sparsematrix");
  self->rowOffsets = bucle_rt_alloc_zeroed_checked(rows + 1, sizeof(int64_t),
                                                   "sparsematrix");
  self->colIndices = 0;
  self->values     = 0;
  self->rows       = rows;
  self->cols       = columns;
  self->nnz        = 0;
  self->elemSize   = elem_size;
  return (BucharSparseMatrix*)self;
}

/* BUCHAR/5-8b: wrap three allocated CSR buffers in a fresh ARC sparsematrix,
 * taking ownership of them. The sparse kernels cannot know their result's
 * nonzero count before they run, so they allocate their own buffers and hand
 * them back; this turns that raw triple into a first-class value.
 *
 * Deliberately not built on buchar_sparsematrix_new, which allocates a
 * rowOffsets array of its own - adopting means installing the caller's buffer,
 * so a second allocation would leak. The destructor is the ordinary one: it
 * frees exactly these three pointers, which is why a kernel must allocate them
 * with the same allocator the runtime frees with. */
BucharSparseMatrix* buchar_sparsematrix_adopt(void* row_offsets,
                                              void* column_indices,
                                              void* values, int64_t rows,
                                              int64_t columns, int64_t nnz,
                                              int64_t elem_size) {
  buchar_sparsematrix_init();
  struct BucharSparseMatrix* self =
      bucle_arc_alloc_checked(kBucharSparseMatrixTypeId, "sparsematrix");
  self->rowOffsets = (int64_t*)row_offsets;
  self->colIndices = (int64_t*)column_indices;
  self->values     = values;
  self->rows       = rows;
  self->cols       = columns;
  self->nnz        = nnz;
  self->elemSize   = elem_size;
  return (BucharSparseMatrix*)self;
}

/* Axis 0 is the row count, anything else the column count. */
int64_t buchar_sparsematrix_extent(BucharSparseMatrix* self, int64_t axis) {
  return axis == 0 ? self->rows : self->cols;
}

int64_t buchar_sparsematrix_nnz(BucharSparseMatrix* self) { return self->nnz; }

BucharSparseMatrix* buchar_sparsematrix_clone(BucharSparseMatrix* source) {
  struct BucharSparseMatrix* src = (struct BucharSparseMatrix*)source;
  const int64_t rows = src->rows;
  const int64_t nnz  = src->nnz;
  const int64_t elem_size = src->elemSize;
  struct BucharSparseMatrix* dst =
      (struct BucharSparseMatrix*)buchar_sparsematrix_new(rows, src->cols,
                                                          elem_size);
  /* `new` allocated (rows + 1) * 8 zeroed bytes; copy over them. */
  bucle_rt_copy(dst->rowOffsets, src->rowOffsets, (size_t)((rows + 1) * 8));
  dst->colIndices = dup_buffer(src->colIndices, nnz * 8);
  dst->values     = dup_buffer(src->values, nnz * elem_size);
  dst->nnz        = nnz;
  return (BucharSparseMatrix*)dst;
}

/* BUCHAR/6-12 (DG-6-12-A): `target = source` from a borrowed sparse matrix,
 * under buchar_sparsearray_assign's contract. A CSR matrix holds no spare
 * capacity, so a target nothing else holds keeps its buffers only when its
 * rows, columns, element and nonzero count are the source's; any other target
 * is replaced by a clone. */
BucharSparseMatrix* buchar_sparsematrix_assign(BucharSparseMatrix* target,
                                               BucharSparseMatrix* source) {
  struct BucharSparseMatrix* dst = (struct BucharSparseMatrix*)target;
  struct BucharSparseMatrix* src = (struct BucharSparseMatrix*)source;
  if (dst == src) return target;
  if (!dst || bucle_arc_refcount(dst) != 1 || dst->rows != src->rows
      || dst->cols != src->cols || dst->elemSize != src->elemSize
      || dst->nnz != src->nnz) {
    BucharSparseMatrix* copy = buchar_sparsematrix_clone(source);
    if (dst) bucle_arc_release(dst);
    return copy;
  }
  const int64_t nnz = src->nnz;
  bucle_rt_copy(dst->rowOffsets, src->rowOffsets,
                (size_t)((src->rows + 1) * 8));
  if (nnz > 0) {
    bucle_rt_copy(dst->colIndices, src->colIndices, (size_t)(nnz * 8));
    bucle_rt_copy(dst->values, src->values, (size_t)(nnz * src->elemSize));
  }
  return target;
}

/* COO -> CSR, with the defined semantics of the conversion (DG-5-C): validate
 * coordinates, sort, merge duplicates by summation, drop explicit zeros.
 *
 * Shape: a counting sort by row (O(nnz)), then an insertion sort by column
 * within each row. Per-row insertion is O(nnz_r^2), which is the right trade
 * for the FEM case this exists to serve - rows hold tens of entries, and the
 * alternative is a general sort with far more to get wrong. Compaction is in
 * place, because the write cursor never overtakes the read cursor: merging and
 * zero-dropping only ever remove entries. */
BucharSparseMatrix* buchar_sparsematrix_finalize(BucharSparseArray* coo,
                                                 int64_t rows, int64_t columns,
                                                 int64_t source_element,
                                                 int64_t destination_element) {
  struct BucharSparseArray* source = (struct BucharSparseArray*)coo;
  /* Both descriptions come from the two declared element types at one compiler
   * site, so `source_elem.size` is the same number the COO payload already
   * carries in `elemSize`; the descriptor is used because it is the one
   * description, and the destination has no payload to ask yet. */
  const BucharSparseElem source_elem = sparse_elem_decode(source_element);
  const BucharSparseElem destination_elem =
      sparse_elem_decode(destination_element);
  const int64_t destination_elem_size = destination_elem.size;
  const int64_t nnz = source->nnz;
  struct BucharSparseMatrix* dst =
      (struct BucharSparseMatrix*)buchar_sparsematrix_new(rows, columns,
                                                          destination_elem_size);
  if (nnz == 0) return (BucharSparseMatrix*)dst;

  const int64_t* coords = source->coords;
  int64_t* row_offsets = dst->rowOffsets;

  /* Pass 1 - count entries per row into rowOffsets[r + 1], validating. */
  for (int64_t k = 0; k < nnz; ++k) {
    const int64_t row = coords[k * 2];
    const int64_t column = coords[k * 2 + 1];
    if (row < 0 || row >= rows || column < 0 || column >= columns)
      buchar_sparse_coord_error();
    row_offsets[row + 1] += 1;
  }
  /* Pass 2 - prefix sum, so rowOffsets[r] is where row r begins. */
  for (int64_t r = 0; r < rows; ++r)
    row_offsets[r + 1] += row_offsets[r];

  /* Scatter into fresh column/value buffers through a cursor copy. */
  int64_t* columns_buffer =
      bucle_rt_alloc_zeroed_checked(nnz, sizeof(int64_t), "sparsematrix");
  void* values_buffer =
      bucle_rt_alloc_zeroed_checked(nnz, (size_t)destination_elem_size,
                                    "sparsematrix");
  int64_t* cursor =
      bucle_rt_alloc_zeroed_checked(rows + 1, sizeof(int64_t), "sparsematrix");
  bucle_rt_copy(cursor, row_offsets, (size_t)((rows + 1) * 8));
  for (int64_t k = 0; k < nnz; ++k) {
    const int64_t row = coords[k * 2];
    const int64_t at = cursor[row]++;
    columns_buffer[at] = coords[k * 2 + 1];
    const BucharSparseNumber source_value =
        value_at(source->values, k, source_elem);
    set_value_at(values_buffer, at, destination_elem,
                 convert_value(source_value, source_elem, destination_elem));
  }

  /* Per row: insertion-sort by column, then merge duplicates and drop zeros,
   * compacting into a write cursor that spans the whole matrix. The new row
   * offsets are built alongside and copied back at the end, because the old
   * ones are still being read. */
  int64_t* new_offsets =
      bucle_rt_alloc_zeroed_checked(rows + 1, sizeof(int64_t), "sparsematrix");
  int64_t write = 0;
  for (int64_t r = 0; r < rows; ++r) {
    const int64_t row_start = row_offsets[r];
    const int64_t row_end   = row_offsets[r + 1];
    new_offsets[r] = write;

    /* Insertion sort of [row_start, row_end) by column. The guard is
     * short-circuited: the emitted IR loaded columns_buffer[j - 1] before
     * testing j > row_start, which read one element before the buffer whenever
     * a row began at index zero. The value was discarded either way. */
    for (int64_t i = row_start; i < row_end; ++i) {
      int64_t j = i;
      while (j > row_start && columns_buffer[j] < columns_buffer[j - 1]) {
        const int64_t column = columns_buffer[j];
        columns_buffer[j]     = columns_buffer[j - 1];
        columns_buffer[j - 1] = column;
        const BucharSparseNumber high =
            value_at(values_buffer, j, destination_elem);
        const BucharSparseNumber low =
            value_at(values_buffer, j - 1, destination_elem);
        set_value_at(values_buffer, j, destination_elem, low);
        set_value_at(values_buffer, j - 1, destination_elem, high);
        --j;
      }
    }

    /* Merge equal columns by summation, compacting to `write`. Short-circuited
     * for the same reason as the sort above: the emitted IR read a previous
     * column through a select that steered the index to zero when there was no
     * previous entry. */
    const int64_t row_write_start = write;
    for (int64_t k = row_start; k < row_end; ++k) {
      const int64_t column = columns_buffer[k];
      const BucharSparseNumber value =
          value_at(values_buffer, k, destination_elem);
      if (write > row_write_start && columns_buffer[write - 1] == column) {
        const BucharSparseNumber previous =
            value_at(values_buffer, write - 1, destination_elem);
        const BucharSparseNumber sum =
            add_values(previous, value, destination_elem);
        set_value_at(values_buffer, write - 1, destination_elem, sum);
      } else {
        columns_buffer[write] = column;
        set_value_at(values_buffer, write, destination_elem, value);
        ++write;
      }
    }

    /* Drop the explicit zeros cancellation produced in this row. */
    int64_t keep = row_write_start;
    for (int64_t p = row_write_start; p < write; ++p) {
      const BucharSparseNumber value =
          value_at(values_buffer, p, destination_elem);
      if (value_is_zero(value, destination_elem)) continue;
      columns_buffer[keep] = columns_buffer[p];
      set_value_at(values_buffer, keep, destination_elem, value);
      ++keep;
    }
    write = keep;
  }
  new_offsets[rows] = write;
  bucle_rt_copy(row_offsets, new_offsets, (size_t)((rows + 1) * 8));
  bucle_rt_free(new_offsets);
  bucle_rt_free(cursor);

  /* The two buffers keep their nnz-sized allocation: the compaction only ever
   * shrank what they hold, and nothing here re-reads their extent. */
  dst->colIndices = columns_buffer;
  dst->values     = values_buffer;
  dst->nnz        = write;
  return (BucharSparseMatrix*)dst;
}

/* The index into colIndices/values of entry (row, column), or -1 when it is not
 * stored. Binary search within the row, which the finalised column order makes
 * valid: O(log nnz_r).
 *
 * A coordinate outside the shape is a fault, not an implicit zero - asking for
 * A[9,9] of a 4x4 is a bug, whereas asking for an unstored A[1,2] is the
 * ordinary case and answers zero. */
/* ── BUCHAR/1-18B: the `.bud` boundary for the two sparse storage classes ────
 *
 * Two directions, and they are deliberately asymmetric.
 *
 * WRITING is a set of plain accessors. bucle_bud_save already takes its payload
 * as up to three component runs, because that is what COO and CSR are, so the
 * container needs nothing here but the addresses - and an accessor that returns
 * one teaches it no layout, exactly as buchar_dynarray_flat_addr does not.
 *
 * READING is a thunk, for the reason the dense one is: the file decides how many
 * nonzeros there are, so the destination's component buffers have to be
 * reallocated before a byte can land in them, and reallocating a BUCHAR sparse
 * payload is BUCHAR's operation. The container hands the shape back across the
 * boundary and asks; the language answers with three addresses.
 *
 * Ownership: both payloads hold their buffers by raw pointer and free exactly
 * those three in their destructor, so a thunk that replaces one must free what
 * it replaces. Sparse elements are numeric by construction - neither payload
 * carries an element descriptor - so there is no ARC traffic in either
 * direction, which is what keeps these as short as they are. */

void* buchar_bud_sparsearray_coords(BucharSparseArray* self) {
  return ((struct BucharSparseArray*)self)->coords;
}

void* buchar_bud_sparsearray_values(BucharSparseArray* self) {
  return ((struct BucharSparseArray*)self)->values;
}

void* buchar_bud_sparsematrix_row_offsets(BucharSparseMatrix* self) {
  return ((struct BucharSparseMatrix*)self)->rowOffsets;
}

void* buchar_bud_sparsematrix_col_indices(BucharSparseMatrix* self) {
  return ((struct BucharSparseMatrix*)self)->colIndices;
}

void* buchar_bud_sparsematrix_values(BucharSparseMatrix* self) {
  return ((struct BucharSparseMatrix*)self)->values;
}

/* COO. `index0_count` is nnz * rank coordinates and there is no second index
 * block, which is what tells this thunk the container is reading a COO record
 * rather than handing it someone else's shape. */
int64_t buchar_bud_reshape_sparsearray(BucharSparseArray* owner,
                                       const int64_t* shape, int64_t rank,
                                       int64_t count, int64_t index0_count,
                                       int64_t index1_count, void** values,
                                       void** index0, void** index1) {
  struct BucharSparseArray* self = (struct BucharSparseArray*)owner;
  if (!self || !values || !index0 || !index1) return 1;
  if (rank != self->rank) return 1;
  if (index1_count != 0) return 1;
  if (index0_count != count * rank) return 1;

  for (int64_t axis = 0; axis < rank; ++axis) self->shape[axis] = shape[axis];

  /* Replace rather than grow. A load is a whole-value operation - whatever the
   * destination held is gone either way - so reusing a larger existing buffer
   * would only preserve capacity nothing is going to read. */
  bucle_rt_free(self->coords);
  bucle_rt_free(self->values);
  self->coords = 0;
  self->values = 0;
  self->nnz = count;
  self->cap = count;

  if (count > 0) {
    self->coords = bucle_rt_alloc_n_checked(count * rank, sizeof(int64_t),
                                            "sparsearray.load");
    self->values = bucle_rt_alloc_n_checked(count, self->elemSize,
                                            "sparsearray.load");
  }
  *values = self->values;
  *index0 = self->coords;
  *index1 = 0;
  return 0;
}

/* CSR. Three buffers, and the row count comes from the file's first dimension
 * rather than from what the destination happened to hold. */
int64_t buchar_bud_reshape_sparsematrix(BucharSparseMatrix* owner,
                                        const int64_t* shape, int64_t rank,
                                        int64_t count, int64_t index0_count,
                                        int64_t index1_count, void** values,
                                        void** index0, void** index1) {
  struct BucharSparseMatrix* self = (struct BucharSparseMatrix*)owner;
  if (!self || !values || !index0 || !index1) return 1;
  if (rank != 2) return 1;
  if (index0_count != shape[0] + 1) return 1;
  if (index1_count != count) return 1;

  bucle_rt_free(self->rowOffsets);
  bucle_rt_free(self->colIndices);
  bucle_rt_free(self->values);
  self->rowOffsets = 0;
  self->colIndices = 0;
  self->values = 0;
  self->rows = shape[0];
  self->cols = shape[1];
  self->nnz = count;

  /* rowOffsets is rows + 1 and is never empty, even for a matrix with no
   * entries: all-zero row offsets are the canonical encoding of "every row
   * empty", which is what buchar_sparsematrix_new relies on too. */
  self->rowOffsets = bucle_rt_alloc_zeroed_checked(self->rows + 1,
                                                   sizeof(int64_t),
                                                   "sparsematrix.load");
  if (count > 0) {
    self->colIndices = bucle_rt_alloc_n_checked(count, sizeof(int64_t),
                                                "sparsematrix.load");
    self->values = bucle_rt_alloc_n_checked(count, self->elemSize,
                                            "sparsematrix.load");
  }
  *values = self->values;
  *index0 = self->rowOffsets;
  *index1 = self->colIndices;
  return 0;
}

int64_t buchar_sparsematrix_find(BucharSparseMatrix* self, int64_t row,
                                 int64_t column) {
  if (row < 0 || row >= self->rows || column < 0 || column >= self->cols)
    buchar_sparse_index_error(row, column);
  int64_t low  = self->rowOffsets[row];
  int64_t high = self->rowOffsets[row + 1];
  while (low < high) {
    const int64_t middle = low + (high - low) / 2;
    const int64_t at = self->colIndices[middle];
    if (at == column) return middle;
    if (at < column) low = middle + 1;
    else             high = middle;
  }
  return -1;
}

/* Copy stored entry `index` into `out`, write its row coordinate to `row_out`,
 * and return its column coordinate. The value is copied deliberately: ordinary
 * sparse foreach is by value and must not create a writable alias into the
 * finalised matrix. A binary search over the row offsets locates the row
 * without scanning coordinates; `index` is internal and already bounded by
 * `.nnz`. */
int64_t buchar_sparsematrix_entry_at(BucharSparseMatrix* self, int64_t index,
                                     void* out, void* row_out) {
  int64_t low  = 0;
  int64_t high = self->rows;
  while (low < high) {
    const int64_t middle = low + (high - low) / 2;
    if (self->rowOffsets[middle + 1] <= index) low = middle + 1;
    else                                       high = middle;
  }
  *(int64_t*)row_out = low;
  bucle_rt_copy(out, (const char*)self->values + index * self->elemSize,
                (size_t)self->elemSize);
  return self->colIndices[index];
}

/* Copy the stored value into `out`, or zero it when the coordinate is not
 * stored. Byte-width generic, so one entry point serves every numeric element
 * type. */
void buchar_sparsematrix_get(BucharSparseMatrix* self, int64_t row,
                             int64_t column, void* out) {
  const int64_t elem_size = self->elemSize;
  const int64_t index = buchar_sparsematrix_find(self, row, column);
  if (index >= 0)
    bucle_rt_copy(out, (const char*)self->values + index * elem_size,
                  (size_t)elem_size);
  else
    bucle_rt_zero(out, (size_t)elem_size);
}

/* Overwrite an already-stored value. A coordinate that is not stored is a
 * fault: creating one would change the structure, which a finalised matrix does
 * not do. */
void buchar_sparsematrix_update(BucharSparseMatrix* self, int64_t row,
                                int64_t column, void* value) {
  const int64_t elem_size = self->elemSize;
  const int64_t index = buchar_sparsematrix_find(self, row, column);
  if (index < 0) {
    /* The reporter terminates, so the emitted IR ended this arm in
     * `unreachable`. It lives in another fragment, so this one cannot see that
     * and the return states it. */
    buchar_sparse_absent_error(row, column);
    return;
  }
  bucle_rt_copy((char*)self->values + index * elem_size, value,
                (size_t)elem_size);
}

/* Replace the numerical payload without changing the CSR structure. Validate
 * the only fallible precondition before the first write so an extent failure
 * leaves every stored value untouched. `stride` is measured in elements, as it
 * is for the linear-algebra vector kernels, and therefore admits a rank-1 view
 * without an intermediate copy. */
void buchar_sparsematrix_replace_values(BucharSparseMatrix* self,
                                        void* values, int64_t stride,
                                        int64_t count) {
  if (count != self->nnz)
    buchar_linalg_extent_error("replace_values", "values", self->nnz, count);

  const int64_t elem_size = self->elemSize;
  for (int64_t i = 0; i < count; ++i)
    bucle_rt_copy((char*)self->values + i * elem_size,
                  (const char*)values + i * stride * elem_size,
                  (size_t)elem_size);
}
