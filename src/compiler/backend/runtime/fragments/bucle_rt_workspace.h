/* =============================================
 * File: src\compiler\backend\runtime\fragments\bucle_rt_workspace.h
 * =============================================
 * This file is part of the Buchar and Bucle Project.
 * SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
 * SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
 * BUCLE's Unified Chassis for Language Engineering
 *
 * Derivation: original. Written for this runtime; no other implementation was
 * a source.
 *
 * BUCLE/RUNTIME-7 (7-E) - the workspace ownership convention: who allocates a
 * kernel's scratch, who frees it, and how a buffer the kernel allocated crosses
 * into ARC ownership on the way out.
 *
 * Before this header the convention was precedent rather than contract, and the
 * two kernels that already allocate show what that costs.
 * buchar_linalg_spadd_f64 and buchar_linalg_spmm_f64 each hand-rolled it: three
 * or five bucle_rt_alloc calls, a null test, and a free list written out by hand
 * on every failure path - two of them in spmm, naming different pointer sets.
 * spadd also sized its buffers with an unchecked (size_t)(m + 1) *
 * sizeof(bu_i64), from an `upper` that is itself a sum of two indices.
 *
 * That does not scale to what this campaign exists to unlock. A supernodal
 * Cholesky asks for an elimination tree, column counts, a pattern workspace, a
 * permutation and a numeric workspace - seven or eight blocks, some of them
 * requested after part of the result already exists - and its interesting
 * failures (singular at column k, not positive definite at column k) happen in
 * the middle of the computation rather than at its start. A hand-written free
 * list per exit path is a leak on the failure path only, which no green suite
 * ever shows.
 *
 * -- the three properties ---------------------------------------------------
 *
 * 1. Sticky failure. A request that cannot be served returns NULL and sets
 *    `failed`; it does not unwind and the next request is still legal. A kernel
 *    therefore asks for eight blocks in a row and tests once, instead of eight
 *    null tests each carrying its own cleanup. NULL propagates safely because
 *    nothing is written before the single test.
 *
 * 2. A keep flag per block, chosen by which door was called. bucle_rt_ws_scratch
 *    is the kernel's own; bucle_rt_ws_result is destined for the caller.
 *
 * 3. Two terminators, and every exit path goes through exactly one.
 *    bucle_rt_ws_abort frees the whole table whatever the flags say, so a failed
 *    kernel is atomic: nothing left the arena and every out-parameter is still
 *    the null the kernel set on entry, which is what lets the caller trap on the
 *    status instead of adopting a half-built result. bucle_rt_ws_commit frees
 *    only the scratch and forgets the rest. abort returns the status it is given
 *    so it can be written inside the `return`, which is what keeps the pairing
 *    visible at every exit.
 *
 * -- the handover rule, which constrains the layout --------------------------
 *
 * A ws_result block is plain bucle_rt_alloc memory: no header, no offset. The
 * pointer that leaves bucle_rt_ws_commit is the pointer bucle_rt_free wants, so
 * a kernel result can be adopted straight into an ARC object whose ordinary
 * destructor frees it - buchar_sparsematrix_adopt does exactly this with the
 * three CSR buffers. That is why the arena is a side table rather than the more
 * compact intrusive list of block headers, which would hand ARC a pointer past
 * the start of its own allocation.
 *
 * -- what this is not --------------------------------------------------------
 *
 * Not a pool, not a bump allocator, and not a cache. Every block is a real
 * bucle_rt_alloc, so --heaptrc sees each one at the call site it always saw and
 * the CRT surface is unchanged. What the workspace owns is the *bookkeeping*,
 * not the allocation policy.
 *
 * Not persistent, today. The struct lives in the kernel's own frame and dies at
 * its return, which is the right lifetime for a factorization - one call does
 * the whole thing. A solver whose loop is in BUCHAR rather than in C (the Krylov
 * family in languages/buchar/stdlib/sparse.bu) would want one workspace across
 * iterations, and that is a change of where the struct is *stored*, not of these
 * doors: a kernel taking `bucle_rt_workspace*` reaches them identically, and
 * lowering already allocates and mirrors a struct of this kind in the entry
 * block for bucle_rt_status. Nothing here forecloses it.
 *
 * Every door is always_inline, so the workspace adds no runtime symbol and no
 * ABI surface. Like bucle_rt_status.h and bucle_rt_arc.h, the layout is stated
 * here once rather than generated: runtime_abi.schema.json describes functions
 * and globals, not aggregates.
 */

#ifndef BUCLE_RT_WORKSPACE_H
#define BUCLE_RT_WORKSPACE_H

#include <stddef.h>
#include <stdint.h>

#include "bucle_rt_platform.h"
#include "bucle_rt_status.h"

/* Blocks one workspace can track. spmm needs five; a supernodal Cholesky wants
 * seven or eight. Deliberately unlike bucle_arc_registry's unguarded 64: an
 * overflow here is *checked* and becomes an ordinary allocation failure through
 * the sticky flag, so exceeding it is a diagnostic rather than corruption. */
#define BUCLE_RT_WS_CAPACITY 16

typedef struct {
  void*   block;
  int32_t keep;  /* non-zero: released to the caller by commit */
} bucle_rt_ws_block;

typedef struct {
  int32_t           failed;
  int32_t           count;
  bucle_rt_ws_block slot[BUCLE_RT_WS_CAPACITY];
} bucle_rt_workspace;

/* `slot` is deliberately left uninitialized: `count` bounds every read of it, so
 * zeroing 256 bytes on entry would be work no reader can observe. At -O2 the
 * whole struct is scalarized away in the kernels below. */
BUCLE_RT_INLINE bucle_rt_workspace bucle_rt_ws_open(void) {
  bucle_rt_workspace ws;
  ws.failed = 0;
  ws.count  = 0;
  return ws;
}

/* One request. `count` is a BUCHAR-shaped extent - signed and 64-bit - because
 * every caller derives it from one, and the conversion to a byte count is the
 * door's rather than the kernel's: that is where spadd's unchecked multiply
 * lived.
 *
 * Three ways to fail, all of them sticky and all of them reported as the same
 * NULL: a negative extent (which is how an overflowed index sum arrives), a byte
 * count that would wrap size_t, and a full table.
 *
 * A zero-length request still yields a distinct freeable pointer, which is the
 * behaviour the sparse kernels already relied on when they spelled it
 * `upper > 0 ? upper : 1` at each call. Keeping it here means an empty result is
 * an ordinary result rather than a null the caller must special-case. */
BUCLE_RT_INLINE void* bucle_rt_ws_take(bucle_rt_workspace* ws, int64_t count,
                                       size_t size, int32_t keep) {
  if (ws->failed) return 0;
  if (count < 0 || ws->count >= BUCLE_RT_WS_CAPACITY) {
    ws->failed = 1;
    return 0;
  }
  const size_t n = (size_t)count;
  if (size != 0 && n > SIZE_MAX / size) {
    ws->failed = 1;
    return 0;
  }
  size_t bytes = n * size;
  if (bytes == 0) bytes = 1;

  void* p = bucle_rt_alloc(bytes);
  if (!p) {
    ws->failed = 1;
    return 0;
  }
  ws->slot[ws->count].block = p;
  ws->slot[ws->count].keep  = keep;
  ++ws->count;
  return p;
}

/* The kernel's own memory. Freed by either terminator. */
BUCLE_RT_INLINE void* bucle_rt_ws_scratch(bucle_rt_workspace* ws, int64_t count,
                                          size_t size) {
  return bucle_rt_ws_take(ws, count, size, 0);
}

/* Destined for the caller. Freed by abort - a partially built result is not a
 * result - and released by commit. */
BUCLE_RT_INLINE void* bucle_rt_ws_result(bucle_rt_workspace* ws, int64_t count,
                                         size_t size) {
  return bucle_rt_ws_take(ws, count, size, 1);
}

/* Grow a block already tracked by this workspace, addressed by the pointer the
 * kernel is holding. Returns the new pointer, or 0 with the sticky flag set.
 *
 * BUCHAR/7-2C added this. A sparse LU with partial pivoting cannot size its
 * factor before it builds it - the fill depends on the pivots and the pivots
 * depend on the values - so the one thing the fixed table could not express is
 * exactly what a direct solver needs. The alternative, letting the kernel own
 * growable buffers through bucle_rt_alloc.h, would rebuild by hand the free
 * list this file exists to have removed.
 *
 * Failure leaves the OLD block tracked and intact, which is the property that
 * makes this safe to sit behind the same single terminator: `p = realloc(p, n)`
 * loses the block when realloc returns null, so the new pointer is committed to
 * the slot only after it is known to be non-null. A caller that ignores the null
 * and keeps using its old pointer is still correct - the block is still alive
 * and abort still frees it exactly once.
 *
 * An untracked pointer is a sticky failure rather than an abort or a silent
 * allocation: it can only be a caller defect, and reporting it the same way as
 * an exhausted heap keeps every exit on the one path the kernel already has. */
BUCLE_RT_INLINE void* bucle_rt_ws_grow(bucle_rt_workspace* ws, void* block,
                                       int64_t count, size_t size) {
  if (ws->failed) return 0;
  int32_t at = -1;
  for (int32_t i = 0; i < ws->count; ++i)
    if (ws->slot[i].block == block) { at = i; break; }
  if (at < 0 || count < 0) {
    ws->failed = 1;
    return 0;
  }
  const size_t n = (size_t)count;
  if (size != 0 && n > SIZE_MAX / size) {
    ws->failed = 1;
    return 0;
  }
  size_t bytes = n * size;
  if (bytes == 0) bytes = 1;

  void* p = bucle_rt_realloc(block, bytes);
  if (!p) {
    ws->failed = 1;
    return 0;
  }
  ws->slot[at].block = p;
  return p;
}

/* Non-zero once any request has failed. The single test that replaces one null
 * check per block. */
BUCLE_RT_INLINE int bucle_rt_ws_failed(const bucle_rt_workspace* ws) {
  return ws->failed;
}

/* Give everything back and report why. Returns its argument so the pairing is
 * visible in the `return` itself:
 *
 *     if (bucle_rt_ws_failed(&ws))
 *       return bucle_rt_ws_abort(&ws, bucle_rt_status_at(
 *                  BUCLE_RT_STATUS_ALLOCATION_FAILED, i));
 */
BUCLE_RT_INLINE bucle_rt_status bucle_rt_ws_abort(bucle_rt_workspace* ws,
                                                  bucle_rt_status status) {
  for (int32_t i = 0; i < ws->count; ++i) bucle_rt_free(ws->slot[i].block);
  ws->count = 0;
  return status;
}

/* Succeed: drop the scratch, release the results. After this the kernel writes
 * its out-parameters, and each released pointer is ordinary bucle_rt_alloc
 * memory the caller's ARC destructor will free. */
BUCLE_RT_INLINE void bucle_rt_ws_commit(bucle_rt_workspace* ws) {
  for (int32_t i = 0; i < ws->count; ++i)
    if (!ws->slot[i].keep) bucle_rt_free(ws->slot[i].block);
  ws->count = 0;
}

#endif /* BUCLE_RT_WORKSPACE_H */
