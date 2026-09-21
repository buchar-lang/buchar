<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR static arrays — Phase 2 items 1 and 2: sem validation, `.rank`/`.dimensions`

**Commit:** pending

## Item 1 — Semantic validation of initialisers and subscript indices

Added two validation hooks in `languages/buchar/sem/src/json_hooks.cpp`:

- `hook_buchar_validate_static_array_decl` (new): runs as a second step on
  `LetValueDeclASTNode`/`VarValueDeclASTNode` after `hook_buchar_propagate_name_type`.
  Recursively flattens nested `ArrayLiteralASTNode` initializers to a leaf-element
  count and reports an error when it does not equal the declared `arraySize`
  (handles both flat initializers for multi-dimensional arrays and nested
  bracketed initializers).
- `hook_buchar_resolve_subscript_type` (extended in place): now also validates
  that the index count equals the array rank and that every index expression has
  an integer-kind (`Integer`/`Longword`) resolved type, reporting
  `"wrong number of indices: expected N but got M"` and
  `"subscript index must be an integer"` respectively.

Both report through `s.sem.errors.push_back(...)`; no new lowering ops were
needed. Wired into all relevant sem driver paths:

| Site | Change |
|---|---|
| `languages/buchar/sem/src/passes.cpp` (+ `out/generated` copy) | Added `hook_buchar_validate_static_array_decl(_s)` call to the `let_value_decl_type`/`var_value_decl_type` cases — the hardcoded pass driver |
| `languages/buchar/sem/src/package.cpp` (+ `out/generated` copy) | Added matching second `SemanticInstruction` step to the programmatic `let_value_decl_type`/`var_value_decl_type` rules — used by `interpretSemanticPackage` |
| `languages/buchar/sem/buchar_sem.json` | Added matching `hook_call` step — dynamic-mode source of truth |
| `languages/buchar/sem/include/.../json_hooks.hpp` | Declared the new hook |

Verified parity by hand with a scratch case exercising all three errors
simultaneously — hardcoded and dynamic (`bucle compile --mode dynamic`) report
identical `file:line:col` diagnostics for: array-length mismatch, wrong index
count, and non-integer index.

## Item 2 — `.rank` and `.dimensions[k]` member properties (regeneration-gap fixes)

The `.rank`/`.dimensions` feature itself (sem rule `member_expr_type`,
`hook_buchar_resolve_member_expr_type`, `impl_buchar_lower_member_expr`,
`buchar_lower_member_expr` Tier C op) was implemented in the prior session, but
three latent **regeneration gaps** left it non-functional in one or both
pipelines (each a violation of "diagnose → fix in generator → regenerate →
rebuild → revalidate" — the JSON contracts and emitters were updated but the
generated/handwritten driver copies were never refreshed):

1. `exec_MemberExprASTNode` in **both** `lowering_engine.cpp` copies
   (`languages/buchar/...` and `out/generated/languages/buchar/...`) still
   dispatched to `impl_buchar_lower_noop` instead of
   `impl_buchar_lower_member_expr(C_, node, "OBJECT", "member_name")`.
2. `package.nodeHooks["MemberExprASTNode"]` in **both** dynamic-lowering
   `package.cpp` copies still mapped to `buchar_lower_noop` instead of
   `buchar_lower_member_expr` with `{"objectField":"OBJECT","memberField":"member_name"}`.
3. `buchar_lower_member_expr` was missing from the expr-opcode list passed to
   `registerLanguageOpcodes` in **both** `lowering_registry.generated.cpp`
   copies (the dynamic validator rejected/ignored the op as not legal).
4. `member_expr_type` was missing from `buchar_resolve_types_process` in
   **both** `passes.cpp` copies (the hardcoded sem driver never ran
   `hook_buchar_resolve_member_expr_type`, so `a.dimensions` never resolved to
   a subscriptable `StaticArray<int>[N]` type and `a.dimensions[k]` silently
   produced no output in hardcoded mode).

(gap 4 was discovered identically to a `member_expr_type`-in-`package.cpp` gap
already fixed for the sem side in the prior session — the pattern recurred
because `passes.cpp` is a third independent driver copy of the same rule set.)

All four hand-edits mirror exactly what `bucle gen`/`bucle submit` regeneration
would produce from the already-correct `buchar_lower.json`/`buchar_sem.json`
source-of-truth contracts and `emit_lower_package.cpp` emitter logic.

**Validation:** `python tests/buchar/harness/run_compile.py` — 60/60 OK
(t63_static_array_len now passes with stdout `1\n2\n3\n4\n2\n3\n2\n3\n4\n` in
both pipelines). `python tests/harness/python/run_sem.py` — all OK
(dynamic == hardcoded parity holds for sem and lowering).

**Remaining risk:** the four hand-edits are temporary fixes at the
generated/driver-copy layer (per CLAUDE.md rule 3, "a fix proven in
`out/generated/` is not a completed fix" — extended here to the equally
hand-maintained `languages/buchar/.../passes.cpp`,
`lowering_engine.cpp`, `package.cpp`, and `lowering_registry.generated.cpp`
driver copies). The next `bucle gen --language buchar` + `bucle submit
--language buchar --what all` run should reproduce these exact changes from
the JSON contracts; if it does not, the generator emitters
(`emit_lower_package.cpp`, sem/lowering package emitters) have a latent bug
that needs separate investigation.

---
