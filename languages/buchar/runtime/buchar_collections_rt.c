/* =============================================
 * File: languages\buchar\runtime\buchar_collections_rt.c
 * =============================================
 * This file is part of the Buchar and Bucle Project.
 * SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
 * SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
 * BUCHAR's Universal Computational Hammer for Analysis and Research
 *
 * Derivation: original. The key hash combines with FNV-1a, a public-domain
 * published algorithm; no other implementation was a source.
 *
 * BUCLE/RUNTIME-6 - the BUCHAR dynarray, list and set runtime, as a runtime
 * fragment.
 *
 * One fragment for three containers, because they are one ABI cluster rather
 * than three (DG-RT-B). The tie is not the shared vocabulary - `elemSize`,
 * `elemDesc`, the copy-in discipline - which would only be a family
 * resemblance. It is a genuine cycle in the call graph, through the element
 * witnesses: `buchar_dynarray_mark_list` installs the witness that deep-clones
 * a list element, so it names `buchar_list_clone`; `buchar_list_mark_dynarray`
 * names `buchar_dynarray_clone` back; and `buchar_set_mark_list` with
 * `buchar_list_mark_set` closes the third side. A `list[dynarray[T]]` and a
 * `dynarray[list[T]]` are both ordinary BUCHAR types, so no cut through that
 * cycle leaves two independently linkable fragments.
 *
 * The boundary that does hold is RUNTIME-5's: every symbol that reads or writes
 * one of these three payloads is here, so each layout has exactly one C
 * spelling. That is why the `*_mark_*` families live here and the witnesses
 * they install do not - a marker writes the `elemDesc` field and must know the
 * layout, while a witness only ever sees an element slot.
 *
 * What stays IRBuilder, and why. The element-ARC layer - the four fixed
 * witnesses, the three guarded dispatchers and the two count loops - is the
 * boundary the concept's section 6 draws and the slice statement repeats: a
 * witness is per-element-type glue, and the aggregate case is already emitted
 * per type by lowering rather than written anywhere. This file declares them
 * through the generated header and calls them; `buchar_runtime.cpp` fills them
 * after the fragment link, which is the mixed IRBuilder/fragment assembly the
 * mechanism exists for.
 *
 * The sparse containers are a separate fragment. They carry no element
 * descriptor, no witness and no hash table - semantics rejects a non-numeric
 * sparse element - so they share nothing with this closure but the ARC
 * allocator, and a program that assembles a stiffness matrix should not link an
 * open-addressing set to do it.
 *
 * Faithfulness. Every body reproduces what the IRBuilder definers emitted,
 * including where that is looser than a fresh implementation would be:
 * `buchar_dynarray_resize` neither retains what it keeps nor
 * releases what it drops, `buchar_list_pop_last` and `buchar_list_pop_at` move
 * ownership to the out-parameter without balancing it, and `buchar_set_remove`
 * never shrinks. Each is a BUCHAR language decision recorded against its own
 * phase, and none is a conversion's to make.
 */

#include "bucle_rt_platform.h"
#include "bucle_rt_arc.h"
#include "bucle_rt_alloc.h"
#include "buchar_rt_abi.h"

/* -- the three payloads ----------------------------------------------------
 *
 * The generated header forward-declares each as an incomplete struct, which is
 * what a handle should be to everything except its owner. This is the owner, so
 * this is where the handle becomes the payload.
 *
 * `elemDesc` is the element ownership witness `void(i64 op, i8* slot)`, or null
 * for a POD element: op 0 copies a value in, op 1 retains it as a move, op 2
 * destroys it. It is borrowed - a function's address, never freed - and the
 * guarded dispatchers no-op on null, which is what keeps a POD collection
 * paying nothing for the discipline. */

/* BUCHAR/6-3: one allocation. The extents follow the fixed fields, and an array
 * created with its shape known keeps its initial flat store in the same block,
 * after them - `data` then points at dynarray_inline_data(self). A resize that
 * outgrows the store moves it out of line and leaves the inline bytes unused;
 * only an out-of-line store is freed on its own (dynarray_free_store).
 *
 * BUCHAR/6-4: slots [product(shape), cap) are spare capacity. They own nothing
 * and their bytes are unspecified, so everything that walks elements - the
 * destructor, clone, hash and equality - counts product(shape), never `cap`.
 *
 * BUCHAR/6-5 (DG-6-5-B): the header's integers are `dynarray_header_int`, not
 * `int64_t`. Generated code tags an `int` element as the C type `long long`,
 * which is `int64_t` here, so with `int64_t` fields every element store might
 * have overwritten an extent and a loop re-read the header after each one.
 * `_BitInt(64)` is the one 64-bit integer clang gives an alias tag of its own -
 * an enum, `uint64_t` and a wrapping struct all keep `long long`'s. Size and
 * alignment are unchanged, and every field is read and written through this
 * type alone: a field reached through an `int64_t*` would put two tags on one
 * object and let the optimizer reorder the write past the read. The extents
 * are only ever copied as bytes. */
typedef _BitInt(64) dynarray_header_int;
_Static_assert(sizeof(dynarray_header_int) == sizeof(int64_t)
               && _Alignof(dynarray_header_int) == _Alignof(int64_t),
               "dynarray_header_int must lay out as int64_t");

struct BucharDynArray {
  void*               data;     /* flat row-major store, cap * elemSize bytes,
                                   or null                                     */
  dynarray_header_int rank;     /* compile-time rank, >= 1                     */
  dynarray_header_int cap;      /* allocated element slots, >= product(shape)  */
  dynarray_header_int elemSize;
  void*               elemDesc;
  dynarray_header_int shape[];  /* rank extents; product(shape) is the live
                                   count                                       */
};

/* BUCHAR/6-5 (DG-6-5-C): lowering states that a handle may be read for this
 * many bytes plus 8 per axis - kDynArrayFixedHeaderBytes in
 * languages/buchar/lowering/src/lower_ops.cpp. A field added here without
 * moving that constant would license reads past the header. */
_Static_assert(sizeof(struct BucharDynArray) == 40,
               "the fixed dynarray header is 40 bytes");

/* BUCHAR/6-13: the counts are `dynarray_header_int` for DG-6-5-B's reason. A
 * typed `int` element appended into the slot `buchar_list_append_slot` returns
 * is tagged `long long`, so with `int64_t` fields every append's store might
 * have overwritten `len` or `elemSize`, and a loop re-read them after each. */
struct BucharList {
  void*               data;      /* contiguous store, cap * elemSize bytes, or
                                    null */
  dynarray_header_int len;
  dynarray_header_int cap;       /* doubling growth from 4 */
  dynarray_header_int elemSize;
  void*               elemDesc;
};

/* Open addressing, linear probing, tombstone deletion, grow-only. `cap` is
 * always a power of two, so a probe index is `hash & (cap - 1)`.
 *
 * AoS slot layout (DG-5-B): { i8 state; i8[7] pad; i64 hash; i8[elemSize] key }
 * with stride 16 + align8(elemSize). It is not a C struct because the key is
 * inline and its size is a runtime value, which is also why the slot accessors
 * below are byte offsets rather than field names.
 *
 * `keyWitness` is a second, differently shaped witness - `i64(i64 op, i8* a,
 * i8* b)`, op 0 the hash of *a, op 1 the equality of *a and *b - installed at
 * construction and never null once the set is used. It is per-key-type and
 * emitted by lowering, exactly as an aggregate `elemDesc` is. */
struct BucharSet {
  void*   buckets;    /* one allocation of cap slots, or null when cap == 0    */
  int64_t count;      /* live keys                                            */
  int64_t used;       /* occupied + tombstoned; drives the 0.75 growth trigger */
  int64_t cap;
  int64_t elemSize;
  void*   elemDesc;
  void*   keyWitness;
};

/* Associative storage is structure-of-arrays: probing metadata, keys and values
 * have independent buffers. `keySize` and `valueSize` are target allocation
 * sizes supplied by lowering, hence valid strides for every supported type. */
struct BucharAssoc {
  int8_t*  states;
  int64_t* hashes;
  void*    keys;
  void*    values;
  int64_t  count;
  int64_t  used;
  int64_t  cap;
  int64_t  keySize;
  int64_t  valueSize;
  void*    keyDesc;
  void*    valueDesc;
  void*    keyWitness;
  /* BUCHAR/5-41 (DG-5-41-B): the slot the last successful `contains` found, or
   * -1. `value_addr` consumes it - one key comparison against that slot instead
   * of a second hash and probe - and every operation that moves or vacates a
   * slot clears it. It is a hint, never a proof: the comparison decides. */
  int64_t  memo;
  /* BUCHAR/5-42 (DG-5-42-A): the key word that `contains` probed with, for an
   * 8-byte key - a string's payload pointer, an integer's value. Only
   * `value_addr_paired` reads it, and only lowering's proof that its key is
   * that same immutable binding, alive since the `contains`, makes a match
   * stand in for the comparison. */
  uint64_t memoKey;
};

#define BUCHAR_SET_EMPTY      0
#define BUCHAR_SET_OCCUPIED   1
#define BUCHAR_SET_TOMBSTONE  2

#define BUCHAR_SET_KEY_OP_HASH  0
#define BUCHAR_SET_KEY_OP_EQ    1

typedef int64_t (*BucharSetKeyWitness)(int64_t op, void* a, void* b);

static int64_t set_stride(int64_t elem_size) {
  return 16 + ((elem_size + 7) & ~(int64_t)7);
}

static char* set_slot(const struct BucharSet* self, int64_t index,
                      int64_t stride) {
  return (char*)self->buckets + index * stride;
}

static int8_t set_slot_state_of(const char* slot) {
  return *(const int8_t*)slot;
}

static int64_t set_slot_hash_of(const char* slot) {
  return *(const int64_t*)(slot + 8);
}

static void* set_slot_key_of(char* slot) { return slot + 16; }

static int64_t set_call_key_witness(const struct BucharSet* self, int64_t op,
                                    void* a, void* b) {
  return ((BucharSetKeyWitness)self->keyWitness)(op, a, b);
}

/* FNV-1a, the combine the core set-key witness uses, so a collection leaf
 * hashed here folds into the same stream. */
#define BUCHAR_FNV_BASIS UINT64_C(0xcbf29ce484222325)

static uint64_t fnv_combine(uint64_t accumulator, uint64_t value) {
  return (accumulator ^ value) * UINT64_C(0x100000001b3);
}

/* The delegated element key witness a collection leaf is handed: the same
 * `i64(i64 op, i8* a, i8* b)` shape a set stores, passed in per call rather
 * than held, because here the collection is the key and its element type is the
 * caller's knowledge (S-2b, Option 1). */
typedef int64_t (*BucharElemKeyWitness)(int64_t op, void* a, void* b);

static int64_t call_elem_key_witness(void* witness, int64_t op, void* a,
                                     void* b) {
  return ((BucharElemKeyWitness)witness)(op, a, b);
}

/* BUCHAR/1-33: the per-element-type constructor a growth path is handed, and the
 * third shape of per-type glue this file calls without holding - beside the
 * ownership witness on `elemDesc` and the key witness above.
 *
 * It takes the slot and nothing else, which is what keeps it a pointer rather
 * than a description: everything about the element type is already closed over
 * at the site lowering emitted it, so this file learns no BUCHAR type from
 * calling one. Local to this fragment rather than in buchar_rt_shared.h,
 * because only this fragment has a path that exposes an unconstructed slot -
 * a list and a set grow their length only through an insertion that copies a
 * real element in. */
typedef void (*BucharElemConstructFn)(void* slot);

/* == dynarray ============================================================== */

static const BucleArcTypeDesc kBucharDynArrayDesc = {
  "dynarray",
  sizeof(struct BucharDynArray),
  buchar_dynarray_arc_destructor,
  0, 0, 0
};

/* Internal, where the IRBuilder definer made this LinkOnceODR + COMDAT. That
 * folding solved a per-module materialization problem: every module got its own
 * copy of the cache and the COMDAT fold was what collapsed them onto one
 * registry slot. RUNTIME-1 gave the program one runtime module, so this file is
 * compiled into it once, there is one definition and one slot - the answer
 * kBucharStringTypeId reached in RUNTIME-5, and the same for the four caches
 * below. */
static uint32_t kBucharDynArrayTypeId = BUCLE_RT_ARC_UNREGISTERED;

void buchar_dynarray_init(void) {
  if (kBucharDynArrayTypeId != BUCLE_RT_ARC_UNREGISTERED) return;
  kBucharDynArrayTypeId = bucle_arc_register_type((void*)&kBucharDynArrayDesc);
}

/* BUCHAR/6-11 (DG-6-11-A): the inline store starts at the first 32-byte
 * boundary past the extents, found from the object's own address, so no 32-byte
 * vector access to it spans two cache lines whatever alignment the heap gave the
 * block. A constant offset can only assume one. Rounded to 16 it put a rank-2
 * or rank-3 store 16 bytes past a boundary in every 32-byte-aligned block - the
 * large ones - and `matmul` at n = 300 paid 15% for it; rounded to suit those,
 * it would misalign the stores of the blocks the heap places 16 bytes off.
 *
 * Every array reserves the slack, store or not, so the address this computes is
 * inside the object or one past it. An array created without a store holds a
 * null `data` that is compared against it, and a reach past the object could
 * equal the store of a neighbouring heap block. */
enum { kDynArrayInlineAlign = 32 };

/* The payload bytes before the inline store, at most: the fixed fields, the
 * extents, and the slack the rounding below can consume. */
static int64_t dynarray_inline_reserve(int64_t rank) {
  return (int64_t)sizeof(struct BucharDynArray) + rank * 8
       + (kDynArrayInlineAlign - 1);
}

/* Rounded as a pointer, never through an integer: the result keeps the
 * allocation's provenance, so the optimizer still knows the store is the
 * object's own memory. */
static void* dynarray_inline_data(struct BucharDynArray* self) {
  char* const end = (char*)self->shape + self->rank * 8;
  return __builtin_align_up(end, kDynArrayInlineAlign);
}

static int64_t dynarray_product_of_shape(const struct BucharDynArray* self) {
  int64_t product = 1;
  for (int64_t axis = 0; axis < self->rank; ++axis) product *= self->shape[axis];
  return product;
}

/* Free the flat store unless it lives in the object itself. */
static void dynarray_free_store(struct BucharDynArray* self) {
  if (self->data != dynarray_inline_data(self))
    bucle_rt_free(self->data);   /* free(NULL) is a no-op for an empty array */
}

/* The BucleArcTypeDesc::destructor slot. It releases the live elements only:
 * since BUCHAR/6-4 a resize can leave spare slots past them that own nothing. */
void buchar_dynarray_arc_destructor(void* payload) {
  struct BucharDynArray* self = (struct BucharDynArray*)payload;
  buchar_arc_elems_release_n(self->elemDesc, self->data,
                             dynarray_product_of_shape(self), self->elemSize);
  dynarray_free_store(self);
}

/* The header and `inline_bytes` of store after the extents, zero-filled, as one
 * ARC object. */
static struct BucharDynArray* dynarray_alloc(int64_t rank, int64_t elem_size,
                                             int64_t inline_bytes) {
  buchar_dynarray_init();
  const int64_t reserve = dynarray_inline_reserve(rank);
  if (inline_bytes > INT64_MAX - reserve)
    bucle_rt_extent_error("dynarray", inline_bytes);
  struct BucharDynArray* self = bucle_arc_alloc_zeroed_checked(
      kBucharDynArrayTypeId, reserve + inline_bytes, "dynarray");
  self->rank     = rank;
  self->elemSize = elem_size;
  return self;
}

/* Rank only: every extent 0 and no store, for a value whose extents arrive
 * later through resize_nd. */
BucharDynArray* buchar_dynarray_new(int64_t rank, int64_t elem_size) {
  return (BucharDynArray*)dynarray_alloc(rank, elem_size, 0);
}

/* Fail on a negative extent, and on extents whose non-zero product passes
 * INT64_MAX; otherwise the element count of `extents`. Every shape enters an
 * array through here, at creation or resize, so each product of a stored shape
 * fits: the element count, and the rows and strides dynarray_resize_general
 * multiplies. That is why the bound is the non-zero product rather than the
 * count - a zero extent makes the count 0 while those partial products still
 * multiply the others. Unchecked, 2^32 by 2^32 wrapped to a count of 0 and an
 * empty store that every index passed its check against (BUCHAR/6-7). No
 * memory holds 2^63 elements, so that request is out of memory. */
static int64_t dynarray_checked_count(const int64_t* extents, int64_t rank,
                                      const char* site) {
  int64_t product = 1;
  int     empty   = 0;
  for (int64_t axis = 0; axis < rank; ++axis) {
    const int64_t extent = extents[axis];
    if (extent < 0) bucle_rt_extent_error(site, extent);
    if (extent == 0) {
      empty = 1;
      continue;
    }
    if (__builtin_mul_overflow(product, extent, &product))
      bucle_rt_out_of_memory(site);
  }
  return empty ? 0 : product;
}

/* Declaration-time construction with the extents known, so the zeroed flat
 * store is sized and placed in the same allocation. The extents are refused
 * per axis, as resize_nd refuses them, because two negative ones multiply into
 * a count that passes (BUCHAR/6-7); a rank-1 extent reports what its count
 * always did. The count is then checked exactly as the separate store's
 * allocation checked it. */
BucharDynArray* buchar_dynarray_new_shaped(int64_t rank, int64_t elem_size,
                                           void* shape) {
  const int64_t* extents = (const int64_t*)shape;
  const int64_t  product = dynarray_checked_count(extents, rank, "dynarray");
  const size_t bytes = bucle_rt_bytes_checked(product, (size_t)elem_size,
                                              "dynarray");
  /* The store shares the object's signed size with the header, so a byte count
   * that cannot sit beside it is refused naming the element count, as
   * bucle_rt_bytes_checked refuses one past SIZE_MAX. Cast unchecked, 2^60
   * eight-byte elements became a negative size, and the refusal printed a
   * negative count (BUCHAR/6-7). */
  if (bytes > (size_t)(INT64_MAX - dynarray_inline_reserve(rank)))
    bucle_rt_extent_error("dynarray", product);
  struct BucharDynArray* self =
      dynarray_alloc(rank, elem_size, (int64_t)bytes);
  for (int64_t axis = 0; axis < rank; ++axis) self->shape[axis] = extents[axis];
  self->data = dynarray_inline_data(self);
  self->cap  = product;
  return (BucharDynArray*)self;
}

int64_t buchar_dynarray_len(BucharDynArray* self) {
  return dynarray_product_of_shape(self);
}

int64_t buchar_dynarray_capacity(BucharDynArray* self) { return self->cap; }

/* The runtime half of `.dimensions(i)`, which must keep failing loudly on a
 * null array. */
int64_t buchar_dynarray_dimension(BucharDynArray* self, int64_t axis) {
  return self->shape[axis];
}

/* BUCHAR/1-14 (DG-1-14-A) reads the extents of the array an assignment is about
 * to replace, and that target slot can still hold the hoisted null of 5-22. The
 * caller passes the declared extent as the fallback, so a null target allocates
 * exactly as it did before 1-14 and lands on the 1-12 length guard. Kept
 * separate from the reader above for that reason alone. */
int64_t buchar_dynarray_dimension_or(BucharDynArray* self, int64_t axis,
                                     int64_t fallback) {
  if (!self) return fallback;
  return self->shape[axis];
}

/* Rank-1 push-back. No element copy-in: the appending lowering hands over an
 * owned value rather than a borrowed one.
 *
 * Also dead - no lowering site emits a call to it, the same as the rank-1
 * `resize` below. It zeroes the capacity it adds because the ARC destructor once
 * released `cap` elements rather than product(shape); since BUCHAR/6-4 the
 * destructor counts live elements and spare slots own nothing, so the zeroing
 * is now only tidiness. */
void buchar_dynarray_append(BucharDynArray* self, void* element) {
  const int64_t length = self->shape[0];
  if (length >= self->cap) {
    const int64_t capacity = self->cap < 4 ? 4 : self->cap * 2;
    const int64_t added    = capacity - self->cap;
    if (self->data == dynarray_inline_data(self)) {
      /* BUCHAR/6-3: an inline store is part of the object and cannot be
       * reallocated; it moves out of line with the same bytes. */
      void* moved = bucle_rt_alloc_n_checked(capacity, (size_t)self->elemSize,
                                             "dynarray.append");
      bucle_rt_copy(moved, self->data, (size_t)(self->cap * self->elemSize));
      self->data = moved;
    } else {
      self->data = bucle_rt_realloc_checked(self->data, capacity,
                                            (size_t)self->elemSize,
                                            "dynarray.append");
    }
    bucle_rt_zero((char*)self->data + self->cap * self->elemSize,
                  (size_t)(added * self->elemSize));
    self->cap  = capacity;
  }
  bucle_rt_copy((char*)self->data + length * self->elemSize, element,
                (size_t)self->elemSize);
  self->shape[0] = length + 1;
}

/* Rank-1 length change, and since BUCHAR/1-33 one call to resize_nd rather than
 * a second implementation of it.
 *
 * It used to be that second implementation, and disagreed with the first twice:
 * it neither retained what it kept nor released what it dropped - the 5-3
 * residual - and it zero-filled a grown slot where resize_nd now constructs one.
 * No lowering site has ever emitted a call to it, so neither defect was
 * reachable from BUCHAR source; the symbol is internal and exists because the
 * fragment link emits every body in the file. That is an argument for deleting
 * the divergence, not for leaving a published body wrong, and delegating removes
 * it without removing the symbol.
 *
 * The rank guard is the contract this function always had - "rank-1 length
 * change" - stated as a test instead of trusted. resize_nd reads `rank` extents
 * from `new_shape`, so handing it a one-element vector for a rank-2 array would
 * read past the end of a local. */
void buchar_dynarray_resize(BucharDynArray* self, int64_t length,
                            void* construct) {
  int64_t new_shape[1];
  if (self->rank != 1) return;
  new_shape[0] = length;
  buchar_dynarray_resize_nd(self, new_shape, construct);
}

/* Terminating range diagnostic. The IRBuilder body spelled this as one printf
 * with an embedded format; the platform door offers text and numbers, and the
 * bytes reaching stdout are the same. */
void buchar_dynarray_oob(int64_t index, int64_t bound) {
  bucle_rt_print_cstr("dynarray index ");
  bucle_rt_print_i64(index);
  bucle_rt_print_cstr(" out of range [0, ");
  bucle_rt_print_i64(bound);
  bucle_rt_print_cstr(")\n");
  bucle_rt_exit(1);
}

/* Row-major flat offset from `shape`, with a per-axis bounds check. One helper
 * behind four entry points: the rank is a compile-time property of the indexed
 * type, so lowering picks the arity and the loop unrolls at each of them. */
static void* dynarray_addr(struct BucharDynArray* self, const int64_t* index,
                           int64_t axes) {
  int64_t flat = 0;
  for (int64_t axis = 0; axis < axes; ++axis) {
    const int64_t bound = self->shape[axis];
    if (index[axis] < 0 || index[axis] >= bound)
      buchar_dynarray_oob(index[axis], bound);
    flat = flat * bound + index[axis];
  }
  return (char*)self->data + flat * self->elemSize;
}

void* buchar_dynarray_addr1(BucharDynArray* self, int64_t i0) {
  const int64_t index[1] = { i0 };
  return dynarray_addr(self, index, 1);
}

void* buchar_dynarray_addr2(BucharDynArray* self, int64_t i0, int64_t i1) {
  const int64_t index[2] = { i0, i1 };
  return dynarray_addr(self, index, 2);
}

void* buchar_dynarray_addr3(BucharDynArray* self, int64_t i0, int64_t i1,
                            int64_t i2) {
  const int64_t index[3] = { i0, i1, i2 };
  return dynarray_addr(self, index, 3);
}

void* buchar_dynarray_addr4(BucharDynArray* self, int64_t i0, int64_t i1,
                            int64_t i2, int64_t i3) {
  const int64_t index[4] = { i0, i1, i2, i3 };
  return dynarray_addr(self, index, 4);
}

/* No bounds check by contract: declaration-time array-literal population emits
 * exactly product(shape) writes with compile-time flat indices in range. */
void* buchar_dynarray_flat_addr(BucharDynArray* self, int64_t flat) {
  return (char*)self->data + flat * self->elemSize;
}

/* BUCHAR/6-3 - the two halves of an element access that a loop hoists.
 *
 * A loop whose body cannot change an array's header reads its store with
 * buchar_dynarray_data and its extents with buchar_dynarray_dimension_or once,
 * before the loop, and each access then takes an at-helper. Those read no
 * memory: an element store may alias anything, so a header read left inside the
 * loop would be repeated after every store, which is the whole defect. The
 * bounds check stays, against the hoisted extents, with addrK's order and
 * diagnostic.
 *
 * Null-safe, as dimension_or is: the loads run on loop entry even when the body
 * never does. */
void* buchar_dynarray_data(BucharDynArray* self) {
  return self ? self->data : 0;
}

static void* dynarray_at(void* data, const int64_t* index, const int64_t* bound,
                         int64_t axes, int64_t elem_size) {
  int64_t flat = 0;
  for (int64_t axis = 0; axis < axes; ++axis) {
    if (index[axis] < 0 || index[axis] >= bound[axis])
      buchar_dynarray_oob(index[axis], bound[axis]);
    flat = flat * bound[axis] + index[axis];
  }
  return (char*)data + flat * elem_size;
}

void* buchar_dynarray_at1(void* data, int64_t i0, int64_t n0,
                          int64_t elem_size) {
  const int64_t index[1] = { i0 };
  const int64_t bound[1] = { n0 };
  return dynarray_at(data, index, bound, 1, elem_size);
}

void* buchar_dynarray_at2(void* data, int64_t i0, int64_t i1, int64_t n0,
                          int64_t n1, int64_t elem_size) {
  const int64_t index[2] = { i0, i1 };
  const int64_t bound[2] = { n0, n1 };
  return dynarray_at(data, index, bound, 2, elem_size);
}

void* buchar_dynarray_at3(void* data, int64_t i0, int64_t i1, int64_t i2,
                          int64_t n0, int64_t n1, int64_t n2,
                          int64_t elem_size) {
  const int64_t index[3] = { i0, i1, i2 };
  const int64_t bound[3] = { n0, n1, n2 };
  return dynarray_at(data, index, bound, 3, elem_size);
}

void* buchar_dynarray_at4(void* data, int64_t i0, int64_t i1, int64_t i2,
                          int64_t i3, int64_t n0, int64_t n1, int64_t n2,
                          int64_t n3, int64_t elem_size) {
  const int64_t index[4] = { i0, i1, i2, i3 };
  const int64_t bound[4] = { n0, n1, n2, n3 };
  return dynarray_at(data, index, bound, 4, elem_size);
}

/* BUCHAR/1-18B - the reshape thunk a `.bud` load calls back into.
 *
 * WHY A CALLBACK AT ALL. The container is BUCLE's and must not know what a
 * BucharDynArray is; reconstructing a value whose extents came from the file
 * means resizing one, which is exactly the knowledge it must not have. So the
 * reader hands the shape back across the boundary and asks the language to make
 * room, and the language answers with the address to fill. Neither side learns
 * the other's layout, and the direction of the call is the only thing that had
 * to be decided.
 *
 * It is passed to bucle_bud_load as an opaque pointer and called through a
 * function-pointer typedef there - the convention the collection element
 * witnesses already use, rather than a new one.
 *
 * The dense arm only. A COO or CSR destination needs its component buffers
 * sized together and gets a thunk of its own; both are refused in the semantic
 * layer until then, so an unreachable arm here would be a claim this slice
 * cannot honour.
 *
 * Ownership: the element type is a numeric scalar, which the semantic layer has
 * already proved (a managed element is deferred to the general serializer), so
 * there is no ARC traffic here at all - resize_nd's move discipline has nothing
 * to move and the fill that follows is a plain byte copy. That is why this thunk
 * can be as short as it is, and it is the reason the acceptance predicate is
 * narrower than the raw-transfer one. */
int64_t buchar_bud_reshape_dynarray(BucharDynArray* owner, const int64_t* shape,
                                    int64_t rank, int64_t count,
                                    int64_t index0_count, int64_t index1_count,
                                    void** values, void** index0,
                                    void** index1) {
  struct BucharDynArray* self = (struct BucharDynArray*)owner;
  if (!self || !values) return 1;
  if (index0_count != 0 || index1_count != 0) return 1;   /* not a dense load */
  if (rank != self->rank) return 1;

  /* Resize even when the extents already agree: the call is cheap when nothing
   * changes, and branching on equality here would mean this thunk deciding what
   * "already the right shape" means for a collection whose invariants belong to
   * the code above. */
  buchar_dynarray_resize_nd(self, (void*)(intptr_t)shape, 0);

  if (count == 0) { *values = 0; *index0 = 0; *index1 = 0; return 0; }
  if (!self->data) return 1;
  *values = buchar_dynarray_flat_addr(self, 0);
  *index0 = 0;
  *index1 = 0;
  return 0;
}

/* Value semantics (DG-5-N): `var b = a` must not alias, so the clone copies the
 * shape vector and the flat store and then copies each element *in*, which is a
 * retain for a shared-immutable string and a deep clone for a value collection.
 * A no-op when elemDesc is null. Since BUCHAR/6-3 the copy is one allocation,
 * its store inline, whatever the source's store was; since BUCHAR/6-4 it holds
 * the live elements alone, without the source's spare capacity. */
BucharDynArray* buchar_dynarray_clone(BucharDynArray* source) {
  struct BucharDynArray* src = (struct BucharDynArray*)source;
  const int64_t live = dynarray_product_of_shape(src);
  const size_t bytes = bucle_rt_bytes_checked(live, (size_t)src->elemSize,
                                              "dynarray.clone");
  struct BucharDynArray* self =
      dynarray_alloc(src->rank, src->elemSize, (int64_t)bytes);
  self->elemDesc = src->elemDesc;    /* borrowed, as everywhere else */
  bucle_rt_copy(self->shape, src->shape, (size_t)(src->rank * 8));
  self->data = dynarray_inline_data(self);
  self->cap  = live;
  if (live > 0) {
    bucle_rt_copy(self->data, src->data, (size_t)(live * src->elemSize));
    buchar_arc_elems_copyin_n(src->elemDesc, self->data, live, src->elemSize);
  }
  return (BucharDynArray*)self;
}

/* BUCHAR/6-12 (DG-6-12-A): `target = source` from a borrowed array, under the
 * contract of bucle_string_arc_append - the caller's reference to `target` is
 * consumed and the returned handle is stored in its place.
 *
 * A target nothing else holds, with the source's rank, extents and element,
 * keeps its store: its elements are released and the source's copied in. A
 * clone allocates a store and the release frees one, and on Windows a freed
 * block of 60-82 KB goes back to the system and faults in again on the next
 * assignment - `lu` paid 20 page faults a trial for it at n = 100. Any other
 * target is replaced by a clone, which is what every assignment did before.
 *
 * The count proves the target unshared because every borrow retains
 * (DG-1-58-A); a count too high costs the clone, never a wrong value. The
 * source is never inside the target - an element is of another type - so the
 * target's elements can be released before the source's are copied in. The
 * store, its capacity and the extents are unchanged, so nothing lowering
 * hoisted from the header goes stale. */
static int dynarray_same_shape(const struct BucharDynArray* a,
                               const struct BucharDynArray* b) {
  if (a->rank != b->rank || a->elemSize != b->elemSize
      || a->elemDesc != b->elemDesc)
    return 0;
  return bucle_rt_equal(a->shape, b->shape, (size_t)(a->rank * 8));
}

BucharDynArray* buchar_dynarray_assign(BucharDynArray* target,
                                       BucharDynArray* source) {
  struct BucharDynArray* dst = (struct BucharDynArray*)target;
  struct BucharDynArray* src = (struct BucharDynArray*)source;
  if (dst == src) return target;
  if (!dst || bucle_arc_refcount(dst) != 1 || !dynarray_same_shape(dst, src)) {
    BucharDynArray* copy = buchar_dynarray_clone(source);
    if (dst) bucle_arc_release(dst);
    return copy;
  }
  const int64_t live = dynarray_product_of_shape(src);
  if (live > 0) {
    buchar_arc_elems_release_n(dst->elemDesc, dst->data, live, dst->elemSize);
    bucle_rt_copy(dst->data, src->data, (size_t)(live * src->elemSize));
    buchar_arc_elems_copyin_n(dst->elemDesc, dst->data, live, dst->elemSize);
  }
  return target;
}

/* Per-axis resize at unchanged rank: the overlapping block is preserved by
 * multi-index position, newly exposed regions are constructed and shrunk
 * regions dropped.
 *
 * BUCHAR/1-33 (DG-1-33-A). A newly exposed slot used to be left as the zero the
 * allocator gave it, which for an ARC element is a null handle, and the first
 * read of one segfaulted - `d.resize(4)` then `d[3]` on a `dynarray[string, 1]`.
 * A DECLARATION has constructed every ARC leaf it exposes since 1-30, so growth
 * answering differently was the whole defect; it now answers the same way, and
 * through the same walk.
 *
 * WHY A THUNK. That walk is `construct_arc_value_at`, which emits BIR: what a
 * `list[int]` element needs is `buchar_list_new(4)` and what a
 * `dynarray[int, 2]` element needs is a new_shaped call with its extents, and
 * neither the element size nor the extents are anywhere on this payload -
 * `elemDesc` is a witness over a slot, not a description of a type. So the
 * language emits the constructor per element type at lowering and passes its
 * address, exactly as it already passes the aggregate element witness through
 * `buchar_dynarray_mark_witness`. This file learns nothing new about a BUCHAR
 * type, which is the reason the answer is a pointer rather than a parameter
 * block.
 *
 * `construct` is null for a POD element - there is nothing to build - and for
 * the three callers that overwrite every slot immediately afterwards: the `.bud`
 * dense load, its reshape thunk above, and the text-substrate reader. A null
 * leaves the zero-fill exactly as it was, so those paths are byte-identical.
 *
 * BUCHAR/6-4. Two paths, chosen by which axes change. When only the leading
 * axis does - every rank-1 resize, an unchanged shape, and adding or removing
 * whole rows - the survivors are a prefix of the flat store before and after,
 * so the store stays where it is: a shrink releases the dropped tail in place,
 * a growth within `cap` zeroes and constructs the new tail, and only a growth
 * past `cap` moves the store, to half again its capacity. Repeated growth by one
 * is therefore amortised constant rather than a copy of the array each time.
 * Any other change moves rows, and takes the general path. A negative extent is
 * refused per axis before either runs; two of them used to multiply into a
 * count that passed. */

/* Give the store room for `needed` elements, keeping its `live` ones. An inline
 * store is part of the object and cannot be reallocated, so it moves out of line
 * with the same bytes and the inline block is left unused, never freed on its
 * own. The spare slots this adds are not initialised: they own nothing, and the
 * growth that exposes one zeroes it first. */
static void dynarray_grow_store(struct BucharDynArray* self, int64_t live,
                                int64_t needed) {
  int64_t capacity = self->cap + self->cap / 2;
  if (capacity < needed) capacity = needed;
  const size_t elem_size = (size_t)self->elemSize;
  if (self->data == dynarray_inline_data(self)) {
    void* moved =
        bucle_rt_alloc_n_checked(capacity, elem_size, "dynarray.resize");
    bucle_rt_copy(moved, self->data, (size_t)live * elem_size);
    self->data = moved;
  } else {
    self->data = bucle_rt_realloc_checked(self->data, capacity, elem_size,
                                          "dynarray.resize");
  }
  self->cap = capacity;
}

/* Only the leading axis changes, so the flat prefix [0, min(old, new)) holds
 * every survivor at its own offset and nothing moves. The shape is published
 * before the dropped tail is released and before the new tail is constructed,
 * for the general path's reason: a constructor that takes the out-of-memory
 * door must leave a consistent array behind. */
static void dynarray_resize_leading(struct BucharDynArray* self,
                                    const int64_t* new_shape, int64_t new_live,
                                    void* construct) {
  const int64_t old_live  = dynarray_product_of_shape(self);
  const int64_t elem_size = self->elemSize;
  if (new_live > self->cap) dynarray_grow_store(self, old_live, new_live);
  char* const tail = (char*)self->data
                     + (new_live < old_live ? new_live : old_live) * elem_size;
  if (new_live > old_live)
    bucle_rt_zero(tail, (size_t)((new_live - old_live) * elem_size));
  for (int64_t axis = 0; axis < self->rank; ++axis)
    self->shape[axis] = new_shape[axis];

  if (new_live < old_live) {
    buchar_arc_elems_release_n(self->elemDesc, tail, old_live - new_live,
                               elem_size);
    return;
  }
  if (!construct) return;
  const BucharElemConstructFn build = (BucharElemConstructFn)construct;
  for (int64_t k = 0; k < new_live - old_live; ++k)
    build(tail + k * elem_size);
}

/* Is `row` of the new shape inside the kept block? `kept` holds min(old, new)
 * for each axis but the last; the row is decoded by the new shape's extents. */
static int dynarray_row_is_kept(int64_t row, const int64_t* new_shape,
                                const int64_t* kept, int64_t last) {
  for (int64_t axis = last - 1; axis >= 0; --axis) {
    if (row % new_shape[axis] >= kept[axis]) return 0;
    row /= new_shape[axis];
  }
  return 1;
}

/* Room for the kept extents of every axis but the last without allocating,
 * up to this rank; a higher one takes the checked heap door. */
#define BUCHAR_DYNARRAY_INLINE_AXES 8

/* An axis past the leading one changes, so rows move and the store is rebuilt
 * at exactly the new count. The walk is by rows - every axis but the last - and
 * each kept row is one copy of its overlapping run, so a row index is decoded
 * once per row rather than once per element.
 *
 * The element balance is a move rather than a copy: each survivor is retained
 * as it lands in the new buffer and then every old element is released, so
 * ownership transfers and only the dropped ones are actually freed. A POD
 * element skips both loops, which would only call dispatchers that no-op. */
static void dynarray_resize_general(struct BucharDynArray* self,
                                    const int64_t* new_shape, int64_t new_live,
                                    void* construct) {
  const int64_t rank      = self->rank;
  const int64_t last      = rank - 1;
  const int64_t elem_size = self->elemSize;
  void* const   elem_desc = self->elemDesc;
  const int64_t old_live  = dynarray_product_of_shape(self);
  char* const   old_data  = (char*)self->data;

  int64_t  kept_inline[BUCHAR_DYNARRAY_INLINE_AXES];
  int64_t* kept = last <= BUCHAR_DYNARRAY_INLINE_AXES
      ? kept_inline
      : bucle_rt_alloc_n_checked(last, 8, "dynarray.resize");
  int64_t kept_rows = 1;
  int64_t new_rows  = 1;
  for (int64_t axis = 0; axis < last; ++axis) {
    const int64_t old_extent = self->shape[axis];
    const int64_t new_extent = new_shape[axis];
    kept[axis] = old_extent < new_extent ? old_extent : new_extent;
    kept_rows *= kept[axis];
    new_rows  *= new_extent;
  }
  const int64_t old_run  = self->shape[last];
  const int64_t new_run  = new_shape[last];
  const int64_t kept_run = old_run < new_run ? old_run : new_run;

  char* const new_data = bucle_rt_alloc_zeroed_checked(
      new_live, (size_t)elem_size, "dynarray.resize");
  const int64_t copy_rows = kept_run > 0 ? kept_rows : 0;
  for (int64_t row = 0; row < copy_rows; ++row) {
    int64_t remainder  = row;
    int64_t old_offset = 0;
    int64_t new_offset = 0;
    int64_t old_stride = old_run;
    int64_t new_stride = new_run;
    for (int64_t axis = last - 1; axis >= 0; --axis) {
      const int64_t coordinate = remainder % kept[axis];
      remainder  /= kept[axis];
      old_offset += coordinate * old_stride;
      new_offset += coordinate * new_stride;
      old_stride *= self->shape[axis];
      new_stride *= new_shape[axis];
    }
    char* const destination = new_data + new_offset * elem_size;
    bucle_rt_copy(destination, old_data + old_offset * elem_size,
                  (size_t)(kept_run * elem_size));
    if (elem_desc)
      for (int64_t k = 0; k < kept_run; ++k)
        buchar_arc_elem_retain(elem_desc, destination + k * elem_size);
  }

  if (elem_desc)
    buchar_arc_elems_release_n(elem_desc, old_data, old_live, elem_size);
  dynarray_free_store(self);

  self->data = new_data;
  self->cap  = new_live;
  for (int64_t axis = 0; axis < rank; ++axis)
    self->shape[axis] = new_shape[axis];

  /* Every slot the survivor walk did not write: the tail of a kept row, and
   * the whole of a row outside the kept block - an L-shaped region for a higher
   * rank. Decoded by the new shape, so it reaches exactly the addresses the
   * walk left alone and cannot construct over a survivor.
   *
   * Deliberately AFTER the three fields are published, though a constructor gets
   * one slot address and reads nothing else. Two reasons, and the second is the
   * one that matters: an element constructor allocates, so it can take
   * 1-28's out-of-memory door and not return, and the array it leaves behind
   * must be a consistent one whose remaining slots are the allocator's nulls -
   * not a payload still pointing at the buffer freed above.
   *
   * A zero last extent leaves no slot in any row, so the walk is skipped
   * rather than run over rows that hold nothing: `(2^31, 2^31, 0)` was 2^62
   * empty iterations (BUCHAR/6-7). */
  if (construct && new_run > 0) {
    const BucharElemConstructFn build = (BucharElemConstructFn)construct;
    for (int64_t row = 0; row < new_rows; ++row) {
      char* const slots = new_data + row * new_run * elem_size;
      const int64_t first =
          dynarray_row_is_kept(row, new_shape, kept, last) ? kept_run : 0;
      for (int64_t k = first; k < new_run; ++k)
        build(slots + k * elem_size);
    }
  }

  if (kept != kept_inline) bucle_rt_free(kept);
}

void buchar_dynarray_resize_nd(BucharDynArray* self, void* shape,
                               void* construct) {
  const int64_t* new_shape = (const int64_t*)shape;
  const int64_t  rank      = self->rank;
  const int64_t  new_live  = dynarray_checked_count(new_shape, rank,
                                                   "dynarray.resize");
  for (int64_t axis = 1; axis < rank; ++axis) {
    if (self->shape[axis] != new_shape[axis]) {
      dynarray_resize_general(self, new_shape, new_live, construct);
      return;
    }
  }
  dynarray_resize_leading(self, new_shape, new_live, construct);
}

/* A dynarray used as, or inside, a set key hashes by content. The rank and each
 * extent are folded first, so the same elements in different shapes do not
 * collide, and each element is delegated to its own type's key witness. */
int64_t buchar_dynarray_hash_with(BucharDynArray* self, void* elem_witness) {
  uint64_t accumulator = fnv_combine(BUCHAR_FNV_BASIS, (uint64_t)self->rank);
  int64_t count = 1;
  for (int64_t axis = 0; axis < self->rank; ++axis) {
    const int64_t extent = self->shape[axis];
    accumulator = fnv_combine(accumulator, (uint64_t)extent);
    count *= extent;
  }
  for (int64_t i = 0; i < count; ++i) {
    const int64_t element = call_elem_key_witness(
        elem_witness, 0, (char*)self->data + i * self->elemSize, 0);
    accumulator = fnv_combine(accumulator, (uint64_t)element);
  }
  return (int64_t)accumulator;
}

int64_t buchar_dynarray_eq_with(BucharDynArray* a, BucharDynArray* b,
                                void* elem_witness) {
  if (a->rank != b->rank) return 0;
  int64_t count = 1;
  for (int64_t axis = 0; axis < a->rank; ++axis) {
    if (a->shape[axis] != b->shape[axis]) return 0;
    count *= a->shape[axis];
  }
  for (int64_t i = 0; i < count; ++i) {
    const int64_t offset = i * a->elemSize;
    if (!call_elem_key_witness(elem_witness, 1, (char*)a->data + offset,
                               (char*)b->data + offset))
      return 0;
  }
  return 1;
}

/* == list ================================================================== */

static const BucleArcTypeDesc kBucharListDesc = {
  "list",
  sizeof(struct BucharList),
  buchar_list_arc_destructor,
  0, 0, 0
};

static uint32_t kBucharListTypeId = BUCLE_RT_ARC_UNREGISTERED;

void buchar_list_init(void) {
  if (kBucharListTypeId != BUCLE_RT_ARC_UNREGISTERED) return;
  kBucharListTypeId = bucle_arc_register_type((void*)&kBucharListDesc);
}

void buchar_list_arc_destructor(void* payload) {
  struct BucharList* self = (struct BucharList*)payload;
  buchar_arc_elems_release_n(self->elemDesc, self->data, self->len,
                             self->elemSize);
  bucle_rt_free(self->data);   /* free(NULL) is a no-op for an empty list */
}

BucharList* buchar_list_new(int64_t elem_size) {
  buchar_list_init();
  struct BucharList* self = bucle_arc_alloc_checked(kBucharListTypeId, "list");
  self->data     = 0;
  self->len      = 0;
  self->cap      = 0;
  self->elemSize = elem_size;
  self->elemDesc = 0;
  return (BucharList*)self;
}

int64_t buchar_list_len(BucharList* self) { return self->len; }

int64_t buchar_list_capacity(BucharList* self) { return self->cap; }

/* Doubling from a floor of four, and doubling until `min_capacity` fits rather
 * than once: a single bulk insert - `extend` - must not need a second growth.
 *
 * Out of line and cold (BUCHAR/6-13, DG-6-13-A): inlined, the doubling loop and
 * the checked reallocation made every insertion too large for the program's
 * inliner, and an append left as a call clobbers everything its caller's loop
 * holds in registers. With growth apart, the capacity test inlines. */
static void list_grow(struct BucharList* self, int64_t min_capacity)
    __attribute__((noinline, cold));

static void list_grow(struct BucharList* self, int64_t min_capacity) {
  int64_t grown = self->cap < 4 ? 4 : self->cap;
  while (grown < min_capacity) grown *= 2;
  self->data = bucle_rt_realloc_checked(self->data, grown,
                                        (size_t)self->elemSize, "list.reserve");
  self->cap  = grown;
}

void buchar_list_reserve(BucharList* self, int64_t min_capacity) {
  if (self->cap >= min_capacity) return;
  list_grow(self, min_capacity);
}

void buchar_list_oob(int64_t index, int64_t bound) {
  bucle_rt_print_cstr("list index ");
  bucle_rt_print_i64(index);
  bucle_rt_print_cstr(" out of range [0, ");
  bucle_rt_print_i64(bound);
  bucle_rt_print_cstr(")\n");
  bucle_rt_exit(1);
}

void* buchar_list_addr(BucharList* self, int64_t index) {
  if (index < 0 || index >= self->len) buchar_list_oob(index, self->len);
  return (char*)self->data + index * self->elemSize;
}

/* The list co-owns what it holds, so an element entering it is copied in -
 * retained for a shared-immutable string, deep-cloned for a value collection,
 * and left alone for a POD. */
void buchar_list_append(BucharList* self, void* element) {
  const int64_t length = self->len;
  buchar_list_reserve(self, length + 1);
  char* destination = (char*)self->data + length * self->elemSize;
  bucle_rt_copy(destination, element, (size_t)self->elemSize);
  buchar_arc_elem_copyin(self->elemDesc, destination);
  self->len = length + 1;
}

/* Push-back that hands the caller the new slot instead of copying into it
 * (BUCHAR/6-13, DG-6-13-A). For an element with no ARC part, lowering stores
 * the value into the slot with a typed store, where `buchar_list_append`'s copy
 * is a `memcpy` of a size read at run time that may write anywhere. The slot is
 * counted on return, so the caller writes it before anything reads the list. */
void* buchar_list_append_slot(BucharList* self) {
  const int64_t length = self->len;
  buchar_list_reserve(self, length + 1);
  self->len = length + 1;
  return (char*)self->data + length * self->elemSize;
}

/* `index` is clamped into [0, len]; clamping to len makes it an append. */
void buchar_list_insert(BucharList* self, int64_t index, void* element) {
  const int64_t length = self->len;
  int64_t at = index < 0 ? 0 : index;
  if (at > length) at = length;
  buchar_list_reserve(self, length + 1);
  char* slot = (char*)self->data + at * self->elemSize;
  bucle_rt_move(slot + self->elemSize, slot,
                (size_t)((length - at) * self->elemSize));
  bucle_rt_copy(slot, element, (size_t)self->elemSize);
  buchar_arc_elem_copyin(self->elemDesc, slot);
  self->len = length + 1;
}

/* Both pops move the element out rather than copying it: the caller receives
 * the list's ownership, so neither releases. */
void buchar_list_pop_last(BucharList* self, void* out) {
  const int64_t length = self->len;
  if (length <= 0) buchar_list_oob(0, 0);
  const int64_t last = length - 1;
  bucle_rt_copy(out, (char*)self->data + last * self->elemSize,
                (size_t)self->elemSize);
  self->len = last;
}

void buchar_list_pop_at(BucharList* self, int64_t index, void* out) {
  const int64_t length = self->len;
  if (index < 0 || index >= length) buchar_list_oob(index, length);
  char* slot = (char*)self->data + index * self->elemSize;
  bucle_rt_copy(out, slot, (size_t)self->elemSize);
  bucle_rt_move(slot, slot + self->elemSize,
                (size_t)((length - index - 1) * self->elemSize));
  self->len = length - 1;
}

/* Removes the first byte-equal occurrence, and is a no-op when there is none. */
void buchar_list_remove(BucharList* self, void* element) {
  const int64_t length    = self->len;
  const int64_t elem_size = self->elemSize;
  char* const   data      = (char*)self->data;
  for (int64_t i = 0; i < length; ++i) {
    char* slot = data + i * elem_size;
    if (!bucle_rt_equal(slot, element, (size_t)elem_size)) continue;
    buchar_arc_elem_release(self->elemDesc, slot);
    bucle_rt_move(slot, slot + elem_size,
                  (size_t)((length - i - 1) * elem_size));
    self->len = length - 1;
    return;
  }
}

/* B5-3 (DG-B5-1a). A `string` element slot holds an ARC pointer, so the byte
 * compare above matches by object identity; this variant compares content,
 * which is what makes `l.remove("lit")` drop an equal-but-distinct string.
 * Lowering picks it by element type, and everything else is identical. */
void buchar_list_remove_str(BucharList* self, void* element) {
  BucharString* wanted = *(BucharString**)element;
  const int64_t length    = self->len;
  const int64_t elem_size = self->elemSize;
  char* const   data      = (char*)self->data;
  for (int64_t i = 0; i < length; ++i) {
    char* slot = data + i * elem_size;
    if (!buchar_string_eq(*(BucharString**)slot, wanted)) continue;
    buchar_arc_elem_release(self->elemDesc, slot);
    bucle_rt_move(slot, slot + elem_size,
                  (size_t)((length - i - 1) * elem_size));
    self->len = length - 1;
    return;
  }
}

/* A variant's equality contract is tag-aware and compares string alternatives
 * by value. Raw bytes would instead compare the string handle, so list removal
 * delegates the predicate to the variant runtime while retaining the ordinary
 * list ownership and compaction rules. */
void buchar_list_remove_variant(BucharList* self, void* element) {
  const int64_t length    = self->len;
  const int64_t elem_size = self->elemSize;
  char* const   data      = (char*)self->data;
  for (int64_t i = 0; i < length; ++i) {
    char* slot = data + i * elem_size;
    if (!buchar_variant_eq(slot, element)) continue;
    buchar_arc_elem_release(self->elemDesc, slot);
    bucle_rt_move(slot, slot + elem_size,
                  (size_t)((length - i - 1) * elem_size));
    self->len = length - 1;
    return;
  }
}

/* BUCHAR/5-40 (DG-5-40-A). An aggregate or collection element compares by value
 * through the element type's key witness - the equality a set of that type uses
 * - so `l.remove(["abc", "5"])` drops an equal array whose strings are other
 * objects. The byte compare above matched every string or collection leaf by
 * identity and never found one. Ownership and compaction are unchanged. */
void buchar_list_remove_with(BucharList* self, void* element,
                             void* elem_witness) {
  const int64_t length    = self->len;
  const int64_t elem_size = self->elemSize;
  char* const   data      = (char*)self->data;
  for (int64_t i = 0; i < length; ++i) {
    char* slot = data + i * elem_size;
    if (!call_elem_key_witness(elem_witness, 1, slot, element)) continue;
    buchar_arc_elem_release(self->elemDesc, slot);
    bucle_rt_move(slot, slot + elem_size,
                  (size_t)((length - i - 1) * elem_size));
    self->len = length - 1;
    return;
  }
}

void buchar_list_extend(BucharList* self, BucharList* other) {
  const int64_t length    = self->len;
  const int64_t elem_size = self->elemSize;
  const int64_t added     = other->len;
  void*         source    = other->data;
  buchar_list_reserve(self, length + added);
  char* destination = (char*)self->data + length * elem_size;
  bucle_rt_copy(destination, source, (size_t)(added * elem_size));
  buchar_arc_elems_copyin_n(self->elemDesc, destination, added, elem_size);
  self->len = length + added;
}

void buchar_list_reverse(BucharList* self) {
  const int64_t elem_size = self->elemSize;
  const int64_t length    = self->len;
  char* const   data      = (char*)self->data;
  void* scratch = bucle_rt_alloc_checked(elem_size, "list.reverse");
  for (int64_t i = 0; i < length - 1 - i; ++i) {
    char* low  = data + i * elem_size;
    char* high = data + (length - 1 - i) * elem_size;
    bucle_rt_copy(scratch, low, (size_t)elem_size);
    bucle_rt_copy(low, high, (size_t)elem_size);
    bucle_rt_copy(high, scratch, (size_t)elem_size);
  }
  bucle_rt_free(scratch);
}

/* Drops every element but keeps the buffer and the capacity. */
void buchar_list_clear(BucharList* self) {
  buchar_arc_elems_release_n(self->elemDesc, self->data, self->len,
                             self->elemSize);
  self->len = 0;
}

BucharList* buchar_list_clone(BucharList* source) {
  struct BucharList* src = (struct BucharList*)source;
  const int64_t elem_size = src->elemSize;
  const int64_t length    = src->len;
  struct BucharList* self = (struct BucharList*)buchar_list_new(elem_size);
  self->elemDesc = src->elemDesc;
  if (length > 0) {
    const size_t bytes = (size_t)(length * elem_size);
    void* data = bucle_rt_alloc_n_checked(length, (size_t)elem_size,
                                          "list.clone");
    bucle_rt_copy(data, src->data, bytes);
    self->data = data;
    self->len  = length;
    self->cap  = length;          /* an exact fit, not the doubling ladder */
    buchar_arc_elems_copyin_n(src->elemDesc, data, length, elem_size);
  }
  return (BucharList*)self;
}

/* BUCHAR/6-12 (DG-6-12-A): `target = source` from a borrowed list, under
 * buchar_dynarray_assign's contract. A target nothing else holds whose buffer
 * fits the source's elements keeps it, and its capacity, as `std::vector`'s
 * assignment does; any other target is replaced by a clone. */
BucharList* buchar_list_assign(BucharList* target, BucharList* source) {
  struct BucharList* dst = (struct BucharList*)target;
  struct BucharList* src = (struct BucharList*)source;
  if (dst == src) return target;
  if (!dst || bucle_arc_refcount(dst) != 1 || dst->elemSize != src->elemSize
      || dst->elemDesc != src->elemDesc || dst->cap < src->len) {
    BucharList* copy = buchar_list_clone(source);
    if (dst) bucle_arc_release(dst);
    return copy;
  }
  const int64_t elem_size = dst->elemSize;
  const int64_t length    = src->len;
  buchar_arc_elems_release_n(dst->elemDesc, dst->data, dst->len, elem_size);
  if (length > 0) {
    bucle_rt_copy(dst->data, src->data, (size_t)(length * elem_size));
    buchar_arc_elems_copyin_n(dst->elemDesc, dst->data, length, elem_size);
  }
  dst->len = length;
  return target;
}

/* The length is folded first, so `[]` and `[0]` do not hash alike. */
int64_t buchar_list_hash_with(BucharList* self, void* elem_witness) {
  uint64_t accumulator = fnv_combine(BUCHAR_FNV_BASIS, (uint64_t)self->len);
  for (int64_t i = 0; i < self->len; ++i) {
    const int64_t element = call_elem_key_witness(
        elem_witness, 0, (char*)self->data + i * self->elemSize, 0);
    accumulator = fnv_combine(accumulator, (uint64_t)element);
  }
  return (int64_t)accumulator;
}

int64_t buchar_list_eq_with(BucharList* a, BucharList* b, void* elem_witness) {
  if (a->len != b->len) return 0;
  for (int64_t i = 0; i < a->len; ++i) {
    const int64_t offset = i * a->elemSize;
    if (!call_elem_key_witness(elem_witness, 1, (char*)a->data + offset,
                               (char*)b->data + offset))
      return 0;
  }
  return 1;
}

/* == set =================================================================== */

static const BucleArcTypeDesc kBucharSetDesc = {
  "set",
  sizeof(struct BucharSet),
  buchar_set_arc_destructor,
  0, 0, 0
};

static uint32_t kBucharSetTypeId = BUCLE_RT_ARC_UNREGISTERED;

void buchar_set_init(void) {
  if (kBucharSetTypeId != BUCLE_RT_ARC_UNREGISTERED) return;
  kBucharSetTypeId = bucle_arc_register_type((void*)&kBucharSetDesc);
}

/* Both witnesses are installed at construction by lowering (S-4): `elem_desc`
 * is null for a POD key, `key_witness` never is once the set is used. */
BucharSet* buchar_set_new(int64_t elem_size, void* elem_desc,
                          void* key_witness) {
  buchar_set_init();
  struct BucharSet* self = bucle_arc_alloc_checked(kBucharSetTypeId, "set");
  self->buckets    = 0;
  self->count      = 0;
  self->used       = 0;
  self->cap        = 0;
  self->elemSize   = elem_size;
  self->elemDesc   = elem_desc;
  self->keyWitness = key_witness;
  return (BucharSet*)self;
}

void buchar_set_arc_destructor(void* payload) {
  struct BucharSet* self = (struct BucharSet*)payload;
  const int64_t stride = set_stride(self->elemSize);
  for (int64_t i = 0; i < self->cap; ++i) {
    char* slot = set_slot(self, i, stride);
    if (set_slot_state_of(slot) == BUCHAR_SET_OCCUPIED)
      buchar_arc_elem_release(self->elemDesc, set_slot_key_of(slot));
  }
  bucle_rt_free(self->buckets);   /* free(NULL) is a no-op for an empty set */
}

int64_t buchar_set_len(BucharSet* self) { return self->count; }

/* The bucket capacity, which read-only iteration walks: `for k in s` visits
 * every slot and tests its state rather than compacting first. */
int64_t buchar_set_capacity(BucharSet* self) { return self->cap; }

/* Unsigned, so a negative index reads as far past the end and answers empty
 * rather than indexing backwards. */
int64_t buchar_set_slot_state(BucharSet* self, int64_t index) {
  if ((uint64_t)index >= (uint64_t)self->cap) return BUCHAR_SET_EMPTY;
  return (int64_t)(uint8_t)set_slot_state_of(
      set_slot(self, index, set_stride(self->elemSize)));
}

/* The inline key address of a slot. The caller has already checked its state. */
void* buchar_set_slot_key(BucharSet* self, int64_t index) {
  return set_slot_key_of(set_slot(self, index, set_stride(self->elemSize)));
}

/* Reallocate to `new_capacity` slots - a power of two - and reinsert every
 * occupied key by move, dropping tombstones. No duplicate check and no copy-in:
 * the keys are already the set's, and a rehash only relocates them. */
void buchar_set_rehash(BucharSet* self, int64_t new_capacity) {
  const int64_t stride = set_stride(self->elemSize);
  char* old_buckets = (char*)self->buckets;
  const int64_t old_capacity = self->cap;
  char* new_buckets = bucle_rt_alloc_zeroed_checked(new_capacity,
                                                    (size_t)stride, "set");
  const int64_t mask = new_capacity - 1;
  for (int64_t i = 0; i < old_capacity; ++i) {
    char* from = old_buckets + i * stride;
    if (set_slot_state_of(from) != BUCHAR_SET_OCCUPIED) continue;
    const int64_t hash = set_slot_hash_of(from);
    int64_t index = hash & mask;
    /* Zero-filled, so occupied is the only state a probe can collide with. */
    while (set_slot_state_of(new_buckets + index * stride) ==
           BUCHAR_SET_OCCUPIED)
      index = (index + 1) & mask;
    char* into = new_buckets + index * stride;
    *(int8_t*)into = BUCHAR_SET_OCCUPIED;
    *(int64_t*)(into + 8) = hash;
    bucle_rt_copy(into + 16, from + 16, (size_t)self->elemSize);
  }
  bucle_rt_free(old_buckets);
  self->buckets = new_buckets;
  self->used    = self->count;   /* the tombstones are gone */
  self->cap     = new_capacity;
}

/* 1 when the key was newly inserted, 0 when it was already present. The key is
 * copied in with value semantics, and the table grows before the probe when the
 * 0.75 load factor would be exceeded, so the probe always runs in the table the
 * insert will use. */
int64_t buchar_set_add(BucharSet* self, void* key) {
  if (self->cap == 0 || (self->used + 1) * 4 > self->cap * 3)
    buchar_set_rehash(self, self->cap == 0 ? 8 : self->cap * 2);

  const int64_t stride = set_stride(self->elemSize);
  const int64_t hash =
      set_call_key_witness(self, BUCHAR_SET_KEY_OP_HASH, key, 0);
  const int64_t mask = self->cap - 1;
  int64_t index = hash & mask;
  int64_t first_tombstone = -1;
  for (;;) {
    char* slot = set_slot(self, index, stride);
    const int8_t state = set_slot_state_of(slot);
    if (state == BUCHAR_SET_EMPTY) break;
    if (state == BUCHAR_SET_TOMBSTONE) {
      /* Remember the first, so reusing it does not lengthen the probe. */
      if (first_tombstone == -1) first_tombstone = index;
    } else if (set_slot_hash_of(slot) == hash &&
               set_call_key_witness(self, BUCHAR_SET_KEY_OP_EQ,
                                    set_slot_key_of(slot), key)) {
      return 0;
    }
    index = (index + 1) & mask;
  }

  const int reused = first_tombstone != -1;
  char* slot = set_slot(self, reused ? first_tombstone : index, stride);
  *(int8_t*)slot = BUCHAR_SET_OCCUPIED;
  *(int64_t*)(slot + 8) = hash;
  bucle_rt_copy(set_slot_key_of(slot), key, (size_t)self->elemSize);
  buchar_arc_elem_copyin(self->elemDesc, set_slot_key_of(slot));
  self->count += 1;
  if (!reused) self->used += 1;   /* a tombstone was already counted */
  return 1;
}

int64_t buchar_set_contains(BucharSet* self, void* key) {
  if (self->cap == 0) return 0;
  const int64_t stride = set_stride(self->elemSize);
  const int64_t hash =
      set_call_key_witness(self, BUCHAR_SET_KEY_OP_HASH, key, 0);
  const int64_t mask = self->cap - 1;
  int64_t index = hash & mask;
  for (;;) {
    char* slot = set_slot(self, index, stride);
    const int8_t state = set_slot_state_of(slot);
    if (state == BUCHAR_SET_EMPTY) return 0;
    if (state == BUCHAR_SET_OCCUPIED && set_slot_hash_of(slot) == hash &&
        set_call_key_witness(self, BUCHAR_SET_KEY_OP_EQ,
                             set_slot_key_of(slot), key))
      return 1;
    index = (index + 1) & mask;
  }
}

/* 1 when a live key was tombstoned, else 0. `used` is unchanged on purpose: a
 * tombstone still lengthens a probe, so it still counts against the load
 * factor. Shrink-on-remove is deferred. */
int64_t buchar_set_remove(BucharSet* self, void* key) {
  if (self->cap == 0) return 0;
  const int64_t stride = set_stride(self->elemSize);
  const int64_t hash =
      set_call_key_witness(self, BUCHAR_SET_KEY_OP_HASH, key, 0);
  const int64_t mask = self->cap - 1;
  int64_t index = hash & mask;
  for (;;) {
    char* slot = set_slot(self, index, stride);
    const int8_t state = set_slot_state_of(slot);
    if (state == BUCHAR_SET_EMPTY) return 0;
    if (state == BUCHAR_SET_OCCUPIED && set_slot_hash_of(slot) == hash &&
        set_call_key_witness(self, BUCHAR_SET_KEY_OP_EQ,
                             set_slot_key_of(slot), key)) {
      buchar_arc_elem_release(self->elemDesc, set_slot_key_of(slot));
      *(int8_t*)slot = BUCHAR_SET_TOMBSTONE;
      self->count -= 1;
      return 1;
    }
    index = (index + 1) & mask;
  }
}

/* Releases every live key and resets every slot, keeping the buffer and the
 * capacity - so the tombstones go too, and `used` returns to zero with
 * `count`. */
void buchar_set_clear(BucharSet* self) {
  const int64_t stride = set_stride(self->elemSize);
  for (int64_t i = 0; i < self->cap; ++i) {
    char* slot = set_slot(self, i, stride);
    if (set_slot_state_of(slot) == BUCHAR_SET_OCCUPIED)
      buchar_arc_elem_release(self->elemDesc, set_slot_key_of(slot));
  }
  if (self->cap > 0)
    bucle_rt_zero(self->buckets, (size_t)(self->cap * stride));
  self->count = 0;
  self->used  = 0;
}

/* S-5. Built by re-adding every live key rather than by copying the table,
 * because `buchar_set_add` is where the per-key copy-in lives: the clone then
 * shares no ARC storage with its source, and its table is sized for what it
 * actually holds rather than inheriting the source's tombstones. The signature
 * matches the pointer-element copy-in op, so buchar_elem_witness_set can name
 * it directly. */
BucharSet* buchar_set_clone(BucharSet* source) {
  struct BucharSet* src = (struct BucharSet*)source;
  const int64_t stride = set_stride(src->elemSize);
  BucharSet* clone = buchar_set_new(src->elemSize, src->elemDesc,
                                    src->keyWitness);
  for (int64_t i = 0; i < src->cap; ++i) {
    char* slot = set_slot(src, i, stride);
    if (set_slot_state_of(slot) == BUCHAR_SET_OCCUPIED)
      buchar_set_add(clone, set_slot_key_of(slot));
  }
  return clone;
}

/* BUCHAR/6-12 (DG-6-12-A): `target = source` from a borrowed set, under
 * buchar_dynarray_assign's contract. A target nothing else holds, with the
 * source's capacity and witnesses, takes a copy of the source's table - its
 * tombstones too, so `used` stays true - and copies each live key in; any other
 * target is replaced by a clone. */
BucharSet* buchar_set_assign(BucharSet* target, BucharSet* source) {
  struct BucharSet* dst = (struct BucharSet*)target;
  struct BucharSet* src = (struct BucharSet*)source;
  if (dst == src) return target;
  if (!dst || bucle_arc_refcount(dst) != 1 || dst->cap != src->cap
      || dst->elemSize != src->elemSize || dst->elemDesc != src->elemDesc
      || dst->keyWitness != src->keyWitness) {
    BucharSet* copy = buchar_set_clone(source);
    if (dst) bucle_arc_release(dst);
    return copy;
  }
  const int64_t stride = set_stride(dst->elemSize);
  for (int64_t i = 0; i < dst->cap; ++i) {
    char* slot = set_slot(dst, i, stride);
    if (set_slot_state_of(slot) == BUCHAR_SET_OCCUPIED)
      buchar_arc_elem_release(dst->elemDesc, set_slot_key_of(slot));
  }
  if (dst->cap > 0)
    bucle_rt_copy(dst->buckets, src->buckets, (size_t)(dst->cap * stride));
  for (int64_t i = 0; i < dst->cap; ++i) {
    char* slot = set_slot(dst, i, stride);
    if (set_slot_state_of(slot) == BUCHAR_SET_OCCUPIED)
      buchar_arc_elem_copyin(dst->elemDesc, set_slot_key_of(slot));
  }
  dst->count = src->count;
  dst->used  = src->used;
  return target;
}

/* == assoc ================================================================= */

#define BUCHAR_ASSOC_EMPTY      0
#define BUCHAR_ASSOC_OCCUPIED   1
#define BUCHAR_ASSOC_TOMBSTONE  2

typedef int64_t (*BucharAssocKeyWitness)(int64_t op, void* a, void* b);

static const BucleArcTypeDesc kBucharAssocDesc = {
  "assoc",
  sizeof(struct BucharAssoc),
  buchar_assoc_arc_destructor,
  0, 0, 0
};

static uint32_t kBucharAssocTypeId = BUCLE_RT_ARC_UNREGISTERED;

static void* assoc_key(struct BucharAssoc* self, int64_t index) {
  return (char*)self->keys + index * self->keySize;
}

static void* assoc_value(struct BucharAssoc* self, int64_t index) {
  return (char*)self->values + index * self->valueSize;
}

static int64_t assoc_call_key_witness(const struct BucharAssoc* self,
                                      int64_t op, void* a, void* b) {
  return ((BucharAssocKeyWitness)self->keyWitness)(op, a, b);
}

static void assoc_duplicate_error(void) {
  bucle_rt_print_cstr("runtime error: assoc.insert key is already present\n");
  bucle_rt_exit(1);
}

static void assoc_missing_error(void) {
  bucle_rt_print_cstr("runtime error: assoc key is not present\n");
  bucle_rt_exit(1);
}

void buchar_assoc_init(void) {
  if (kBucharAssocTypeId != BUCLE_RT_ARC_UNREGISTERED) return;
  kBucharAssocTypeId = bucle_arc_register_type((void*)&kBucharAssocDesc);
}

/* BUCHAR/1-36 (DG-1-36-D): the two element descriptors arrive as ADDRESSES,
 * the way `buchar_set_new` has always taken its `elem_desc`.
 *
 * They used to arrive as kind codes 0..5 that this file translated back into
 * witness addresses, which made a numbering both this file and
 * `elem_arc_kind` in lowering had to state and nothing checked - the only one
 * of the four collections to send a number across the ABI, where `dynarray`,
 * `list` and `set` name their marker and let the linker agree for them. The
 * emitter already computes the witness address for an aggregate element, so it
 * had the answer the number was standing in for. */
BucharAssoc* buchar_assoc_new(int64_t key_size, int64_t value_size,
                              void* key_desc, void* value_desc,
                              void* key_witness) {
  buchar_assoc_init();
  struct BucharAssoc* self =
      bucle_arc_alloc_checked(kBucharAssocTypeId, "assoc");
  self->states = 0;
  self->hashes = 0;
  self->keys = 0;
  self->values = 0;
  self->count = 0;
  self->used = 0;
  self->cap = 0;
  self->keySize = key_size;
  self->valueSize = value_size;
  self->keyDesc = key_desc;
  self->valueDesc = value_desc;
  self->keyWitness = key_witness;
  self->memo = -1;
  return (BucharAssoc*)self;
}

void buchar_assoc_arc_destructor(void* payload) {
  struct BucharAssoc* self = (struct BucharAssoc*)payload;
  for (int64_t i = 0; i < self->cap; ++i) {
    if (self->states[i] != BUCHAR_ASSOC_OCCUPIED) continue;
    buchar_arc_elem_release(self->keyDesc, assoc_key(self, i));
    buchar_arc_elem_release(self->valueDesc, assoc_value(self, i));
  }
  bucle_rt_free(self->states);
  bucle_rt_free(self->hashes);
  bucle_rt_free(self->keys);
  bucle_rt_free(self->values);
}

int64_t buchar_assoc_len(BucharAssoc* self) { return self->count; }
int64_t buchar_assoc_capacity(BucharAssoc* self) { return self->cap; }

int64_t buchar_assoc_slot_state(BucharAssoc* self, int64_t index) {
  if ((uint64_t)index >= (uint64_t)self->cap) return BUCHAR_ASSOC_EMPTY;
  return self->states[index];
}

void* buchar_assoc_slot_key(BucharAssoc* self, int64_t index) {
  return assoc_key(self, index);
}

void* buchar_assoc_slot_value(BucharAssoc* self, int64_t index) {
  return assoc_value(self, index);
}

void buchar_assoc_rehash(BucharAssoc* self, int64_t new_capacity) {
  int8_t* new_states = bucle_rt_alloc_zeroed_checked(
      new_capacity, sizeof(int8_t), "assoc.states");
  int64_t* new_hashes = bucle_rt_alloc_zeroed_checked(
      new_capacity, sizeof(int64_t), "assoc.hashes");
  void* new_keys = bucle_rt_alloc_zeroed_checked(
      new_capacity, (size_t)self->keySize, "assoc.keys");
  void* new_values = bucle_rt_alloc_zeroed_checked(
      new_capacity, (size_t)self->valueSize, "assoc.values");
  const int64_t mask = new_capacity - 1;
  for (int64_t i = 0; i < self->cap; ++i) {
    if (self->states[i] != BUCHAR_ASSOC_OCCUPIED) continue;
    const int64_t hash = self->hashes[i];
    int64_t index = hash & mask;
    while (new_states[index] == BUCHAR_ASSOC_OCCUPIED)
      index = (index + 1) & mask;
    new_states[index] = BUCHAR_ASSOC_OCCUPIED;
    new_hashes[index] = hash;
    bucle_rt_copy((char*)new_keys + index * self->keySize,
                  assoc_key(self, i), (size_t)self->keySize);
    bucle_rt_copy((char*)new_values + index * self->valueSize,
                  assoc_value(self, i), (size_t)self->valueSize);
  }
  bucle_rt_free(self->states);
  bucle_rt_free(self->hashes);
  bucle_rt_free(self->keys);
  bucle_rt_free(self->values);
  self->states = new_states;
  self->hashes = new_hashes;
  self->keys = new_keys;
  self->values = new_values;
  self->used = self->count;
  self->cap = new_capacity;
  self->memo = -1;
}

/* BUCHAR/5-41: the probe takes its witness as an argument. The ABI entries a
 * loop inlines (`contains`, `value_addr`) receive it from lowering, which names
 * it statically, so once inlined the call is direct and the hash inlines with
 * it; read from `self->keyWitness` it stays an indirect call the optimizer
 * cannot see through, because the table escapes to the out-of-line insert. */
static int64_t assoc_find_with(const struct BucharAssoc* self, void* key,
                               int64_t hash, BucharAssocKeyWitness witness) {
  if (self->cap == 0) return -1;
  const int64_t mask = self->cap - 1;
  int64_t index = hash & mask;
  for (;;) {
    const int8_t state = self->states[index];
    if (state == BUCHAR_ASSOC_EMPTY) return -1;
    if (state == BUCHAR_ASSOC_OCCUPIED && self->hashes[index] == hash
        && witness(BUCHAR_SET_KEY_OP_EQ,
                   assoc_key((struct BucharAssoc*)self, index), key))
      return index;
    index = (index + 1) & mask;
  }
}

static int64_t assoc_find(const struct BucharAssoc* self, void* key,
                          int64_t hash) {
  return assoc_find_with(self, key, hash,
                         (BucharAssocKeyWitness)self->keyWitness);
}

static int64_t assoc_insert_absent(struct BucharAssoc* self, void* key,
                                   void* value, int64_t hash) {
  const int64_t mask = self->cap - 1;
  int64_t index = hash & mask;
  int64_t first_tombstone = -1;
  while (self->states[index] != BUCHAR_ASSOC_EMPTY) {
    if (self->states[index] == BUCHAR_ASSOC_TOMBSTONE
        && first_tombstone == -1)
      first_tombstone = index;
    index = (index + 1) & mask;
  }
  const int reused = first_tombstone != -1;
  index = reused ? first_tombstone : index;
  self->states[index] = BUCHAR_ASSOC_OCCUPIED;
  self->hashes[index] = hash;
  bucle_rt_copy(assoc_key(self, index), key, (size_t)self->keySize);
  buchar_arc_elem_copyin(self->keyDesc, assoc_key(self, index));
  bucle_rt_copy(assoc_value(self, index), value, (size_t)self->valueSize);
  buchar_arc_elem_copyin(self->valueDesc, assoc_value(self, index));
  self->count += 1;
  if (!reused) self->used += 1;
  return index;
}

/* Whether `p` lies inside the table's own key or value storage. Only such an
 * argument needs staging before an insertion: a rehash frees those arrays, and
 * an argument read from them would be read after the free. Every argument the
 * lowering passes is already a stack slot of its own (emit_set_elem_to_ptr), so
 * staging is the exception it was always meant to cover rather than a toll of
 * two allocations and two frees on every insertion (BUCHAR/5-41). Compared as
 * integers, because the two may be unrelated objects. */
static int assoc_aliases_storage(const struct BucharAssoc* self, const void* p) {
  const uintptr_t at = (uintptr_t)p;
  const uintptr_t keys = (uintptr_t)self->keys;
  const uintptr_t values = (uintptr_t)self->values;
  return (self->keys && at >= keys
          && at < keys + (uintptr_t)(self->cap * self->keySize))
      || (self->values && at >= values
          && at < values + (uintptr_t)(self->cap * self->valueSize));
}

/* Insert a key known to be absent: grow if needed, then place it, staging the
 * arguments first only when they alias the table's storage. */
static void assoc_insert_new(struct BucharAssoc* self, void* key, void* value,
                             int64_t hash, const char* key_site,
                             const char* value_site) {
  const int staged = assoc_aliases_storage(self, key)
                     || assoc_aliases_storage(self, value);
  void* from_key = key;
  void* from_value = value;
  if (staged) {
    from_key = bucle_rt_alloc_zeroed_checked(1, (size_t)self->keySize, key_site);
    from_value = bucle_rt_alloc_zeroed_checked(
        1, (size_t)self->valueSize, value_site);
    bucle_rt_copy(from_key, key, (size_t)self->keySize);
    bucle_rt_copy(from_value, value, (size_t)self->valueSize);
  }
  if (self->cap == 0 || (self->used + 1) * 4 > self->cap * 3)
    buchar_assoc_rehash(self, self->cap == 0 ? 8 : self->cap * 2);
  (void)assoc_insert_absent(self, from_key, from_value, hash);
  if (staged) {
    bucle_rt_free(from_key);
    bucle_rt_free(from_value);
  }
}

/* Size the table once for `pair_count` associations, so a bulk rebuild pays one
 * growth instead of log2(n) (BUCHAR/1-36). `buchar_list_reserve` is the model,
 * and the difference is the load factor: a list reserves exactly what it is
 * asked for, while an open-addressing table must stay under the 0.75 trigger
 * that `insert` and `put` test, or the very next insertion rehashes what this
 * just built.
 *
 * Capacity stays a power of two - the probe index is `hash & (cap - 1)` - and a
 * request no larger than the current capacity is a no-op, so this never shrinks
 * a table or discards a tombstone the probe sequence still needs. */
void buchar_assoc_reserve(BucharAssoc* self, int64_t pair_count) {
  if (pair_count <= 0) return;
  int64_t needed = 8;
  while (needed * 3 < (pair_count + 1) * 4) {
    if (needed > (int64_t)1 << 60) return;   /* refuse to overflow the shift */
    needed *= 2;
  }
  if (needed <= self->cap) return;
  buchar_assoc_rehash(self, needed);
}

void buchar_assoc_insert(BucharAssoc* self, void* key, void* value) {
  const int64_t hash = assoc_call_key_witness(
      self, BUCHAR_SET_KEY_OP_HASH, key, 0);
  if (assoc_find(self, key, hash) >= 0) assoc_duplicate_error();
  assoc_insert_new(self, key, value, hash, "assoc.insert.key",
                   "assoc.insert.value");
}

int64_t buchar_assoc_put(BucharAssoc* self, void* key, void* value) {
  const int64_t hash = assoc_call_key_witness(
      self, BUCHAR_SET_KEY_OP_HASH, key, 0);
  const int64_t found = assoc_find(self, key, hash);
  if (found >= 0) {
    void* slot = assoc_value(self, found);
    void* staged_value = bucle_rt_alloc_zeroed_checked(
        1, (size_t)self->valueSize, "assoc.put.value");
    bucle_rt_copy(staged_value, value, (size_t)self->valueSize);
    buchar_arc_elem_copyin(self->valueDesc, staged_value);
    buchar_arc_elem_release(self->valueDesc, slot);
    bucle_rt_copy(slot, staged_value, (size_t)self->valueSize);
    bucle_rt_free(staged_value);
    return 0;
  }
  assoc_insert_new(self, key, value, hash, "assoc.put.key", "assoc.put.value");
  return 1;
}

int64_t buchar_assoc_contains(BucharAssoc* self, void* key,
                              void* key_witness) {
  const BucharAssocKeyWitness witness = (BucharAssocKeyWitness)(
      key_witness ? key_witness : self->keyWitness);
  const int64_t hash = witness(BUCHAR_SET_KEY_OP_HASH, key, 0);
  const int64_t found = assoc_find_with(self, key, hash, witness);
  self->memo = found;
  if (self->keySize == 8) bucle_rt_copy(&self->memoKey, key, 8);
  return found >= 0;
}

void buchar_assoc_remove(BucharAssoc* self, void* key) {
  const int64_t hash = assoc_call_key_witness(
      self, BUCHAR_SET_KEY_OP_HASH, key, 0);
  const int64_t found = assoc_find(self, key, hash);
  if (found < 0) return;
  buchar_arc_elem_release(self->keyDesc, assoc_key(self, found));
  buchar_arc_elem_release(self->valueDesc, assoc_value(self, found));
  self->states[found] = BUCHAR_ASSOC_TOMBSTONE;
  self->count -= 1;
  self->memo = -1;
}

/* `m[k]` after `m.contains(k)` names the slot `contains` just found: try it
 * with one key comparison before hashing and probing again. The memo is
 * consumed whether it matches or not, so a lookup that did not follow a
 * `contains` pays at most one comparison, once. */
void* buchar_assoc_value_addr(BucharAssoc* self, void* key,
                              void* key_witness) {
  const BucharAssocKeyWitness witness = (BucharAssocKeyWitness)(
      key_witness ? key_witness : self->keyWitness);
  const int64_t memo = self->memo;
  self->memo = -1;
  if (memo >= 0 && memo < self->cap
      && self->states[memo] == BUCHAR_ASSOC_OCCUPIED
      && witness(BUCHAR_SET_KEY_OP_EQ, assoc_key(self, memo), key))
    return assoc_value(self, memo);
  const int64_t hash = witness(BUCHAR_SET_KEY_OP_HASH, key, 0);
  const int64_t found = assoc_find_with(self, key, hash, witness);
  if (found < 0) assoc_missing_error();
  return assoc_value(self, found);
}

/* BUCHAR/5-42 (DG-5-42-A): `m[k]` inside `if m.contains(k):`, where lowering
 * has proved `k` one immutable binding, alive and unchanged since that
 * `contains`, and `m` not rebound in between. Any key word equal to `k`'s in
 * that interval is then `k` itself - a payload no other string can occupy
 * while `k` holds it, or the same integer - so the memo's slot is taken on
 * the word alone, without comparing the key's bytes. A `contains` on another
 * key in between leaves another word, and a rehash, `remove` or `clear` leaves
 * no memo; either way this is the ordinary lookup, comparison and all.
 *
 * That lookup is out of line and cold, as `list_grow` is (DG-6-13-A): inlined
 * here, it made the word test too large to inline into the loop that pairs. */
static void* value_addr_unpaired(BucharAssoc* self, void* key,
                                 void* key_witness)
    __attribute__((noinline, cold));

static void* value_addr_unpaired(BucharAssoc* self, void* key,
                                 void* key_witness) {
  return buchar_assoc_value_addr(self, key, key_witness);
}

void* buchar_assoc_value_addr_paired(BucharAssoc* self, void* key,
                                     void* key_witness) {
  const int64_t memo = self->memo;
  if (memo >= 0 && memo < self->cap && self->keySize == 8
      && self->states[memo] == BUCHAR_ASSOC_OCCUPIED) {
    uint64_t word;
    bucle_rt_copy(&word, key, 8);
    if (word == self->memoKey) {
      self->memo = -1;
      return assoc_value(self, memo);
    }
  }
  return value_addr_unpaired(self, key, key_witness);
}

void buchar_assoc_clear(BucharAssoc* self) {
  for (int64_t i = 0; i < self->cap; ++i) {
    if (self->states[i] != BUCHAR_ASSOC_OCCUPIED) continue;
    buchar_arc_elem_release(self->keyDesc, assoc_key(self, i));
    buchar_arc_elem_release(self->valueDesc, assoc_value(self, i));
  }
  if (self->cap > 0) {
    bucle_rt_zero(self->states, (size_t)self->cap);
    bucle_rt_zero(self->hashes, (size_t)(self->cap * (int64_t)sizeof(int64_t)));
  }
  self->count = 0;
  self->used = 0;
  self->memo = -1;
}

BucharAssoc* buchar_assoc_clone(BucharAssoc* source) {
  struct BucharAssoc* src = (struct BucharAssoc*)source;
  BucharAssoc* clone = buchar_assoc_new(
      src->keySize, src->valueSize, src->keyDesc, src->valueDesc,
      src->keyWitness);
  for (int64_t i = 0; i < src->cap; ++i) {
    if (src->states[i] != BUCHAR_ASSOC_OCCUPIED) continue;
    buchar_assoc_insert(clone, assoc_key(src, i), assoc_value(src, i));
  }
  return clone;
}

/* BUCHAR/6-12 (DG-6-12-A): `target = source` from a borrowed assoc, under
 * buchar_dynarray_assign's contract and on buchar_set_assign's terms: a target
 * nothing else holds, with the source's capacity, sizes and witnesses, takes a
 * copy of the source's four arrays and copies each live key and value in; any
 * other target is replaced by a clone. */
BucharAssoc* buchar_assoc_assign(BucharAssoc* target, BucharAssoc* source) {
  struct BucharAssoc* dst = (struct BucharAssoc*)target;
  struct BucharAssoc* src = (struct BucharAssoc*)source;
  if (dst == src) return target;
  if (!dst || bucle_arc_refcount(dst) != 1 || dst->cap != src->cap
      || dst->keySize != src->keySize || dst->valueSize != src->valueSize
      || dst->keyDesc != src->keyDesc || dst->valueDesc != src->valueDesc
      || dst->keyWitness != src->keyWitness) {
    BucharAssoc* copy = buchar_assoc_clone(source);
    if (dst) bucle_arc_release(dst);
    return copy;
  }
  const int64_t cap = dst->cap;
  for (int64_t i = 0; i < cap; ++i) {
    if (dst->states[i] != BUCHAR_ASSOC_OCCUPIED) continue;
    buchar_arc_elem_release(dst->keyDesc, assoc_key(dst, i));
    buchar_arc_elem_release(dst->valueDesc, assoc_value(dst, i));
  }
  if (cap > 0) {
    bucle_rt_copy(dst->states, src->states, (size_t)cap);
    bucle_rt_copy(dst->hashes, src->hashes,
                  (size_t)(cap * (int64_t)sizeof(int64_t)));
    bucle_rt_copy(dst->keys, src->keys, (size_t)(cap * dst->keySize));
    bucle_rt_copy(dst->values, src->values, (size_t)(cap * dst->valueSize));
  }
  for (int64_t i = 0; i < cap; ++i) {
    if (dst->states[i] != BUCHAR_ASSOC_OCCUPIED) continue;
    buchar_arc_elem_copyin(dst->keyDesc, assoc_key(dst, i));
    buchar_arc_elem_copyin(dst->valueDesc, assoc_value(dst, i));
  }
  dst->count = src->count;
  dst->used  = src->used;
  dst->memo  = -1;
  return target;
}

/* == element-witness markers ===============================================
 *
 * Each writes one witness function's address into a container's elemDesc slot,
 * which is why they are here with the layouts rather than with the witnesses.
 * One marker per (container, element kind), so which witness bodies the
 * IRBuilder side is asked to fill still follows from what a program marks -
 * a fragment is linked whole, so the granularity no longer decides which
 * *markers* arrive, only which witnesses they name.
 *
 * `_mark_witness` is the aggregate case (B3b Stage A): a record, tuple or
 * static-array element has a witness emitted per type at lowering, so its
 * address is passed in rather than named here. */

void buchar_dynarray_mark_string(BucharDynArray* self) {
  self->elemDesc = (void*)buchar_elem_witness_string;
}
void buchar_dynarray_mark_dynarray(BucharDynArray* self) {
  self->elemDesc = (void*)buchar_elem_witness_dynarray;
}
void buchar_dynarray_mark_list(BucharDynArray* self) {
  self->elemDesc = (void*)buchar_elem_witness_list;
}
void buchar_dynarray_mark_set(BucharDynArray* self) {
  self->elemDesc = (void*)buchar_elem_witness_set;
}
void buchar_dynarray_mark_assoc(BucharDynArray* self) {
  self->elemDesc = (void*)buchar_elem_witness_assoc;
}
void buchar_dynarray_mark_witness(BucharDynArray* self, void* witness) {
  self->elemDesc = witness;
}

void buchar_list_mark_string(BucharList* self) {
  self->elemDesc = (void*)buchar_elem_witness_string;
}
void buchar_list_mark_dynarray(BucharList* self) {
  self->elemDesc = (void*)buchar_elem_witness_dynarray;
}
void buchar_list_mark_list(BucharList* self) {
  self->elemDesc = (void*)buchar_elem_witness_list;
}
void buchar_list_mark_set(BucharList* self) {
  self->elemDesc = (void*)buchar_elem_witness_set;
}
void buchar_list_mark_assoc(BucharList* self) {
  self->elemDesc = (void*)buchar_elem_witness_assoc;
}
void buchar_list_mark_witness(BucharList* self, void* witness) {
  self->elemDesc = witness;
}

void buchar_set_mark_string(BucharSet* self) {
  self->elemDesc = (void*)buchar_elem_witness_string;
}
void buchar_set_mark_dynarray(BucharSet* self) {
  self->elemDesc = (void*)buchar_elem_witness_dynarray;
}
void buchar_set_mark_list(BucharSet* self) {
  self->elemDesc = (void*)buchar_elem_witness_list;
}
void buchar_set_mark_witness(BucharSet* self, void* witness) {
  self->elemDesc = witness;
}
