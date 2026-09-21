<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Pascalli language completeness — L7 partial: E7-1 (grammar, AST, and decl_is_forward fix)

Three grammar modules edited (canonical sources):

`languages/pascalli/grammar/modules/pascalli_types.bgsyn` — new `'set' 'of'
<type_specification>` alternative in `<type_specification>`, producing a
`SetTypeSpecASTNode` with `ELEMENT_TYPE` child.

`languages/pascalli/grammar/modules/pascalli_arithmetics.bgsyn` — three additions:

- `'in'` added to `<binary_operands_relational>`, producing `BinaryOperatorASTNode`
  with `oper = "in"` at relational precedence (same tier as `=`, `<>`, `<`, etc.).
- Three new rules: `<set_element>` (expression optionally followed by `'..'`
  expression → `SetElementRangeASTNode`), `<set_element_list>` (comma-separated
  sequence of set elements, same linked-list pattern as enum and record),
  `<set_literal>` (`'['` optional `<set_element_list>` `']'` → `SetLiteralASTNode`
  with `ELEMENTS` child; empty `[]` leaves `ELEMENTS` null).
- `<set_literal>` added as an alternative in `<operand>` (between `'nil'` and
  `<identifier>`). No conflict with array subscript `[` because that form only
  appears in `<after_ident_operand_forking>`, which is entered only after an
  identifier has already been consumed.

`languages/pascalli/ast/pascalli_ast.json` — three nodes added to `pascalli_types`
batch: `SetTypeSpecASTNode` (`ELEMENT_TYPE`), `SetLiteralASTNode` (`ELEMENTS`),
`SetElementRangeASTNode` (`LOW`, `HIGH`).

`languages/pascalli/sem/src/passes.cpp` — bug fix in `decl_is_forward`: field name
corrected from `"IMPL"` to `"IMPLEMENTATION"` to match the AST field as set by the
grammar (`SETNODEB IMPLEMENTATION RA`). This was a silent no-op that disabled E6-4
enforcement; now `isForward` is set correctly and the mismatch diagnostic fires.

Regeneration: `bucle gen --language pascalli` succeeded. Submitted with
`bucle submit --language pascalli --what ast`, `--what lexer`, `--what parser`.
Sem was deliberately NOT submitted to preserve the hand-written `passes.cpp`.

Release build clean (34 targets); `run_sem.py` → OK (72 tests, no regressions).

---
