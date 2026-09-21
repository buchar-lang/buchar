<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Pascalli language completeness — L2 partial: R2-2

**R2-2 — Grammar + AST**

New keyword `TK_RECORD` introduced; `TK_DOT` already existed (2004).

Grammar additions (canonical sources in `languages/pascalli/grammar/modules/`):

- `pascalli_types.bgsyn`: `<field_declaration_item>` rule parses
  `<identifier> ':' <type_specification> ';'` into `FieldDeclarationItemASTNode(IDENT, TYPE)`
  with role `field_name_declaration` on the IDENT. `<record_type_spec>` rule parses
  `'record' <field_declaration_item>+ 'end'` into `RecordTypeSpecificationASTNode(FIELDS)`
  using the same DUP-based sequence pattern as `<type_alias_declaration>`.
  `<type_specification>` gained a `<record_type_spec>` alternative, making inline record
  types valid everywhere a type spec is expected.
- `pascalli_arithmetics.bgsyn`: `'.'` alternative added to `<after_ident_operand_forking>`
  creates `FieldAccessASTNode(RECORD_VAR, FIELD_NAME, role=field_element_rhs)`.
  New `<field_access_continuation>` rule chains `.field` accesses for nested records,
  mirroring the `<subscript_continuation>` pattern.
- `pascalli_statements.bgsyn`: `'.'` alternative added to `<after_ident_statement_forking>`
  creates `FieldAccessASTNode(role=field_assignment_lhs)` with optional continuation
  chain, then completes an `AssignmentStatementASTNode`.

AST additions (`languages/pascalli/ast/pascalli_ast.json`):

- `pascalli_types` batch: `RecordTypeSpecificationASTNode (FIELDS)`,
  `FieldDeclarationItemASTNode (IDENT, TYPE)`
- `pascalli_values` batch: `FieldAccessASTNode (RECORD_VAR, FIELD_NAME, role)`

Generated and submitted: lexer, parser, AST.

Validated: zero-warning release build; `run_sem.py` → OK (40 tests, unchanged);
`bucle parse --print-ast` confirmed correct AST shape for record type declaration,
field declaration items with `role=field_name_declaration`, and `p.x := 10`
producing `FieldAccessASTNode(role=field_assignment_lhs)`.

---
