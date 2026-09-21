<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/2 - Semantic: `TypeKind::Expression` layout + `SymbolicExpr` propagation

**Commit:** `9b3805c1` (2026-06-02)

**Summary:** Four semantic hook changes in `json_hooks.cpp` implementing the
Wolfram-style symbolic type model.
(2a) `hook_buchar_resolve_primitive_as_dim`: `"expr"` keyword → bare `TypeKind::Expression`
(no params), via new `getOrCreateBareExpressionType` singleton helper.
(2b) `hook_buchar_propagate_formal_type`: null-TYPE branch now assigns `TypeKind::SymbolicExpr`
to both `resolvedType[formalNode]` and `sym->declaredType`, via new `getOrCreateSymbolicExprType`
singleton helper.
(2c) `hook_buchar_quantity_binary_op` / `hook_buchar_quantity_unary_op`: SymbolicExpr
contamination rule added before the PhysicalQuantity logic — if either operand is SymbolicExpr
the result is SymbolicExpr.
(2d) `hook_buchar_check_let_symbolic_decl`: rewritten to collect formal types from FORMALS
chain, build full `TypeKind::Expression` type (`params[0]`=result, `params[1..n]`=formals),
suppress body-type dimension check when any formal is untyped, and register the full
Expression type as the symbol's `declaredType`.

**Changes:**

- `languages/buchar/sem/src/json_hooks.cpp` — all four hooks + two static helpers.

**Generated files regenerated:** None required (json_hooks.cpp is handwritten).

**Validated:** `python tests/buchar/harness/run_compile.py` — 171/171 OK.
Hardcoded and dynamic both compile `test_sex1.bu` (untyped formals + `expr` annotation)
without errors.

**Remaining risk:** SEX-3 (call-site inference) is required before symbolic calls
produce meaningful typed values. Until then, a call `energy(x_val, v_val)` produces
`SymbolicExpr`-typed result and will fail standard type checks — by design.

---
