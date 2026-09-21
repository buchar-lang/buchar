<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Pascalli Syntax to AST Mapping

This page maps major Pascalli grammar forms to AST nodes. The complete node
contract is in `languages/pascalli/ast/pascalli_ast.json`.

## Source Files

* `languages/pascalli/grammar/modules/*.bgsyn`
* `languages/pascalli/ast/pascalli_ast.json`

## Top-Level Forms

| Syntax / Rule | AST Node | Key Fields |
| --- | --- | --- |
| `program Name; ... .` | `ProgramDeclarationASTNode` | `NAME`, `USES`, `DECLARATIONS`, `MAIN` |
| `unit Name; ... .` | `UnitDeclarationASTNode` | `NAME`, `USES`, `INTERFACE`, `IMPLEMENTATION`, `INITIALIZATION`, `FINALIZATION` |
| `uses A, B;` | `UsesClauseASTNode` | `UNITS` |
| declaration sequences | `SequenceItemASTNode` | `ITEM`, `NEXT` |

## Declarations

| Syntax / Rule | AST Node | Key Fields |
| --- | --- | --- |
| `const X = value;` | `ConstDeclarationItemASTNode` | `IDENT`, `VALUE` |
| `var a, b: T;` | `VarDeclarationItemASTNode` | `IDENTIFIERS`, `TYPE` |
| `type Name = T;` | `TypeAliasDeclarationItemASTNode` | `IDENT`, `TYPE` |
| `procedure P(...); ...` | `ProcedureDeclarationASTNode` | `IDENT`, `PARAMETERS`, `IMPLEMENTATION` |
| `function F(...): T; ...` | `FunctionDeclarationASTNode` | `IDENT`, `PARAMETERS`, `RETURNTYPE`, `IMPLEMENTATION` |
| `label ...` | `LabelDeclarationBlockASTNode` | `LABELS` |

## Statements

| Syntax / Rule | AST Node | Key Fields |
| --- | --- | --- |
| `begin ... end` | `CompoundStatementASTNode` | `STATEMENTS` |
| `x := y` | `AssignmentStatementASTNode` | `LHS`, `RHS` |
| `P(...)` / bare `P` | `ProcedureCallStatementASTNode` | `CALLEE`, `ARGUMENTS` |
| `goto L` | `GotoStatementASTNode` | `LABEL` |
| `L: statement` | `LabelEntryPointASTNode` | `LABEL`, `STATEMENT` |
| `new(p)` | `NewStmtASTNode` | `POINTER_VAR` |
| `dispose(p)` | `DisposeStmtASTNode` | `POINTER_VAR` |

## Expressions

| Syntax / Rule | AST Node | Key Fields / Scalars |
| --- | --- | --- |
| identifier | `IdentifierASTNode` | `identifier`, `role` |
| number | `NumberASTNode` | `value`, `text` |
| string | `StringASTNode` | `text` |
| boolean | `BooleanASTNode` | `value` |
| unary op | `UnaryOperatorASTNode` | `oper`, `OPERAND` |
| binary op | `BinaryOperatorASTNode` | `oper`, `LHS`, `RHS` |
| function call | `FunctionCallASTNode` | `CALLEE`, `ARGUMENTS` |
| `a[i]` | `ArrayAccessASTNode` | `ARRAY_VAR`, `INDEX`, `role` |
| `r.f` | `FieldAccessASTNode` | `RECORD_VAR`, `FIELD_NAME`, `role` |
| `p^` | `DereferenceASTNode` | `POINTER`, `role` |
| `@x` | `AddressOfASTNode` | `VARIABLE` |
| `nil` | `NilLiteralASTNode` | none |

## Types

| Syntax / Rule | AST Node | Key Fields |
| --- | --- | --- |
| scalar type name | `TypeSpecificationItemASTNode` | `tname` |
| `array [low..high] of T` | `ArrayTypeSpecificationASTNode` | `LOW`, `HIGH`, `ELEMENT_TYPE` |
| `record ... end` | `RecordTypeSpecificationASTNode` | `FIELDS` |
| enum `(A, B, C)` | `EnumTypeASTNode` | `VALUES` |
| enum value | `EnumValueASTNode` | `IDENT` |
| subrange `0..9` | `SubrangeTypeASTNode` | `LOW`, `HIGH` |
| pointer `^T` | `PointerTypeASTNode` | `ELEMENT_TYPE` |
| `procedure(...)` type | `ProcedureTypeSpecASTNode` | `PARAMETERS` |
| `function(...): T` type | `FunctionTypeSpecASTNode` | `PARAMETERS`, `RETURN_TYPE` |
| `set of T` | `SetTypeSpecASTNode` | `ELEMENT_TYPE` |
| set literal | `SetLiteralASTNode` | `ELEMENTS` |
| set range element | `SetElementRangeASTNode` | `LOW`, `HIGH` |

## Control Flow

| Syntax / Rule | AST Node | Key Fields |
| --- | --- | --- |
| `if` | `IfStatementASTNode` | `CONDITION`, `THEN_BRANCH`, `ELSE_BRANCH` |
| `case` | `CaseStatementASTNode` | `VALUE`, `CASE_ITEMS`, `OTHERWISE` |
| case item | `CaseStatementItemASTNode` | `SELECTORS`, `STATEMENT` |
| `while` | `WhileStatementASTNode` | `CONDITION`, `BODY` |
| `repeat` | `RepeatStatementASTNode` | `BODY`, `CONDITION` |
| `break` / `continue` | `LoopControlStatementASTNode` | `type` |
| `for` | `ForStatementASTNode` | `VARIABLE`, `INITIALIZATION`, `CONDITION`, `STEP_VALUE`, `BODY` |
