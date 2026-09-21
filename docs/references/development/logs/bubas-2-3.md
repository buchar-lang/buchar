<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUBAS-1/2/3 — Grammar, AST, and assembler snippets — complete

Three phases delivered together.

**BUBAS-1 — Grammar completeness and correctness:**
- Renamed root grammar file to `bubas.bgsyn`; replaced PASCALLI module includes with
  BUBAS-specific includes; fixed `<start>` to reference `<program>`.
- Added all missing rules: `<identifier>`, `<line_number>`, `<print_sequence>`,
  `<print_element>`, `<step_value_controller>`, `<parameter_list>`.
- Fixed all grammar bugs: binary operator assembler pattern (operator-node-first at
  every expression level), `<unary_expression>` pass-through, `<numeric_function_call>`
  ARG wiring, `<string_factor>` identifier case, `<string_expression>` concatenation,
  `<if_statement>` terminator.
- Decisions recorded: D1 `;`/`,` separators (no AT/TAB); D2 zero-or-more parameters;
  D3 user-defined string FN supported; D4 dedicated `LineNumberASTNode`; D5 `$` suffix
  handled in semantic pass (no lexer change).

**BUBAS-2 — AST node system revision:**
- Rewrote `bubas_ast.json`: four batches matching grammar files
  (`bubas_values`, `bubas_arithmetics`, `bubas_strings`, `bubas_statements`).
- Added: `LineNumberASTNode`, `ProgramBlockASTNode`, `ProgramLineASTNode`,
  `AssignmentASTNode`, `PrintStatementASTNode`, `PrintExpressionItemASTNode`,
  `PrintSeparatorItemASTNode`, `InputStatementASTNode`, `NextStatementASTNode`,
  `ReturnStatementASTNode`, `FunctionDeclarationASTNode`, `DimStatementASTNode`,
  `StopStatementASTNode`.
- Fixed field names: `GotoStatementASTNode`/`GosubStatementASTNode` `LINE` → `TARGET`;
  `ForStatementASTNode` → `VARIABLE`, `FROM`, `TO`, `STEP` (dropped `BODY`).
- Removed PASCALLI remnants: `TernaryOperatorASTNode`, `ProgramDeclarationASTNode`,
  `CompoundStatementASTNode`, parameter block nodes.

**BUBAS-3 — AST Assembler snippet verification:**
- Systematic cross-check of every CREATE/SETNODE/SET instruction against AST JSON —
  all field names consistent.
- One bug found and fixed: `<fn_call>` and `<def_fn_statement>` used bare `$` + `POP`
  (bare `$` does not push); corrected to `<identifier>` in both rules.

**Validated:** grammar and AST are internally consistent; parse validation pending
BUBAS-4 (code generation and CMake wiring).

---
