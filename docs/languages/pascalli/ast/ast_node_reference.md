<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Pascalli AST Node Reference

This reference lists Pascalli AST nodes by batch. Field names and kinds are
defined in `languages/pascalli/ast/pascalli_ast.json`.

## Values and Expressions

| Node | Fields |
| --- | --- |
| `IdentifierASTNode` | scalar `identifier`, scalar `role` |
| `NumberASTNode` | scalar `value`, scalar `text` |
| `StringASTNode` | scalar `text` |
| `BooleanASTNode` | scalar `value` |
| `ArrayAccessASTNode` | child `ARRAY_VAR`, child `INDEX`, scalar `role` |
| `FieldAccessASTNode` | child `RECORD_VAR`, child `FIELD_NAME`, scalar `role` |
| `DereferenceASTNode` | child `POINTER`, scalar `role` |
| `AddressOfASTNode` | child `VARIABLE` |
| `NilLiteralASTNode` | none |
| `UnaryOperatorASTNode` | scalar `oper`, child `OPERAND` |
| `BinaryOperatorASTNode` | scalar `oper`, child `LHS`, child `RHS` |
| `FunctionCallASTNode` | child `CALLEE`, child `ARGUMENTS` |

## Top-Level and Declarations

| Node | Fields |
| --- | --- |
| `ProgramDeclarationASTNode` | `NAME`, `USES`, `DECLARATIONS`, `MAIN` |
| `UnitDeclarationASTNode` | `NAME`, `USES`, `INTERFACE`, `IMPLEMENTATION`, `INITIALIZATION`, `FINALIZATION` |
| `InterfaceSectionASTNode` | `DECLARATIONS` |
| `ImplementationSectionASTNode` | `DECLARATIONS` |
| `UsesClauseASTNode` | `UNITS` |
| `SequenceItemASTNode` | `ITEM`, `NEXT` |
| `ConstDeclarationItemASTNode` | `IDENT`, `VALUE` |
| `ConstDeclarationBlockASTNode` | `CONSTANTS` |
| `VarDeclarationItemASTNode` | `IDENTIFIERS`, `TYPE` |
| `VarDeclarationBlockASTNode` | `VARIABLES` |
| `LabelDeclarationBlockASTNode` | `LABELS` |
| `LabelEntryPointASTNode` | `LABEL`, `STATEMENT` |

## Routines and Parameters

| Node | Fields |
| --- | --- |
| `ProcedureDeclarationASTNode` | `IDENT`, `PARAMETERS`, `IMPLEMENTATION` |
| `FunctionDeclarationASTNode` | `IDENT`, `PARAMETERS`, `RETURNTYPE`, `IMPLEMENTATION` |
| `ProcedureCallStatementASTNode` | `CALLEE`, `ARGUMENTS` |
| `ParamDeclarationItemASTNode` | scalar `mode`, `IDENTIFIERS`, `TYPE` |
| `ParamDeclarationBlockASTNode` | `PARAMETERS` |

## Statements and Control Flow

| Node | Fields |
| --- | --- |
| `CompoundStatementASTNode` | `STATEMENTS` |
| `AssignmentStatementASTNode` | `LHS`, `RHS` |
| `GotoStatementASTNode` | `LABEL` |
| `NewStmtASTNode` | `POINTER_VAR` |
| `DisposeStmtASTNode` | `POINTER_VAR` |
| `IfStatementASTNode` | `CONDITION`, `THEN_BRANCH`, `ELSE_BRANCH` |
| `CaseStatementItemASTNode` | `SELECTORS`, `STATEMENT` |
| `CaseStatementASTNode` | `VALUE`, `CASE_ITEMS`, `OTHERWISE` |
| `WhileStatementASTNode` | `CONDITION`, `BODY` |
| `RepeatStatementASTNode` | `BODY`, `CONDITION` |
| `LoopControlStatementASTNode` | scalar `type` |
| `ForStatementASTNode` | `VARIABLE`, `INITIALIZATION`, `CONDITION`, `STEP_VALUE`, `BODY` |

## Types

| Node | Fields |
| --- | --- |
| `TypeSpecificationItemASTNode` | scalar `tname` |
| `ArrayTypeSpecificationASTNode` | `LOW`, `HIGH`, `ELEMENT_TYPE` |
| `TypeAliasDeclarationItemASTNode` | `IDENT`, `TYPE` |
| `TypeAliasDeclarationBlockASTNode` | `ALIASES` |
| `RecordTypeSpecificationASTNode` | `FIELDS` |
| `FieldDeclarationItemASTNode` | `IDENT`, `TYPE` |
| `PointerTypeASTNode` | `ELEMENT_TYPE` |
| `EnumTypeASTNode` | `VALUES` |
| `EnumValueASTNode` | `IDENT` |
| `SubrangeTypeASTNode` | `LOW`, `HIGH` |
| `ProcedureTypeSpecASTNode` | `PARAMETERS` |
| `FunctionTypeSpecASTNode` | `PARAMETERS`, `RETURN_TYPE` |
| `SetTypeSpecASTNode` | `ELEMENT_TYPE` |
| `SetLiteralASTNode` | `ELEMENTS` |
| `SetElementRangeASTNode` | `LOW`, `HIGH` |

## Role Fields

Several nodes carry scalar `role` strings so semantic passes can distinguish
syntactically identical identifiers by position. Examples include
`program_name`, `uses_unit_name`, `procedure_name`, `function_name`,
`variable_assignment_lhs`, `variable_operand_rhs`, `array_assignment_lhs`,
`field_name`, `pointer_base`, and `enum_value_declaration`.
