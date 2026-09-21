<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Pascalli language completeness — L6 partial: E6-1 (grammar + AST)

`languages/pascalli/ast/pascalli_ast.json`: two new nodes added to the `pascalli_types`
batch — `ProcedureTypeSpecASTNode` (PARAMETERS child) and `FunctionTypeSpecASTNode`
(PARAMETERS child, RETURN_TYPE child).

`languages/pascalli/grammar/modules/pascalli_types.bgsyn`: two new alternatives in
`<type_specification>`:

- `'procedure'` + inline `[ <param_list> ]` optional → `ProcedureTypeSpecASTNode`.
- `'function'` + inline `[ <param_list> ]` optional + `':'` + `<type_specification>` →
  `FunctionTypeSpecASTNode`.

Design note: the roadmap described a separate `<proc_type_param_list>` rule with an
empty alternative. In practice, this grammar's alternative syntax does not support
epsilon (empty) productions — every alternative must start with at least one token or
non-terminal. A separate rule therefore cannot express the no-parens case. The inline
`[<param_list>]` optional group handles both cases (with and without parentheses)
without requiring an epsilon production.

`<param_list>` (not `<procedure_param_list>` / `<function_param_list>`) is used because
both of the latter consume a trailing separator (`;` and `:` respectively), which would
silently eat tokens that belong to outer context.

`bucle gen --language pascalli` + `submit --what all` (no `--clean`): AST, parser,
lexer, sem, lowering, init artifacts all regenerated and submitted.

Parse smoke tests confirmed correct AST shape:

- `type Handler = procedure(x: integer);` → `ProcedureTypeSpecASTNode` with
  `PARAMETERS` holding one `ParamDeclarationItemASTNode` (x: integer).
- `type Comparator = function(a, b: integer): boolean;` → `FunctionTypeSpecASTNode`
  with `PARAMETERS` (a, b: integer) and `RETURN_TYPE` (boolean).

Release build clean; `run_sem.py` → OK (60 tests, no regressions).

---
