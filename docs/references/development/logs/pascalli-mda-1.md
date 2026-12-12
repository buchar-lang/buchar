<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# PASCALLI/MDA-1 - Nested array declaration: flat alloca

**Commit:** `1c41f841` (2026-05-11)
`ensure_slot` in `src/compiler/lowering/ops/lower_ops.cpp` called
`bir_type(C, ty->elementType)` to get the element BIR type, which returns
`typeI64()` for any non-scalar type (including nested arrays), and multiplied
by only the outermost dimension count. For `array[1..3] of array[1..4] of integer`
this produced `alloca i64, i64 3` — 24 bytes instead of the required 96 bytes.

**Fix:** flatten nested arrays in `ensure_slot` by walking the `elementType` chain,
multiplying dimension sizes until reaching the scalar element type.

- `src/compiler/lowering/ops/lower_ops.cpp`: replaced fixed single-dimension count
  with a loop that accumulates `totalCount = outer × inner × …` and sets
  `elemTy = bir_type(C, innermost_scalar_type)`.

**Generated files regenerated:** none (fix is in canonical source).

**Validated:** `alloca i64, i64 12` in LLVM IR for `array[1..3] of array[1..4] of integer`;
`run_sem.py` → OK; new `tests/pascalli/sem/array_nested_decl/` golden confirms
BIR shows `alloca.ptr(12)`.

**Remaining risk:** none for multi-dimensional arrays — MDA-2/3/4 complete.

---
