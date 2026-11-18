/* =============================================
 * File: src\compiler\backend\runtime\fragments\bucle_rt_arc.h
 * =============================================
 * This file is part of the Buchar and Bucle Project.
 * SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
 * SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
 * BUCLE's Unified Chassis for Language Engineering
 *
 * Derivation: original. Written for this runtime; no other implementation was
 * a source.
 *
 * BUCLE/RUNTIME-3A - the ARC object model, as a runtime fragment sees it.
 *
 * bucle_rt_platform.h is the door to the *C runtime*. This is the door to the
 * *BUCLE runtime*: the two structures a language fragment must agree with the
 * compiler about before it can own an ARC-managed payload, plus the entry
 * points, which come from the generated bucle_rt_abi.h rather than from a
 * second hand-written copy.
 *
 * Ownership follows LA1 and the concept's section 5: ARC, allocation and the
 * object layout are BUCLE's, so a language fragment includes this header rather
 * than restating the layout in its own tree. PASCALLI is the first fragment to
 * need it; RUNTIME-3B, 5 and 6 each convert a runtime that allocates.
 *
 * These two structures are the one part of the runtime ABI the description
 * cannot yet generate: runtime_abi.schema.json describes functions and globals,
 * not aggregate layouts, so extending it is the same schema/generator/audit
 * change docs/todo.md already defers to RUNTIME-7 for typed kernel pointers.
 * Until then the layouts are stated here once and must track their two
 * authorities, both of which are checked by the ARC ownership audit:
 *
 *   include/bucle/runtime/arc.hpp                    - the documented model
 *   getBucleArcHeaderStructTy / getBucleArcTypeDescStructTy
 *     in include/bucle/compiler/backend/runtime/llvm_runtime_helpers.hpp
 *                                                    - what the IRBuilder
 *                                                      definers actually emit
 */

#ifndef BUCLE_RT_ARC_H
#define BUCLE_RT_ARC_H

#include <stddef.h>
#include <stdint.h>

#include "bucle_rt_abi.h"

/* ── object layout ──────────────────────────────────────────────────────────
 *
 * Every ARC-managed allocation is [ BucleArcHeader ][ payload ]. A language
 * runtime holds a pointer to the payload; the ARC runtime steps back
 * sizeof(BucleArcHeader) bytes to reach the header. A fragment never walks the
 * header itself - it is here so a payload size can be reasoned about and so the
 * layout has one C spelling rather than one per language.
 */
typedef struct BucleArcHeader {
  uint64_t refcount;   /* managed exclusively by bucle_arc_retain/release */
  uint32_t type_id;    /* index into the type registry; set at alloc time  */
  uint32_t flags;      /* reserved: bit 0 = weak-ref anchor, bit 1 = pinned */
} BucleArcHeader;

/* ── type descriptor ────────────────────────────────────────────────────────
 *
 * One per ARC-managed type, registered once with bucle_arc_register_type. Every
 * function-pointer slot is optional; null means "not implemented", so a type
 * whose payload owns no sub-buffer registers a null destructor.
 *
 * The descriptor must outlive every object of its type, which for a fragment
 * means file-scope storage rather than anything constructed at call time.
 */
typedef struct BucleArcTypeDesc {
  const char* typeName;
  size_t      payloadSize;

  /* Called when the refcount reaches zero, before the allocation is freed.
   * payload points at the first byte after the header. */
  void (*destructor)(void* payload);

  /* Deep-copy payload from src into dst. Null = the runtime uses raw memcpy. */
  void (*copy)(void* dst, const void* src);

  /* Enumerate the ARC references reachable from this payload, for a future
   * tracing collector or symbolic heap walker. Null = no ARC children. */
  void (*trace)(void* payload, void* tracer);

  /* Human-readable representation into an opaque builder handle.
   * Null = not representable through the ARC introspection API. */
  void (*repr)(void* payload, void* buf);
} BucleArcTypeDesc;

/* A type-id cache is the one piece of ARC state a language fragment owns. It
 * starts at zero - the reserved "unregistered" id - and its `<lang>_init`
 * function fills it on first use. RUNTIME-1 made the ARC registry per program
 * rather than per module, so one internal cache per program is now the whole
 * story and the LinkOnceODR+COMDAT folding the IRBuilder definers apply is a
 * property of *their* per-module materialization, not a requirement of ARC. */
#define BUCLE_RT_ARC_UNREGISTERED 0u

#endif /* BUCLE_RT_ARC_H */
