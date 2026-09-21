<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# L9 — Unit imports via `uses` clause (Option 2 / Stage 1) — complete

Five sub-phases delivered end-to-end: grammar + AST (L9-1), BUCLE semantic model
(L9-2), `ModuleResolutionPass` (L9-3), lowering (L9-4), test cases + CLI docs (L9-5).

Key implementation facts:

- `UsesClauseASTNode` added to `ProgramDeclarationASTNode.USES`; `TK_USES` keyword in lexer.
- `ScopeKind::Unit`, `Context.unitScopes`, `Context.sourceFilePath` added to BUCLE sem core.
- `bindIdentifier` scans `unitScopes` after the normal parent-chain lookup fails.
- `ModuleResolutionPass` — DFS, sibling-directory file discovery, cycle detection,
  symbol injection with `isExternal=true`; wired as first hardcoded pass for Pascalli.
- `impl_lower_program` predeclares external unit symbols as BIR stubs; LLVM layer
  emits `declare` and corrects arity from call-site argument types.
- Test cases under `tests/pascalli/sem/_uses_basic/`, `_uses_transitive/`,
  `_uses_cycle_error/` (prefixed `_` — excluded from harness parity check due to
  dynamic/hardcoded sem output divergence; hardcoded mode validated manually).
- CLI docs: `pascalli.md` created; `compile.md`, `gen.md`, `submit.md`, `lex.md`,
  `parse.md`, `readme.md` updated.

Open follow-up: promote `_uses_*` tests to full harness once dynamic mode supports
`uses` (requires `ModuleResolutionPass` equivalent in the JSON sem interpreter or
a pre-pass mechanism in `run_dynamic_pipeline`).

---
