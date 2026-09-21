<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Pascalli AST to BIR Rules Reference

## Sources of Truth

* `languages/pascalli/lowering/pascalli_lower.json`
* `languages/pascalli/lowering/src/package.cpp`
* `languages/pascalli/lowering/src/lowering_engine.cpp`
* `src/compiler/lowering/ops/lower_ops.cpp`

## Node Mapping

| AST node | Mode | Lowering op | Main inputs |
| --- | --- | --- | --- |
| `ProgramDeclarationASTNode` | stmt | `lower_program` | `DECLARATIONS`, `MAIN` |
| `UnitDeclarationASTNode` | stmt | `lower_unit` | `NAME`, `IMPLEMENTATION`, `INITIALIZATION`, `FINALIZATION` |
| `ProcedureDeclarationASTNode` | stmt | `lower_routine_decl` | `IDENT`, `PARAMETERS`, `IMPLEMENTATION`, routine kind `Procedure` |
| `FunctionDeclarationASTNode` | stmt | `lower_routine_decl` | `IDENT`, `PARAMETERS`, `IMPLEMENTATION`, `RETURNTYPE`, routine kind `Function` |
| `VarDeclarationBlockASTNode` | stmt | `lower_sequence_stmts` | `VARIABLES` |
| `VarDeclarationItemASTNode` | stmt | `alloca_decl_idents` | `IDENTIFIERS` |
| `CompoundStatementASTNode` | stmt | `lower_sequence_stmts` | `STATEMENTS` |
| `AssignmentStatementASTNode` | stmt | `lower_assign` | `LHS`, `RHS` |
| `ProcedureCallStatementASTNode` | stmt | `lower_call_stmt` | `CALLEE`, `ARGUMENTS`, read/write runtime tables |
| `IfStatementASTNode` | stmt | `lower_if` | `CONDITION`, `THEN_BRANCH`, `ELSE_BRANCH` |
| `WhileStatementASTNode` | stmt | `lower_while` | `CONDITION`, `BODY` |
| `RepeatStatementASTNode` | stmt | `lower_repeat` | `BODY`, `CONDITION` |
| `ForStatementASTNode` | stmt | `lower_for` | `VARIABLE`, `INITIALIZATION`, `CONDITION`, `BODY`, `STEP_VALUE` |
| `LoopControlStatementASTNode` | stmt | `lower_loop_ctrl` | `type` |
| `CaseStatementASTNode` | stmt | `lower_case` | `VALUE`, `CASE_ITEMS`, `SELECTORS`, `STATEMENT`, `OTHERWISE` |
| `GotoStatementASTNode` | stmt | `emit_goto` | `LABEL` |
| `LabelEntryPointASTNode` | stmt | `lower_label_entry` | `LABEL`, `STATEMENT` |
| `NumberASTNode` | expr | `emit_number_const` | scalar `value` and semantic type |
| `StringASTNode` | expr | `emit_const_cstr` | scalar `text` |
| `BooleanASTNode` | expr | `emit_const_i1` | scalar `value` |
| `IdentifierASTNode` | expr | `load_symbol_value` | `role`, semantic symbol, optional `InputLn` runtime |
| `UnaryOperatorASTNode` | expr | `emit_unary_op` | `oper`, `OPERAND`, semantic type |
| `BinaryOperatorASTNode` | expr | `emit_binary_op` | `oper`, `LHS`, `RHS`, semantic types |
| `FunctionCallASTNode` | expr | `emit_call` | `CALLEE`, `ARGUMENTS`, semantic call binding |
| `ArrayAccessASTNode` | expr | `lower_array_access` | `ARRAY_VAR`, `INDEX`, `role` |
| `FieldAccessASTNode` | expr | `lower_field_access` | `RECORD_VAR`, `FIELD_NAME`, `role` |
| `DereferenceASTNode` | expr | `lower_deref` | `POINTER`, `role` |
| `AddressOfASTNode` | expr | `lower_address_of` | `VARIABLE` |
| `NilLiteralASTNode` | expr | `lower_nil` | none |
| `SetLiteralASTNode` | expr | `lower_set_literal` | `ELEMENTS` |
| `NewStmtASTNode` | stmt | `lower_new_stmt` | `POINTER_VAR` |
| `DisposeStmtASTNode` | stmt | `lower_dispose_stmt` | `POINTER_VAR` |

## Traversal Rule

Expression nodes are lowered post-order so child values are already in
`LoweringContext::val`. Statement nodes lower children explicitly through the
statement and expression callbacks. This is why statement ops such as
`lower_assign`, `lower_if`, and `lower_program` receive child field names instead
of precomputed BIR values.

## BIR Shape

Pascalli lowering emits:

* `main` for programs;
* BIR functions for procedures and functions;
* `alloca`, `load`, and `store` for local variables and parameters;
* typed constants for integers, reals, booleans, strings, nil, and sets;
* BIR branches and conditional branches for structured control flow;
* label blocks and unconditional branches for `goto`;
* runtime helper declarations for `write`, `writeln`, `read`, and `readln`;
* unit init/finalization calls through `lower_program` and `lower_unit`.
