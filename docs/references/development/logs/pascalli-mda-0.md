<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# PASCALLI/MDA-0 - Array type aliases

**Commit:** `54876a5d` (2026-05-11)
`impl_sem_declare_type_alias` was silently failing for array type aliases because it
read `tname` from the TYPE child; `ArrayTypeSpecificationASTNode` has no `tname` field,
so the function returned early without registering the TypeName symbol.

**Fix: two-pass split.**

- `declare_type_alias` (collect_decls pass): now only registers the alias name as a
  TypeName symbol (`declaredType=nullptr`). The type-reading logic is removed entirely.
- New `resolve_type_alias` opcode (resolve_types pass, post-order): reads
  `resolvedType[TYPE_child]` (guaranteed resolved at this point because post-order
  processes children before parents) and assigns it to `sym->declaredType`.
  Also syncs `resolvedType[identNode]` so the declaration-site identifier carries the
  alias type (required to preserve existing golden output; `resolve_names` binds the
  alias identifier to the TypeName symbol, and `set_type_and_category_from_symbol` ran
  earlier with `declaredType=null` producing a stale error type).

**Files changed:**

- `src/compiler/sem/ops/sem_ops.cpp`:
  - `impl_sem_declare_type_alias` stripped to name-only registration.
  - `impl_sem_resolve_type_alias` added.
- `include/bucle/compiler/sem/ops/sem_ops.hpp`: declaration for `impl_sem_resolve_type_alias`.
- `languages/pascalli/sem/pascalli_sem.json`: new `type_alias_resolve` rule in
  `resolve_types` pass (after `array_type_specification`).
- `src/compiler/sem/interpreter.cpp`: dispatch case for `resolve_type_alias`.
- `src/compiler/sem/validator.cpp`: `"resolve_type_alias"` added to `kActions`.
- `src/gen/emit_sem_passes.cpp`: emitter case for `resolve_type_alias`.

**Generated files regenerated:** `out/generated/languages/pascalli/sem/src/passes.cpp`
and its header; submitted to `languages/pascalli/sem/`.

**Validated:** `run_sem.py` → OK (all existing tests pass, including `type_alias`);
new `tests/pascalli/sem/array_type_alias/` golden (30 = 10+20, 5-element array alloca
with correct GEP).

**Remaining risk:** MDA-2/3 (chained subscript `a[i][j]` grammar + lowering) are still open.

---
