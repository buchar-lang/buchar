/* =============================================
 * File: src\compiler\backend\runtime\fragments\bucle_rt_string.h
 * =============================================
 * This file is part of the Buchar and Bucle Project.
 * SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
 * SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
 * BUCLE's Unified Chassis for Language Engineering
 *
 * Derivation: original. Written for this runtime; no other implementation was
 * a source.
 *
 * BUCLE/RUNTIME-4 - the shared heap-string payload, as a runtime fragment sees
 * it.
 *
 * bucle_rt_platform.h is the door to the C runtime and bucle_rt_arc.h is the
 * door to the ARC object model. This is neither a door nor a runtime: it is one
 * layout, stated once, so that two languages holding the same three fields
 * cannot drift apart by accident and a third cannot invent a fourth spelling.
 * Since BUCLE/ARC-UPGRADE-1 it also carries the three always_inline writers of
 * that layout, because where the bytes live became part of it.
 *
 * PASCALLI wrote `struct PascalString` and BUCHAR emitted `BucharString`, both
 * `{ i64 len, i64 cap, i8* data }`, defined independently as an interim measure
 * that LA1 and LA4 permitted because neither tree could see the other. That is
 * what ends here. The motivation is documentation rather than performance - the
 * duplication cost nothing to execute and everything to keep true.
 *
 * WHAT THIS HEADER DOES NOT SHARE, and the distinction matters more than the
 * layout does. A payload layout is not a type. Each language keeps its own ARC
 * type descriptor, its own destructor, and its own public runtime symbol names,
 * so a PASCALLI string and a BUCHAR string remain distinct ARC types even
 * though their payloads are identical. The reason is not ceremony: the
 * descriptor's `copy`, `trace` and `repr` slots are language policy and are all
 * null today, and the first language to fill one - BUCHAR's symbolic heap
 * walker is the near case bucle_rt_arc.h already anticipates for `trace` - would
 * find a single shared descriptor unable to serve both. Sharing an
 * implementation never transfers semantic ownership.
 *
 * Like the ARC layouts beside it, this is a part of the runtime ABI the
 * description cannot yet generate: runtime_abi.schema.json describes functions
 * and globals, not aggregate layouts. Until RUNTIME-7 extends it, the layout is
 * stated here once and must track its one other authority:
 *
 *   getBucleStringStructTy
 *     in include/bucle/compiler/backend/runtime/llvm_runtime_helpers.hpp
 *                                                    - what the IRBuilder
 *                                                      definers emit for a
 *                                                      language whose string
 *                                                      runtime is not yet C
 */

#ifndef BUCLE_RT_STRING_H
#define BUCLE_RT_STRING_H

#include <stdint.h>

#include "bucle_rt_arc.h"
#include "bucle_rt_alloc.h"

/* ── payload layout ─────────────────────────────────────────────────────────
 *
 * The payload of an ARC-managed heap string: a language runtime holds a pointer
 * to this, and bucle_arc_alloc placed a BucleArcHeader immediately before it.
 *
 * Two invariants every producer maintains and every consumer may rely on:
 *
 *   - `data` holds `len` bytes followed by a NUL, so a payload can be handed
 *     to a CRT string function without copying.
 *   - `cap` counts usable bytes excluding that NUL, so a buffer for `cap`
 *     bytes of content is allocated as `cap + 1`.
 *   - `data` points either into the payload's own ARC block, immediately
 *     after these three fields, or at a buffer of its own that the payload
 *     owns (BUCLE/ARC-UPGRADE-1). Only the one-block helpers below tell the two
 *     apart; a reader of `data` never needs to.
 *
 * The fields are bytes, not characters. Nothing here assigns an encoding; a
 * language that wants one owns that decision along with its own type.
 */
typedef struct BucleString {
  int64_t len;
  int64_t cap;
  char*   data;
} BucleString;

/* ── one block (BUCLE/ARC-UPGRADE-1, DG-ARC-UPGRADE-1-A, option A) ──────────
 *
 * A heap string used to be two allocations - the ARC object, then a separate
 * buffer for its bytes - and two frees when it died. It is now one: the bytes
 * follow the payload inside the ARC block, and `data` points at them, so every
 * reader of `data` and the struct type the backend emits are unchanged. Taking
 * it measured knucleotide's per-k sums from 629 to 448 ms on its own.
 *
 * What changed is every WRITER of `data`, and these helpers are all of them, so
 * that three runtimes building the same layout cannot disagree about it:
 *
 *   bucle_rt_string_new         construct, with the bytes in the block
 *   bucle_rt_string_grow        make room, moving the bytes OUT of the block
 *                               the first time - the inline bytes are part of
 *                               the ARC object and can never be realloc'd
 *   bucle_rt_string_free_bytes  the destructor's half: free `data` only when
 *                               it is a buffer of its own
 *
 * The slack policy (DG-ARC-UPGRADE-1-A part C) is the allocator's rounding,
 * taken as capacity: a block is served whole to the next grain, so a short
 * append into those bytes grows in place. No language exposes a string's
 * capacity, so the rounding is invisible to every program. */

BUCLE_RT_INLINE char* bucle_rt_string_inline_bytes(BucleString* s) {
  return (char*)(s + 1);
}

/* An empty string of at least `capacity` content bytes, as one ARC object of
 * the language's own string type. A negative or unrepresentable capacity is
 * reported as the extent it is. */
BUCLE_RT_INLINE BucleString* bucle_rt_string_new(uint32_t type_id,
                                                 int64_t capacity,
                                                 const char* site) {
  const uint64_t fixed = sizeof(BucleArcHeader) + sizeof(BucleString) + 1;
  if (capacity < 0 || (uint64_t)capacity > (uint64_t)INT64_MAX - fixed -
                                               BUCLE_RT_ALLOC_GRAIN)
    bucle_rt_extent_error(site, capacity);
  const uint64_t block = bucle_rt_alloc_usable(fixed + (uint64_t)capacity);
  const int64_t payload = (int64_t)(block - sizeof(BucleArcHeader));
  BucleString* s = bucle_arc_alloc_sized_checked(type_id, payload, site);
  s->len  = 0;
  s->cap  = payload - (int64_t)sizeof(BucleString) - 1;
  s->data = bucle_rt_string_inline_bytes(s);
  s->data[0] = 0;
  return s;
}

/* Make room for `capacity` content bytes, keeping the first `len` and the NUL,
 * and return the (possibly new) bytes. The caller has already decided growth is
 * needed and how much; the allocator's rounding is still taken as slack. */
BUCLE_RT_INLINE char* bucle_rt_string_grow(BucleString* s, int64_t capacity,
                                           const char* site) {
  if (capacity < 0 || capacity > INT64_MAX - (int64_t)BUCLE_RT_ALLOC_GRAIN)
    bucle_rt_extent_error(site, capacity);
  const uint64_t bytes = bucle_rt_alloc_usable((uint64_t)capacity + 1);
  char* data;
  if (s->data == bucle_rt_string_inline_bytes(s)) {
    data = (char*)bucle_rt_alloc_checked((int64_t)bytes, site);
    bucle_rt_copy(data, s->data, (size_t)s->len + 1);
  } else {
    data = (char*)bucle_rt_realloc_checked(s->data, (int64_t)bytes, 1, site);
  }
  s->data = data;
  s->cap  = (int64_t)bytes - 1;
  return data;
}

BUCLE_RT_INLINE void bucle_rt_string_free_bytes(BucleString* s) {
  if (s->data != bucle_rt_string_inline_bytes(s)) bucle_rt_free(s->data);
}

/* ── fixed-string storage ───────────────────────────────────────────────────
 *
 * A `string[N]` is an inline, capacity-bounded value rather than a heap object:
 * no ARC header, no refcount, no allocation. The length is 32-bit because the
 * capacity is a compile-time bound, and the bytes follow it directly, so
 * `data` sits at offset 4 and a fixed string of capacity N occupies 4 + N + 1
 * bytes - the trailing NUL is the same guarantee BucleString makes.
 *
 * Capacity is *not* stored. It is a property of the declared type, known to the
 * compiler, and passed to every algorithm that needs to check it. That is why
 * the signatures below take it as a parameter instead of reading it back.
 *
 * The flexible array member is what makes `sizeof` unavailable here on purpose:
 * a caller allocates the storage from the declared type, never from this
 * struct. The core lowering emits the identical layout through bir_type; this
 * header is the statement the C side reads, and the two are the same two
 * authorities BucleString names above.
 */
typedef struct BucleFixedString {
  int32_t len;
  char    data[];
} BucleFixedString;

/* ── the ARC-string adapter protocol ────────────────────────────────────────
 *
 * BUCLE's string algorithms produce and consume a language's ARC string through
 * exactly six functions. BUCLE declares them - in the *generated*
 * `bucle_rt_abi.h`, from `bucle_abi.json`, so no hand-written second authority
 * exists - and the owning language defines them, into the same program runtime
 * module, exactly as `bucle_arc_alloc` is filled for the fragment that calls it.
 *
 *   bucle_string_arc_data            bytes of the payload
 *   bucle_string_arc_length          content length
 *   bucle_string_arc_length_address  address of the length field, for mutation
 *   bucle_string_arc_capacity        usable bytes, excluding the NUL
 *   bucle_string_arc_from_bytes      construct a payload from a byte run
 *   bucle_string_arc_reserve         grow the buffer to at least a capacity,
 *                                    keeping its bytes; called only on a
 *                                    payload nothing else holds
 *
 * This is the whole cost of adopting the shared string runtime: a language
 * implements these six and inherits sixteen algorithms, rather than supplying
 * a name for each one through its lowering JSON. The handle is `void*` because
 * its layout is the language's business - PASCALLI and BUCHAR both use
 * BucleString above, and nothing here requires it.
 *
 * A program is single-language, so exactly one definition of each exists per
 * program and the linker has no choice to make.
 */

#endif /* BUCLE_RT_STRING_H */
