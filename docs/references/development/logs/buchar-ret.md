<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR-RET — `void` return type, `return` strictness, and caller assignment type checking

**Commits:** multiple (2026-06-08 – 2026-06-09)

Four-step phase adding semantic strictness to BUCHAR's return statements and
typed variable declarations. Each step was validated with full `run_compile.py`
+ `run_sem.py` parity before the next step began.

**Step 1 — Grammar:** `void` promoted from internal-only to user-declarable.
`<type_expr>` extended with `'void'` alternative; `<return_stmt>` factored
into `'return' <return_stmt_tail>` with LL(1) fork so bare `return;` (sugar
for `return void;`) is accepted. Both spellings produce identical
`ReturnASTNode{VALUE=unset}`. Regenerated + submitted lexer/parser.

**Step 2 — Missing-return check:** `hook_buchar_check_function_returns` (wired
postorder on `DefFunctionDeclASTNode`) does a recursive reachability analysis
over the `BODY` chain; skipped when declared return type is `void`.
Goldens: `t75_def_fn_missing_return`, `t76_def_fn_exhaustive_return`.

**Step 3 — Return-type checking:** `hook_buchar_check_return_type` (wired on
`ReturnASTNode`) walks the scope chain to the enclosing routine and enforces
void/non-void legality and type compatibility via `buchar_types_compatible`.
Fixed a latent core bug exposed by the new check: `type_matches_name` treated
`"integer"`/`"real"` as literal names rather than kind-based categories,
causing `n * 2` (int param) to infer as `float`. Fixed by adding kind-based
checks in `src/compiler/sem/helpers.cpp`. Goldens: `t77–t81`.

**Step 3 blocker fix (infrastructure) — Language-specific literal type names:**
`impl_sem_infer_number_type_and_const` was hardcoding `"integer"`/`"real"` as
literal type names, breaking BUCHAR's `"int"`/`"float"`. Fixed by adding
`literalIntTypeName`/`literalRealTypeName` to `SemanticNamePolicy` and
`sem::Context`; populated before passes run (hardcoded: via `pm.semanticContext()`;
dynamic: before + save/restore around `sem={}`). Generator bakes these into
`semantic_registry.generated.cpp` at codegen time — zero JSON I/O at runtime.
Also fixed `buchar_types_compatible`: moved `PhysicalQuantity` dimensional
check before the name check (so `joule` matches `quantity[kg*m^2*s^-2]`); added
`PhysicalQuantity ← Integer/Real → true` rule (numeric literal takes on declared
unit by contract); removed now-redundant `Integer&&Integer` shortcut.

**Step 4 — Caller-side assignment type check:** Added type-compatibility check
to `hook_buchar_propagate_name_type` for the typed-declaration branch (when
`TYPE` child is present and `VALUE` initializer exists). Reuses the same
`buchar_types_compatible`/`buchar_report_type_mismatch` pair already used by
grouped declarations and tuple unpacking. Type-inferred (`:=`) and parameter
declarations are correctly excluded. Goldens: `t82_typed_decl_compat` (positive),
`t83_typed_decl_mismatch` (expect-error). 74/74 compile harness + `run_sem.py` OK.

**Key files:**
`languages/buchar/sem/src/json_hooks.cpp`,
`languages/buchar/sem/buchar_sem.json`,
`src/compiler/sem/helpers.cpp`,
`src/compiler/sem/ops/sem_ops.cpp`,
`src/compiler/sem/execution.cpp`,
`src/compiler/sem/interpreter.cpp`,
`src/compiler/sem/package.cpp` (+ `.hpp`),
`src/gen/emit_init_wiring.cpp`,
all three `semantic_registry.generated.cpp` (generated + submitted).

---
