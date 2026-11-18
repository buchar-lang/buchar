/* =============================================
 * File: src\compiler\backend\runtime\fragments\bucle_rt_alloc.h
 * =============================================
 * This file is part of the Buchar and Bucle Project.
 * SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
 * SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
 * BUCLE's Unified Chassis for Language Engineering
 *
 * Derivation: original. Written for this runtime; no other implementation was
 * a source.
 *
 * BUCLE/RUNTIME-8 - the checked allocation doors, for the caller that has
 * nowhere to put a failure.
 *
 * bucle_rt_platform.h is the door to the C runtime and returns what the CRT
 * returns, null included. bucle_rt_workspace.h is the recoverable door: a
 * request that cannot be served sets a sticky flag, the kernel tests once,
 * bucle_rt_ws_abort gives every block back, and the caller receives
 * ALLOCATION_FAILED as a value. This is the third door, for every allocation in
 * between - a string being concatenated, a dynarray growing, an ARC object
 * being constructed - where there is no status channel to fail into and the
 * only honest answers are a diagnostic or an access violation.
 *
 * DG-RT-L chose the diagnostic. Every function here either returns memory or
 * does not return.
 *
 * -- why these are not more lines in bucle_rt_platform.h ---------------------
 *
 * They call the two reports in bucle_oom_rt.c, and those are declared in the
 * GENERATED bucle_rt_abi.h. The platform header is the CRT door and the one
 * file BUCLE/TOOLCHAIN rewrites to swap a C runtime; giving it a dependency on
 * generated output would invert that. bucle_rt_workspace.h is the precedent for
 * the shape - a BUCLE-owned header of always_inline doors layered over the
 * platform ones, stating a convention rather than adding a symbol.
 *
 * -- why every door is always_inline ----------------------------------------
 *
 * The same reason bucle_rt_platform.h gives for its own, and it is load-bearing
 * rather than a preference. HEAPTRC's redirect pass and RUNTIME-8's fault
 * injection are module passes keyed on the CALLED FUNCTION'S NAME, so they see
 * a fragment's allocation only while the call site still literally reads
 * `malloc`, `calloc` or `realloc`. An out-of-line checked wrapper would make
 * every converted allocation invisible to --heaptrc and to --fault-alloc while
 * looking perfectly correct - which would have hidden this phase's own
 * measurement from the instrument that produced it.
 *
 * -- the counted forms, and what they check ---------------------------------
 *
 * A raw byte count is the wrong unit for almost every caller: the collections
 * and the sparse runtime all compute `count * elemSize` from a BUCHAR extent,
 * which is signed and 64-bit. Doing that multiply at the call site is what
 * RUNTIME-7E found in spadd and moved into bucle_rt_ws_take, and what
 * RUNTIME-8 found still live at thirty other sites. The counted doors here
 * perform the identical two tests - a negative extent, which is how an
 * overflowed index sum arrives, and a byte count that would wrap size_t - and
 * report them through bucle_rt_extent_error (DG-RT-N).
 *
 * A zero-length request yields a distinct freeable pointer, exactly as
 * bucle_rt_ws_take's does and for its reason: an empty collection stays an
 * ordinary value rather than a null every consumer must special-case.
 */

#ifndef BUCLE_RT_ALLOC_H
#define BUCLE_RT_ALLOC_H

#include <stddef.h>
#include <stdint.h>

#include "bucle_rt_platform.h"
#include "bucle_rt_abi.h"

/* -- the program allocator's geometry (BUCLE/ARC-UPGRADE-1) -----------------
 *
 * bucle_pool_rt.c serves a block of up to BUCLE_RT_ALLOC_SMALL_LIMIT bytes from
 * a size class, and the classes are BUCLE_RT_ALLOC_GRAIN bytes apart; the C
 * runtime's own heap rounds to the same sixteen. Stated here rather than in the
 * allocator because a caller that sizes its own block can use the rounding: a
 * request is served whole, so the bytes up to the next grain are already paid
 * for. bucle_rt_alloc_usable answers how many that is, and DG-ARC-UPGRADE-1-A's
 * slack policy is a heap string taking them as capacity. */
#define BUCLE_RT_ALLOC_GRAIN       16u
#define BUCLE_RT_ALLOC_SMALL_LIMIT 256u

BUCLE_RT_INLINE uint64_t bucle_rt_alloc_usable(uint64_t bytes) {
  return (bytes + BUCLE_RT_ALLOC_GRAIN - 1) & ~(uint64_t)(BUCLE_RT_ALLOC_GRAIN - 1);
}

/* Turn a signed element count and an element size into a byte count, or do not
 * return. Shared by every counted door below so the two tests are stated once.
 * A zero-size request becomes one byte, per the note above. */
BUCLE_RT_INLINE size_t bucle_rt_bytes_checked(int64_t count, size_t size,
                                              const char* site) {
  if (count < 0) bucle_rt_extent_error(site, count);
  const size_t n = (size_t)count;
  if (size != 0 && n > SIZE_MAX / size) bucle_rt_extent_error(site, count);
  size_t bytes = n * size;
  if (bytes == 0) bytes = 1;
  return bytes;
}

/* A byte count the caller already holds. The count is signed for the same
 * reason the counted doors take one: `(size_t)capacity + 1` on a negative
 * capacity wraps to an enormous request that malloc merely declines, which is
 * the wrong diagnosis of a program that asked for a string of length -1. */
BUCLE_RT_INLINE void* bucle_rt_alloc_checked(int64_t bytes, const char* site) {
  if (bytes < 0) bucle_rt_extent_error(site, bytes);
  void* p = bucle_rt_alloc(bytes == 0 ? 1u : (size_t)bytes);
  if (!p) bucle_rt_out_of_memory(site);
  return p;
}

/* `count` elements of `size` bytes, uninitialized. */
BUCLE_RT_INLINE void* bucle_rt_alloc_n_checked(int64_t count, size_t size,
                                               const char* site) {
  void* p = bucle_rt_alloc(bucle_rt_bytes_checked(count, size, site));
  if (!p) bucle_rt_out_of_memory(site);
  return p;
}

/* `count` elements of `size` bytes, zero-filled. Reaches `calloc` through the
 * platform door rather than allocating and zeroing, for the reason that door
 * documents: the zeroing is the allocator's, so a large block can come from
 * freshly mapped pages nothing has to touch. */
BUCLE_RT_INLINE void* bucle_rt_alloc_zeroed_checked(int64_t count, size_t size,
                                                    const char* site) {
  if (count < 0) bucle_rt_extent_error(site, count);
  const size_t n = (size_t)count;
  if (size != 0 && n > SIZE_MAX / size) bucle_rt_extent_error(site, count);
  void* p = bucle_rt_alloc_zeroed(n == 0 ? 1u : n, size == 0 ? 1u : size);
  if (!p) bucle_rt_out_of_memory(site);
  return p;
}

/* Grow or shrink a block to `count` elements of `size` bytes.
 *
 * Checked realloc is the door with the extra property, and it is why the raw
 * form must not be left in place at a caller that cannot fail: `p = realloc(p,
 * n)` LOSES the old block when realloc returns null, so an unchecked failure
 * here leaked before it crashed. Trapping means the question never arises. */
BUCLE_RT_INLINE void* bucle_rt_realloc_checked(void* block, int64_t count,
                                               size_t size, const char* site) {
  void* p = bucle_rt_realloc(block, bucle_rt_bytes_checked(count, size, site));
  if (!p) bucle_rt_out_of_memory(site);
  return p;
}

/* An ARC object of a registered type, or do not return.
 *
 * bucle_arc_alloc keeps the null-returning contract include/bucle/runtime/
 * arc.hpp documents and BUCHAR/7-2B2 hardened it to honour - an invalid type
 * id, an unregistered descriptor and a failed malloc all return null. This
 * wraps it rather than replacing it, because the two callers that DO have a
 * status channel depend on that null: buchar_direct_rt.c tests it and returns
 * bucle_rt_ws_abort(&ws, ALLOCATION_FAILED), which is what makes a failed
 * factorization atomic. Ten other callers had no channel, stored the null in a
 * struct pointer and dereferenced it on the next line; those reach the object
 * model through here. */
BUCLE_RT_INLINE void* bucle_arc_alloc_checked(uint32_t type_id,
                                              const char* site) {
  void* p = bucle_arc_alloc(type_id);
  if (!p) bucle_rt_out_of_memory(site);
  return p;
}

/* A zero-filled ARC object whose payload the caller sizes (BUCHAR/6-3), or do
 * not return. The size is a signed byte count for bucle_rt_alloc_checked's
 * reason, and a negative one is reported as the extent it is rather than as the
 * out-of-memory the null it would get from bucle_arc_alloc_zeroed reads as. */
BUCLE_RT_INLINE void* bucle_arc_alloc_zeroed_checked(uint32_t type_id,
                                                     int64_t payload_size,
                                                     const char* site) {
  if (payload_size < 0) bucle_rt_extent_error(site, payload_size);
  void* p = bucle_arc_alloc_zeroed(type_id, payload_size);
  if (!p) bucle_rt_out_of_memory(site);
  return p;
}

/* The same, uninitialized past the ARC header (BUCLE/ARC-UPGRADE-1): for a
 * payload its constructor fills at once, as a one-block heap string does. */
BUCLE_RT_INLINE void* bucle_arc_alloc_sized_checked(uint32_t type_id,
                                                    int64_t payload_size,
                                                    const char* site) {
  if (payload_size < 0) bucle_rt_extent_error(site, payload_size);
  void* p = bucle_arc_alloc_sized(type_id, payload_size);
  if (!p) bucle_rt_out_of_memory(site);
  return p;
}

#endif /* BUCLE_RT_ALLOC_H */
