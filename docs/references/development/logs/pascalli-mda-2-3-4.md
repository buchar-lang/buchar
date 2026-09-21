<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# PASCALLI/MDA-2/3/4 - Multi-dimensional subscript access

**Commit:** `e95b5c6b` (2026-05-11)
`a[i][j]` (and deeper chains) failed at parse: the grammar only allowed
`identifier[expr]`, not `expr[expr]`. And `impl_lower_array_access` assumed
ARRAY_VAR was always a resolved symbol (a named variable), giving wrong results
for nested array-typed intermediate nodes.

**Grammar (`pascalli_arithmetics.bgsyn`, `pascalli_statements.bgsyn`):**
- New `<subscript_continuation>` rule: pops the current `ArrayAccessASTNode`,
  wraps it in a new outer node with ARRAY_VAR pointing to the inner, parses
  `[expr]` for the new index, pushes the outer node.
- `<after_ident_operand_forking>` (expression context): `[ <subscript_continuation> ]`
  appended after the initial `[expr]` — zero-or-more chained subscripts.
- `<after_ident_statement_forking>` (assignment LHS): split `<expression> ']' ':='`
  action into `<expression> ']'` + `[ <subscript_continuation> ]` + `':='`; the
  `':='` action sets `array_assignment_lhs` on the outermost node only.

**Semantic (`src/compiler/sem/ops/sem_ops.cpp`):**
- `impl_sem_resolve_array_access_type`: added fallback for nested nodes.
  When `resolvedSymbol[ARRAY_VAR]` is not found (ARRAY_VAR is an inner
  `ArrayAccessASTNode`), reads `resolvedType[ARRAY_VAR]` (set post-order earlier)
  and calls `getArrayElementType` on it.

**Lowering (`src/compiler/lowering/ops/lower_ops.cpp`):**
- `impl_lower_array_access` rewritten:
  - `arrTy` falls back to `resolved_type(C, varNode)` when symbol is absent.
  - `basePtr` uses `C.addr[varNode]` (computed by inner subscript) when no symbol slot.
  - Stride computation: walks `elementType` chain to multiply all inner dimension
    sizes; outer GEP offset = `(index − low) × stride`. Corrects the flat-buffer
    addressing for 2D+ arrays.
  - Always stores `elemPtr` in `C.addr[&node]` so outer subscripts can chain.
  - Load to `C.val` only for scalar element types and non-lhs roles.

**Files changed:**
- `languages/pascalli/grammar/modules/pascalli_arithmetics.bgsyn`
- `languages/pascalli/grammar/modules/pascalli_statements.bgsyn`
- `src/compiler/sem/ops/sem_ops.cpp`
- `src/compiler/lowering/ops/lower_ops.cpp`

**Generated files regenerated:** Pascalli parser + sem passes; submitted.

**Validated:** `m[2][3] := 42; writeln(m[2][3])` → `42`; row-sum over 2D array
with type alias → `100`; `run_sem.py` → OK; new goldens:
`tests/pascalli/sem/array_multidim/`, `tests/pascalli/sem/array_multidim_alias/`.

---
