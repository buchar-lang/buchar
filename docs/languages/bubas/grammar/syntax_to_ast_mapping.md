<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUBAS Syntax to AST Mapping

This page maps major BUBAS grammar forms to AST nodes. The complete node
contract is in `languages/bubas/ast/bubas_ast.json`.

## Source Files

* `languages/bubas/grammar/modules/*.bgsyn`
* `languages/bubas/ast/bubas_ast.json`

## Program Structure

| Syntax / Rule | AST Node | Key Fields |
| --- | --- | --- |
| full source | `ProgramBlockASTNode` | `LINES` |
| numbered line | `ProgramLineASTNode` | `LINE_NUMBER`, `STATEMENTS` |
| line number | `LineNumberASTNode` | `value` |
| lists | `SequenceItemASTNode` | `ITEM`, `NEXT` |

## Statements

| Syntax / Rule | AST Node | Key Fields |
| --- | --- | --- |
| `LET a = expr` | `AssignmentASTNode` | `TARGET`, `VALUE` |
| `PRINT ...` | `PrintStatementASTNode` | `SEQUENCE` |
| print expression item | `PrintExpressionItemASTNode` | `EXPRESSION` |
| print separator `;` / `,` | `PrintSeparatorItemASTNode` | scalar `separator` |
| `INPUT a` | `InputStatementASTNode` | `TARGET` |
| `IF cond THEN ...` | `IfStatementASTNode` | `CONDITION`, `THEN_BRANCH` |
| `FOR a = from TO to [STEP s]` | `ForStatementASTNode` | `VARIABLE`, `FROM`, `TO`, `STEP` |
| `NEXT a` | `NextStatementASTNode` | `VARIABLE` |
| `GOTO n` | `GotoStatementASTNode` | `TARGET` |
| `GOSUB n` | `GosubStatementASTNode` | `TARGET` |
| `RETURN` | `ReturnStatementASTNode` | none |
| `DEF FN f(args)=expr` | `FunctionDeclarationASTNode` | `NAME`, `PARAMETERS`, `BODY` |
| `DIM a(dim,...)` | `DimStatementASTNode` | `IDENT`, `DIMENSIONS` |
| `STOP` | `StopStatementASTNode` | none |

## Expressions

| Syntax / Rule | AST Node | Key Fields / Scalars |
| --- | --- | --- |
| identifier | `IdentifierASTNode` | `identifier`, `role`, `TYPE` |
| identifier `$` | `IdentifierASTNode` plus `StringTypeASTNode` | `TYPE` |
| numeric identifier | `IdentifierASTNode` plus `NumericTypeASTNode` | `TYPE` |
| number | `NumberASTNode` | `value`, `text` |
| string literal | `StringASTNode` | `text` |
| `RND` | `RandomNumberASTNode` | none |
| unary op | `UnaryOperatorASTNode` | `oper`, `OPERAND` |
| binary op | `BinaryOperatorASTNode` | `oper`, `LHS`, `RHS` |
| numeric builtin | `NumericUnaryFunctionASTNode` | `name`, `ARG` |
| `VAL` / `CODE` | `StringArgNumericFunctionASTNode` | `name`, `ARG` |
| `CHR$` / `STR$` | `StringUnaryFunctionASTNode` | `name`, `ARG` |
| `FN name(args)` | `FunctionCallASTNode` | `CALLEE`, `ARGUMENTS` |
| array access | `ArrayAccessASTNode` | `ARRAY_VAR`, `INDEX`, `role` |
| string slice | `StringSliceASTNode` | `STRING`, `FROM`, `TO_BOUND` |

## Type and Role Notes

BUBAS uses explicit type child nodes instead of a rich semantic type pass:

* `StringTypeASTNode` means an identifier has `$` suffix.
* `NumericTypeASTNode` means the suffix is absent.

The lowering layer uses these AST facts to choose numeric or string behavior.
