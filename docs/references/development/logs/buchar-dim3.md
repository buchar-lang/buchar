<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR-DIM3 — Use-before-declaration and self-reference detection

**Commit:** ec055e8

`collect_decls` hoists all declarations in a scope before `resolve_names` runs,
so `let x = k / m;` placed before `k` and `m` are declared silently compiled.

**Design:** a new `check_forward_refs` pass runs between `resolve_names` and
`resolve_builtins`. It does its own complete preorder AST walk, stamping each
declaration with a monotonically increasing `declOrder` counter as it is first
encountered. An identifier is an error if its symbol's `declOrder == -1`
(not yet reached) or if the symbol is in the `inProgress` set (own initializer
cycle — self-reference detection).

**`Symbol::declOrder`** (new field, `include/bucle/compiler/sem/symbol.hpp`):
`int declOrder = -1`. Set by the check pass; `-1` means unseen.

**Node-type handlers** in `check_forward_refs_walk` (`json_hooks.cpp`):
- `LetValueDeclASTNode` / `VarValueDeclASTNode` — stamp NAME, recurse TYPE + VALUE
- `LetSymbolicDeclASTNode` — stamp NAME, recurse FORMALS + RESULT_TYPE + BODY
- `ForASTNode` — stamp loop variable; recurse RANGE without it in `inProgress`; then recurse BODY with it out of `inProgress`
- `TupleUnpackASTNode` — walk TARGETS chain via `collect_seq_items`, stamp each symbol, recurse TYPE + VALUE
- `GroupedValueDeclASTNode` — walk NAMES chain, stamp each symbol, recurse TYPE + VALUES
- `IdentifierASTNode` — skip `isExternal` symbols (module imports); otherwise check `declOrder` and `inProgress`

**Parity:** `buchar_control_panel.cpp` registers the alias `check-forward-refs`
and inserts it into the default pass plan between `resolve-names` and
`resolve-builtins`. Both dynamic and hardcoded pipelines produce identical
diagnostics.

**Tests:**
- `t112_use_before_decl` — `let x: float = k / m;` before `k`, `m` declared → two errors
- `t113_self_ref_decl` — `let x: float = x + 1;` → self-reference error

---
