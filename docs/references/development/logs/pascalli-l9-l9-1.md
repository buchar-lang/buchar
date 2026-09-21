<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# PASCALLI/L9/L9-1 - Grammar + AST JSON: `uses` clause and `UsesClauseASTNode`

**Commit:** `f7f38c57` (2026-05-18)
*Commit: post-8f78c81 (L9-1)*

**Goal achieved:** Parser produces `UsesClauseASTNode` for `uses A, B;` and attaches it
to `ProgramDeclarationASTNode.USES`. All other passes see the new node but ignore it.

**Files changed (canonical sources):**

- `languages/pascalli/ast/pascalli_ast.json` — added `UsesClauseASTNode` (field: `UNITS`
  child) to `pascalli_declarations` group; added `USES` child field to
  `ProgramDeclarationASTNode`.
- `languages/pascalli/grammar/modules/pascalli_declarations.bgsyn` — added `<uses_clause>`
  rule (`'uses' identifier [',' identifier]* ';'` → `UsesClauseASTNode` via
  `SequenceItemASTNode` linked list, each identifier role `uses_unit_name`);
  modified `<program_sequence>` with optional `[ <uses_clause> ]` that attaches the
  node to `program.USES`.

**Generated files regenerated:**
- `bucle gen --language pascalli` regenerated all artifacts.
- `bucle submit --language pascalli --what ast` → `languages/pascalli/ast/`
- `bucle submit --language pascalli --what lexer` → `languages/pascalli/lexer/`
  (`TK_USES` keyword added to lexer spec).
- `bucle submit --language pascalli --what parser` → `languages/pascalli/parser/`

**Validated:**
- `cmake --build out\build\clang-release-win -- -j 1` → clean build.
- `pascalli parse` on `uses Foo, Bar;` → AST shows `UsesClauseASTNode` under `USES`,
  two `IdentifierASTNode` nodes with role `uses_unit_name`.
- `pascalli parse` on a program without `uses` → no `USES` node, existing parse unchanged.
- `python tests/harness/python/run_sem.py` → OK.

**Remaining risk:** None for L9-1. L9-2 (BUCLE semantic model) is the next step.

---
