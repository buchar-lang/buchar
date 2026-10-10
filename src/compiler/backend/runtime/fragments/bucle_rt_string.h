/* =============================================
 * File: src\compiler\backend\runtime\fragments\bucle_rt_string.h
 * =============================================
 * This file is part of the Buchar and Bucle Project.
 * SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
 * SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
 * BUCLE's Unified Chassis for Language Engineering
 *
 * BUCLE/RUNTIME-4 - the shared heap-string payload, as a runtime fragment sees
 * it.
 *
 * bucle_rt_platform.h is the door to the C runtime and bucle_rt_arc.h is the
 * door to the ARC object model. This is neither a door nor a runtime: it is one
 * layout, stated once, so that two languages holding the same three fields
 * cannot drift apart by accident and a third cannot invent a fourth spelling.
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
 *
 * The fields are bytes, not characters. Nothing here assigns an encoding; a
 * language that wants one owns that decision along with its own type.
 */
typedef struct BucleString {
  int64_t len;
  int64_t cap;
  char*   data;
} BucleString;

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
