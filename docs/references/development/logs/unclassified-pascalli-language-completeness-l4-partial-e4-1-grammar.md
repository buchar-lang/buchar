<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Pascalli language completeness — L4 partial: E4-1 (grammar + AST nodes)

`languages/pascalli/grammar/modules/pascalli_types.bgsyn`:

Six new keyword alternatives in `<type_specification>` — all produce
`TypeSpecificationItemASTNode(tname=<keyword>)`, exactly mirroring the existing
`'integer'`/`'real'`/`'boolean'`/`'string'` pattern:
`'char'`, `'byte'`, `'shortint'`, `'word'`, `'longword'`, `'cardinal'`.

New `<enum_type_spec>` rule producing `EnumTypeASTNode(VALUES)` where VALUES is a
`SequenceItemASTNode` chain, each item pointing to an `EnumValueASTNode(IDENT)`.
The `'('` starter is unambiguous — no existing alternative begins with `'('`.
Grammar action uses only `SETNODEB`/`SETNODEC` (no `SETNODEA`); stack push/pop
choreography handles the 4-node construction within the 3-register limit.
`<enum_type_spec>` wired as an alternative in `<type_specification>`.

`languages/pascalli/ast/pascalli_ast.json`: `EnumTypeASTNode` (VALUES child) and
`EnumValueASTNode` (IDENT child) added to `pascalli_types` batch.

Regenerated and submitted: AST, parser, lexer (`char`/`byte`/`shortint`/`word`/
`longword`/`cardinal`/`new`-adjacent keywords now reserved by the generated lexer).

Validated: parse smoke test confirms `type Color = (Red, Green, Blue)` produces the
correct `EnumTypeASTNode` + three-item `SequenceItemASTNode` chain with
`role=enum_value_declaration` on each identifier. Sub-integer type variable declarations
parse correctly via `TypeSpecificationItemASTNode`. `run_sem.py` → OK (48 tests).

---
