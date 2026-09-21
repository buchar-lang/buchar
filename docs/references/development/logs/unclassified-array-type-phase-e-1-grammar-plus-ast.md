<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Array type — Phase E-1: Grammar + AST

Added `array[low..high] of T` type syntax and `a[i]` subscript access to the
grammar and AST contract.

Grammar changes (stable canonical sources):

- `pascalli_types.bgsyn` — added `array '[' <number> '..' <number> ']' 'of' <type_specification>`
  alternative; creates `ArrayTypeSpecificationASTNode` with `LOW`, `HIGH`, `ELEMENT_TYPE` children
- `pascalli_arithmetics.bgsyn` — added `'['` alternative to `<after_ident_operand_forking>`;
  creates `ArrayAccessASTNode` (role `array_element_rhs`) for use in expressions
- `pascalli_statements.bgsyn` — added `'['` alternative to `<after_ident_statement_forking>`;
  creates `ArrayAccessASTNode` (role `array_assignment_lhs`) as LHS of an assignment

AST contract:

- `pascalli_ast.json` — added `ArrayAccessASTNode` (ARRAY_VAR child, INDEX child, role scalar)
  to `pascalli_values` batch; added `ArrayTypeSpecificationASTNode` (LOW, HIGH, ELEMENT_TYPE
  children) to `pascalli_types` batch

Also fixed two submit-workflow bugs discovered during this phase:

- `src/tools/bucle/commands/submit_command.cpp` — changed `--clean` option `default_value`
  from `"true"` to `"false"` and hard-coded default to `false`; manifest now controls the
  default and `--clean` is opt-in at the CLI level
- `src/core/cppgen/emit_init_wiring.cpp` — removed hardcoded `json_hooks.cpp` line from
  cmake fragment emitter (the file has been empty since F-2)
- `languages/pascalli/manifest.json` — set `submit.clean: false` to prevent the init
  artifact's `"to": "."` destination from erasing the entire stable language tree on submit

Generated and submitted: AST, lexer, parser, sem, lower, init (no-clean submit).
Validated: zero-warning release build; `run_sem.py` → OK (28 tests).

---
