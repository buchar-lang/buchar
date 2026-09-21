<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR-MATCH-BODY — BlockIntegrityPass restoration + no-empty-body contract

**Commit:** (pending)

**Summary:** Language contract locked: all block constructs with an explicit
closing `'.'` (`using`, `initialization`, `finalization`, `def`, `for`, `show`,
`rebase`) require a non-empty body. Empty bodies (`construct: .`) are a parse
error. `<body_opt>` and `<else_body_opt>` remain only for `case`/`else` arms
inside `match` (which use implicit closure with no per-arm `'.'`).

Outcome of the exploration: a `<block_body_either>` approach was prototyped and
worked for t174/t178/t179 but introduced a dynamic/hardcoded parity gap for the
top-level constructs (t175–t177, t180) because the LL(1) error-recovery paths
diverge before BlockIntegrityPass is reached. Empty-body support for those
constructs is therefore deferred until both parsers share the same error-recovery
layer.

**Changes:**

- `languages/buchar/grammar/modules/buchar_statements.bgsyn` —
  `<for_stmt>`, `<rebase_stmt>`, `<show_stmt>` use original `<stmt_list> '.'`
  single-action pattern; `<body_opt>` comment narrowed to case/else only.

- `languages/buchar/grammar/modules/buchar_declarations.bgsyn` —
  `<initialization_block>`, `<finalization_block>`, `<using_decl>`, `<block_body>`,
  `<def_decl>` all use original `<stmt_list> '.'` single-action pattern.

- `languages/buchar/sem/src/block_integrity_pass.cpp` — All null-BODY checks
  active: `UsingDeclASTNode`, `InitializationBlockASTNode`,
  `FinalizationBlockASTNode`, `DefFunctionDeclASTNode`, `ShowDeclASTNode`,
  `RebaseDeclASTNode`, `ForASTNode`, `TypeDeclASTNode`. Added `read_scalar`
  helper for scalar-name fields (`system_name`, `target_name`). These checks
  fire consistently from both pipelines via BlockIntegrityPass (semantic layer,
  not parser).

- `tests/buchar/sem/t183–t190` — Removed (empty-body tests for the above
  constructs, rendered invalid by the no-empty-body contract).

- `out/generated/languages/buchar/parser/…` — Regenerated and submitted.

**Generated files regenerated:** Yes — `bucle gen --language buchar`, then
`bucle submit --language buchar --what parser,lexer`.

**Validated:** Dev and stable release presets built clean. Harness: 0 FAIL,
1 SKIP (t191 empty case arm — valid, no stdout golden), harness exits 0.

**Remaining risk:** t175–t177, t180–t181 retain `harness.skip` (LL(1)
parser-level parity gap for top-level construct missing-dot recovery). This is
an inherent parser implementation difference, not a semantic issue.

---
