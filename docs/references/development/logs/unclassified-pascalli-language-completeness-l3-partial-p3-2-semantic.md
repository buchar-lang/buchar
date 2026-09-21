<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Pascalli language completeness — L3 partial: P3-2 (semantic passes)

Six new sem ops implemented in `src/compiler/sem/ops/sem_ops.cpp`, declared in
`include/bucle/compiler/sem/ops/sem_ops.hpp`, dispatched in interpreter, validator,
and emitter:

- `resolve_pointer_type_spec` — post-order; reads `resolvedType[ELEMENT_TYPE]`,
  calls `createPointerType`; sets `resolvedType[PointerTypeASTNode]`.
- `resolve_deref_type` — reads pointer type from `resolvedSymbol` (primary) or
  `resolvedType` (chained fallback); calls `getPointeeType`; sets `deref_lhs` as
  LValue, `deref_rhs` as RValue.
- `resolve_address_of_type` — reads variable's `declaredType` from `resolvedSymbol`;
  wraps in `createPointerType`; result is RValue.
- `resolve_nil_literal_type` — creates `TypeKind::Pointer(void)` sentinel; RValue.
- `resolve_new_stmt` / `resolve_dispose_stmt` — validate that `POINTER_VAR`'s
  declared type is `TypeKind::Pointer`; emit diagnostic if not.

Pointer comparison added to `binaryOperatorTyping` table in `pascalli_sem.json`:
`"pointer" = "pointer" → boolean` and `"pointer" <> "pointer" → boolean`. Matches
via `type->name == "pointer"` (set by `createPointerType`), so both pointer variables
and nil literals (whose type is also `Pointer(void)`, name="pointer") match correctly.

Six rules added to the `resolve_types` pass in `pascalli_sem.json`.
Sem artifacts regenerated and submitted. `cmake --build` clean.
`pascalli compile ptr_smoke.pas` → `alloca ptr` in IR confirms the
`TypeKind::Pointer → bir::TypeKind::Ptr → llvm::PointerType` chain works end-to-end.

Validated: `run_sem.py` → OK (44 tests, no regressions).

---
