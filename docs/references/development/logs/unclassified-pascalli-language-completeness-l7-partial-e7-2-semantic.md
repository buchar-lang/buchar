<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Pascalli language completeness — L7 partial: E7-2 (semantic passes for set types)

`include/bucle/compiler/sem/ops/sem_ops.hpp` — `impl_sem_resolve_set_type_spec` declared
after the subrange section.

`src/compiler/sem/ops/sem_ops.cpp` — `impl_sem_resolve_set_type_spec` implemented before
`impl_sem_validate_assignment_lhs`. Reads the resolved type of `ELEMENT_TYPE` child,
extracts ordinal bounds by `TypeKind` (Char→0..255, Boolean→0..1, Byte→0..255,
Enum→0..N-1, Subrange→its own bounds, all others→0..255 safe fallback), and calls
`helpers::ensureSetType`.

`languages/pascalli/sem/src/passes.cpp` — four additions to `pascalli_resolve_types_process`
and two new static helpers in the anonymous namespace:

- **`first_seq_item`:** Returns the `ITEM` child of the head of an ITEM/NEXT sequence,
  or `nullptr` for an empty list. Used by set literal type inference.

- **`try_set_operator_typing`:** Called before the general `binaryOperatorTyping` table
  for `BinaryOperatorASTNode`. Canonicalises `oper` to lowercase; for `"in"`, sets result
  type to `boolean` when the RHS resolved type is `TypeKind::Set`; for `"+"`, `"*"`, `"-"`
  when both operands are Set, sets result to LHS set type. Returns false for all other
  operators so the existing table lookup still fires.

- **`SetTypeSpecASTNode` rule:** Delegates to `impl_sem_resolve_set_type_spec(_s,
  "ELEMENT_TYPE")`.

- **`SetElementRangeASTNode` rule:** Sets the node's resolved type to the type of its
  `LOW` child (the base ordinal type of the range). Leaves `HIGH` typed separately by
  its own expression resolution.

- **`SetLiteralASTNode` rule:** Finds the first element via `first_seq_item`. If null
  (empty `[]`): type is `error` (assignment to a set variable with known type is still
  valid because `impl_sem_validate_assignment_types` only rejects real→integer). If
  non-null: reads the first element's resolved type (which is the base ordinal for both
  plain expressions and `SetElementRangeASTNode`), computes bounds by `TypeKind`,
  and calls `ensureSetType`. Sets value category to `RValue`.

- **`BinaryOperatorASTNode` rule updated:** Calls `try_set_operator_typing` first; the
  existing `impl_sem_apply_binary_operator_typing` table lookup runs only when that
  returns false.

Release build clean; `run_sem.py` → OK (72 tests, no regressions).

---
