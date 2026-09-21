<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUBAS/3 - Semantic: call-site dimension inference and validation

**Commit:** `f7535011` (2026-05-20)

**Summary:**

- **SEX-3a** `hook_buchar_validate_typed_call` — added `TypeKind::Expression` arm:
  arity check fires when a symbolic expression is called with the wrong argument
  count; on valid arity sets `resolvedType[CallASTNode] = SymbolicExpr` as a
  pending-inference marker and suppresses the "not callable" error.

- **SEX-3b** `inferSymbolicBodyType` (static helper in `json_hooks.cpp`) — recursive
  dimension inference over the body AST with a formal-symbol → actual-type
  substitution map. Handles `BinaryOpASTNode` (dim algebra via `dimMul`/`dimDiv`/
  `dimPow`) and `UnaryOpASTNode`. Uses `fwd_nmatch` for node-type dispatch — critical
  because BUCHAR AST nodes are registered with namespace prefix
  (`"buchar::BinaryOpASTNode"`), making exact string comparison always false.

- **SEX-3c** `hook_buchar_resolve_symbolic_call` (new hook) — fires on
  `LetValueDeclASTNode` / `VarValueDeclASTNode`; locates the `LetSymbolicDeclASTNode`
  via reverse scan of `resolvedSymbol`; builds substMap from `FormalParamASTNode` chain
  to actual argument types; calls `inferSymbolicBodyType`; promotes
  `resolvedType[callNode]` to the inferred concrete type; validates inferred dimension
  against the declared TYPE annotation and emits an error on mismatch.

- **SEX-3d** `buchar_sem.json` — `resolve_symbolic_call` rule added to the
  `resolve_types` pass; sem package regenerated and submitted.

- **Supporting changes:** `buchar_types_compatible` — provisional
  `SymbolicExpr + PhysicalQuantity → true` to suppress premature type-mismatch before
  inference completes. `hook_buchar_check_let_symbolic_decl` — stores
  `resolvedSymbol[LetSymbolicDeclASTNode]` to enable reverse lookup at call sites.

**Changes:**

- `languages/buchar/sem/src/json_hooks.cpp` — new hook + static helper; Expression
  arm in validate_typed_call; supporting changes to compatible check and
  let_symbolic_decl hook.
- `languages/buchar/sem/include/bucle/langs/buchar/sem/json_hooks.hpp` — declaration
  for `hook_buchar_resolve_symbolic_call`.
- `languages/buchar/sem/buchar_sem.json` — `resolve_symbolic_call` rule added.
- Generated sem package regenerated and submitted (`passes.cpp`, `package.cpp`,
  `semantic_registry.generated.cpp`, and related files).

**Generated files regenerated:** Yes — sem package via `bucle submit --language buchar --what sem`.

**Validated:** `python tests/buchar/harness/run_compile.py` — all existing cases OK.
Three playground tests confirm: arity-error case, dimension-mismatch case
(`meter ≠ meter^2`), and positive-case (`area = prod(meter, meter)`).

**Remaining risk:** SEX-4 (lowering — compile-time symbolic body expansion via
`lowerSymbolicBodyWithSubst`) is required before symbolic calls produce executable
output. Until then, a well-typed symbolic call compiles semantically but is not yet
lowered to BIR/LLVM.

---
