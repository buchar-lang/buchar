<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUBAS/5 - Tests; symbolic-expression phase complete

**Commit:** `e4a6fdfe` (2026-05-20)

**Summary:**

Test coverage for the symbolic-expression call path (SEX-3 inference + SEX-4
expansion), completing the BUCHAR-SEX phase. All values verified by independent
hand-computation, not merely dynamic==hardcoded self-consistency.

- **Revised** `t20_symbolic_decl` — modernized to untyped formals and now *calls*
  the expression: `energy(xx, vv): joule = k*xx*xx + m*vv*vv`, captures `k`, `m`;
  `energy(x, v)` → `178 [joule]` (10·4·4 + 2·3·3).
- **Revised** `t52_expression_type` — untyped formals, `: area` annotation, called:
  `prod(x, y): area = x*y`; `prod(a, b)` → `12 [area]`.
- **New** `t189_symbolic_expr_call` — external capture (`force`), call in `using`
  block: `work(dist): joule = force*dist` → `15 [joule]`.
- **New** `t190_symbolic_captured_env` — multiple captured env vars (`mass`, `g`):
  `potential(height): joule = mass*g*height` → `100 [joule]`.
- **New** `t191_symbolic_dim_mismatch` (expected-error) — no result annotation, so
  body inference runs: `prod(x,y)=x*y` over meters → `meter^2`, assigned to
  `let s: meter` → "declared as quantity[meter] but symbolic expression evaluates
  to quantity[meter^2]".
- **New** `t192_symbolic_arity_error` (expected-error) — `f(x,y)` called with one
  argument → "symbolic expression 'f' expects 2 argument(s), got 1".
- **New** `t193_symbolic_optional_annotation` — `: expr` and no annotation are
  equivalent: both `prod_annotated(x,y): expr` and `prod_bare(x,y)` infer `area`
  at the call site → `12 [area]` twice.
- **New** `t194_symbolic_typed_formals_regression` — old typed-formal form, now
  *called*: `energy(x: mass, vv: meter/second): joule = 0.5*x*vv*vv` →
  `9 [joule]`.

**Supporting lowering fix (SEX-4 robustness):** authoring t194 (a typed-formal
call) exposed that `lower_symbolic_body_with_subst`'s delegation step assumed
formals are always `SymbolicExpr`-typed — true only for *untyped* formals. Typed
formals are concrete and do not contaminate ancestors, so a concrete body node
containing a typed formal would have been wrongly delegated to the generic path
(which has no slot for the formal). Replaced the `resolvedType != SymbolicExpr`
delegation gate with a direct `subtree_references_formal` scan (visitor-based), so
a subtree is delegated to the generic emitters only when it references no formal.
Behavior for untyped formals is unchanged; typed-formal symbolic calls now expand
correctly.

**Changes:**

- `languages/buchar/lowering/src/lower_ops.cpp` — `subtree_references_formal` (new
  static helper); delegation gate in `lower_symbolic_body_with_subst` now
  formal-aware.
- `tests/buchar/sem/t20_symbolic_decl/` — revised `main.bu`, regenerated golden.
- `tests/buchar/sem/t52_expression_type/` — revised `main.bu`, regenerated golden.
- `tests/buchar/sem/t189_symbolic_expr_call/` … `t194_symbolic_typed_formals_regression/`
  — new `main.bu` + goldens; t191/t192 carry `expect_error` + `expected.error.txt`.

**Generated files regenerated:** None (handwritten lowering source + test data only).

**Validated:** `python tests/buchar/harness/run_compile.py` — 177/177 OK
(171 prior + 6 new; 2 revised re-goldened), dynamic == hardcoded for every case.

**Remaining risk:** Body expansion remains f64-only for formal-containing nodes
(correct for the physical-quantity scope). Symbolic-operator bodies (`@diff`, …)
are still stubbed pending BUCHAR-3. The BUCHAR-SEX phase is otherwise complete.

---
