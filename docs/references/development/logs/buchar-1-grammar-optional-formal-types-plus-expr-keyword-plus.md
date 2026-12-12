<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/1 - Grammar: optional formal types + `expr` keyword + `:` result annotation

**Commit:** `6a673eec` (2026-06-17)

**Summary:** Three coordinated grammar changes completing SEX-1.
(1) `<formal_type_opt>` sub-rule added to `buchar_declarations.bgsyn`; `<formal_list>`
rewritten to use it, making `: type_expr` optional per parameter — `FormalParamASTNode.TYPE`
is null when no annotation is given.
(2) `'expr'` keyword alternative added to `<type_expr>` in `buchar_types.bgsyn`,
producing `PrimitiveTypeASTNode(name="expr")` for the bare symbolic expression type.
(3) Fixed `block_integrity_pass.cpp` and `.hpp` omission from `manifest.json`
(`handwritten.sources`, `handwritten.headers`, `handwrittenBuildFiles`) so the
generated `buchar_init.cmake` correctly includes them.

**Changes:**

- `languages/buchar/grammar/modules/buchar_declarations.bgsyn` — added `<formal_type_opt>`;
  rewrote `<formal_list>` (optional types, linked-list unchanged).
- `languages/buchar/grammar/modules/buchar_types.bgsyn` — added `'expr'` alternative
  before `<dim_expr>` in `<type_expr>`.
- `languages/buchar/manifest.json` — added `block_integrity_pass.cpp` to
  `handwritten.sources` and `handwrittenBuildFiles`; added `block_integrity_pass.hpp`
  to `handwritten.headers`.
- 59 generated files regenerated and submitted (lexer, parser, sem package, cmake init).

**Generated files regenerated:** Yes — 59 files via `bucle gen/submit`.

**Validated:** `python tests/buchar/harness/run_compile.py` — 171/171 OK.

**Remaining risk:** SEX-2 (semantic SymbolicExpr propagation) is the next required
phase before symbolic calls can be type-checked.

---
