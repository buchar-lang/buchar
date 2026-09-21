<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUBAS AST to BIR Rules Reference

## Sources of Truth

* `languages/bubas/lowering/bubas_lower.json`
* `languages/bubas/lowering/src/package.cpp`
* `languages/bubas/lowering/src/lowering_engine.cpp`
* `languages/bubas/lowering/src/bubas_lower_ops.cpp`
* `src/compiler/lowering/ops/lower_ops.cpp`

## Node Mapping

| AST node | Mode | Lowering op or visitor behavior | Main inputs |
| --- | --- | --- | --- |
| `ProgramBlockASTNode` | stmt | `lower_sm_program` | `LINES` |
| `ProgramLineASTNode` | stmt | `lower_sequence_stmts` | `STATEMENTS` |
| `NumberASTNode` | expr | `emit_f64_const` | scalar `value` |
| `StringASTNode` | expr | `lower_bubas_string_literal` | scalar `text` |
| `IdentifierASTNode` | expr | `lower_bubas_identifier` | `identifier`, `role`, `TYPE` child |
| `UnaryOperatorASTNode` | expr | `emit_f64_unary` | `oper`, `OPERAND` |
| `BinaryOperatorASTNode` | expr | `lower_bubas_binary_op` | `oper`, `LHS`, `RHS` |
| `AssignmentASTNode` | stmt | `lower_bubas_assign` | `TARGET`, `VALUE` |
| `PrintStatementASTNode` | stmt | `lower_basic_print` | `SEQUENCE`, print runtime helper names |
| `StopStatementASTNode` | stmt | `lower_basic_stop` | none |
| `IfStatementASTNode` | stmt | `lower_basic_if` | `CONDITION`, `THEN_BRANCH` |
| `GotoStatementASTNode` | stmt | `lower_sm_goto` | `TARGET` |
| `GosubStatementASTNode` | stmt | `lower_sm_gosub` | `TARGET` |
| `ReturnStatementASTNode` | stmt | `lower_sm_return` | none |
| `ForStatementASTNode` | stmt | `lower_sm_for` | `VARIABLE`, `FROM`, `TO`, `STEP` |
| `NextStatementASTNode` | stmt | `lower_sm_next` | `VARIABLE` |
| `DimStatementASTNode` | stmt | `lower_bubas_dim` | `IDENT`, `DIMENSIONS` |
| `ArrayAccessASTNode` | expr | `lower_bubas_array_access` | `ARRAY_VAR`, `INDEX`, `role` |
| `StringUnaryFunctionASTNode` | expr | `lower_bubas_string_unary_fn` | `name`, `ARG` |
| `StringArgNumericFunctionASTNode` | expr | `lower_bubas_string_arg_numeric_fn` | `name`, `ARG` |
| `FunctionDeclarationASTNode` | stmt | `lower_bubas_def_fn` | `NAME`, `PARAMETERS`, `BODY` |
| `FunctionCallASTNode` | expr | `lower_bubas_fn_call` | `CALLEE`, `ARGUMENTS` |
| `InputStatementASTNode` | stmt | `lower_bubas_input` | `TARGET` |
| `NumericUnaryFunctionASTNode` | expr | `lower_bubas_numeric_unary_fn` | `name`, `ARG` |
| `RandomNumberASTNode` | expr | `lower_bubas_rnd` | none |

## State-Machine Program Shape

`ProgramBlockASTNode` lowering:

1. collects numbered lines;
2. creates `main`;
3. allocates `pc`, GOSUB stack, and stack pointer;
4. pre-scans `FOR` / `NEXT`;
5. creates dispatch, check, done, and line blocks;
6. fills dispatch and check blocks;
7. lowers each line's statements;
8. writes fall-through `pc` updates;
9. branches entry to dispatch after all lazy allocas have been emitted.

See `docs/languages/bubas/bubas_state_machine.md` for the detailed control-flow
shape and dominator rationale.

## Value Model

Numeric values are lowered as `f64`. Boolean-style results are represented as
`f64` values `0.0` and `1.0` after comparison conversion. String values are
runtime-managed `i8*` handles to BUBAS string objects. `bubas::lowering::Context::isStr`
tracks whether each expression node produced a string value.
