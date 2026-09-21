<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCLE infrastructure — B0-4: ARC runtime materialization

One file changed: `src/compiler/backend/runtime/llvm_runtime.cpp`.

Seven LLVM-materialized ARC functions added, all lazy (bodies filled only if the function
is already declared in the module — no impact on programs that don't use ARC):

Two new struct types and four new global helpers:
`getBucleArcHeaderStructTy` (`{ i64, i32, i32 }`),
`getBucleArcTypeDescStructTy` (`{ ptr, i64, ptr, ptr, ptr, ptr }`),
`getOrCreateArcRegistry` (`[64 x ptr]`, internal, zeroinit),
`getOrCreateArcCount` (`i32`, internal, init=1; 0 is reserved as "unregistered").

Seven materializers:

- `bucle_arc_register_type(ptr desc) -> i32` — stores desc in registry[count], returns count, increments.
- `bucle_arc_alloc(i32 type_id) -> ptr` — loads payloadSize from desc, `malloc(16+size)`, writes header (refcount=1, type_id, flags=0), returns `hdr+16`.
- `bucle_arc_retain(ptr) -> ptr` — null-safe; GEP back 16 bytes, load/add/store on refcount. Atomicity note in comment: swap load/add/store for `atomicrmw` to enable threads.
- `bucle_arc_release(ptr) -> void` — null-safe; GEP back 16 bytes, decrement refcount; at zero loads destructor from registry, calls it if non-null, then `free(hdr)`.
- `bucle_arc_type_id(ptr) -> i32`, `bucle_arc_refcount(ptr) -> i64` — step back 16 bytes, load header field.
- `bucle_arc_type_desc(i32) -> ptr` — load from registry array.

All seven added to `materializeBuiltinRuntime` (after set fill range). Build clean; `run_sem.py` → OK.

---
