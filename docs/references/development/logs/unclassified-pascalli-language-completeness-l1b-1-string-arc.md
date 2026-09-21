<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Pascalli language completeness — L1b-1: string ARC integration

One file changed: `src/compiler/backend/runtime/llvm_runtime.cpp`.

Seven additions and three function rewrites:

**New helper functions** — `getOrCreateBucleArcAlloc`, `getOrCreateBucleArcRetain`,
`getOrCreateBucleArcRelease`, `getOrCreateBucleArcRegisterType`,
`getOrCreatePascalStringTypeId` (`kPascalStringTypeId` global, i32, internal, init=0),
`getOrCreatePascalStringDesc` (`kPascalStringDesc` global, `BucleArcTypeDesc` constant,
internal; forward-declares `pascal_string_arc_destructor` so the descriptor can hold its
address). Forward declaration of `getBucleArcTypeDescStructTy` placed before these helpers.

**New materializers**:

- `pascal_string_arc_destructor(ptr payload) -> void`: loads the `data` field from the
  PascalString payload and calls `free(data)`. The ARC runtime frees the header+struct
  block itself after calling this.
- `pascal_strings_init() -> void`: idempotent — registers the PascalString type only if
  `kPascalStringTypeId == 0`. Safe to call multiple times; also triggered lazily by
  `pascal_string_alloc` so programs without explicit startup wiring still work.

**Rewritten materializers**:

- `pascal_string_alloc(cap)`: replaces `malloc(24)` with `bucle_arc_alloc(kPascalStringTypeId)`
  for the struct allocation; adds lazy call to `pascal_strings_init()` before the alloc so
  the type_id is always valid. Data buffer allocation (`malloc(cap+1)`) unchanged.
- `pascal_string_free(s)`: delegates to `bucle_arc_release(s)`; ARC calls the destructor
  then frees the header+payload block. Manual `free(data)+free(s)` removed.
- `pascal_string_copy_heap(s)`: replaced deep copy with `bucle_arc_retain(s)`; now returns
  the same PascalString pointer with an incremented refcount — the key change enabling aliasing.

Materializer ordering in `materializeBuiltinRuntime` adjusted to respect the dependency
chain: from_literal/concat/copy_heap → alloc → init → destructor.

All existing goldens force-refreshed (IR now includes ARC globals and `pascal_strings_init`).
`run_sem.py` → OK.

---
