<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUBAS AST Node Reference

This reference lists BUBAS AST nodes by batch. Field names and kinds are defined
in `languages/bubas/ast/bubas_ast.json`.

## Values

| Node | Fields |
| --- | --- |
| `IdentifierASTNode` | scalar `identifier`, scalar `role`, child `TYPE` |
| `NumberASTNode` | scalar `value`, scalar `text` |
| `StringASTNode` | scalar `text` |
| `StringTypeASTNode` | none |
| `NumericTypeASTNode` | none |
| `RandomNumberASTNode` | none |
| `ArrayAccessASTNode` | child `ARRAY_VAR`, child `INDEX`, scalar `role` |
| `LineNumberASTNode` | scalar `value` |
| `SequenceItemASTNode` | child `ITEM`, child `NEXT` |

## Arithmetic and Calls

| Node | Fields |
| --- | --- |
| `UnaryOperatorASTNode` | scalar `oper`, child `OPERAND` |
| `BinaryOperatorASTNode` | scalar `oper`, child `LHS`, child `RHS` |
| `NumericUnaryFunctionASTNode` | scalar `name`, child `ARG` |
| `FunctionCallASTNode` | child `CALLEE`, child `ARGUMENTS` |
| `StringArgNumericFunctionASTNode` | scalar `name`, child `ARG` |

## Strings

| Node | Fields |
| --- | --- |
| `StringUnaryFunctionASTNode` | scalar `name`, child `ARG` |
| `StringSliceASTNode` | child `STRING`, child `FROM`, child `TO_BOUND` |

## Statements and Program Structure

| Node | Fields |
| --- | --- |
| `ProgramBlockASTNode` | child `LINES` |
| `ProgramLineASTNode` | child `LINE_NUMBER`, child `STATEMENTS` |
| `AssignmentASTNode` | child `TARGET`, child `VALUE` |
| `PrintStatementASTNode` | child `SEQUENCE` |
| `PrintExpressionItemASTNode` | child `EXPRESSION` |
| `PrintSeparatorItemASTNode` | scalar `separator` |
| `InputStatementASTNode` | child `TARGET` |
| `IfStatementASTNode` | child `CONDITION`, child `THEN_BRANCH` |
| `ForStatementASTNode` | child `VARIABLE`, child `FROM`, child `TO`, child `STEP` |
| `NextStatementASTNode` | child `VARIABLE` |
| `GotoStatementASTNode` | child `TARGET` |
| `GosubStatementASTNode` | child `TARGET` |
| `ReturnStatementASTNode` | none |
| `FunctionDeclarationASTNode` | child `NAME`, child `PARAMETERS`, child `BODY` |
| `DimStatementASTNode` | child `IDENT`, child `DIMENSIONS` |
| `StopStatementASTNode` | none |

## Lowering-Relevant Nodes

The BUBAS lowering path depends especially on:

* `ProgramBlockASTNode` for state-machine entry
* `ProgramLineASTNode` and `LineNumberASTNode` for dispatch blocks
* `GotoStatementASTNode`, `GosubStatementASTNode`, and `ReturnStatementASTNode`
* `ForStatementASTNode` and `NextStatementASTNode`
* `IdentifierASTNode.TYPE` for numeric/string behavior
* `ArrayAccessASTNode` and `DimStatementASTNode` for arrays
* `StringSliceASTNode` for currently skipped slice-related work
