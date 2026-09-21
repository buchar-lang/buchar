<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUBAS Grammar Reference

This page summarizes BUBAS grammar rules by module. See source files for exact
AST assembler instructions.

## Source Files

* `languages/bubas/grammar/bubas.bgsyn`
* `languages/bubas/grammar/modules/*.bgsyn`

## Program Structure

| Rule | Purpose | AST Result |
| --- | --- | --- |
| `<program>` | full program with leading blank lines allowed | `ProgramBlockASTNode(LINES)` |
| `<program_line>` | one numbered line plus trailing newline(s) | `ProgramLineASTNode(LINE_NUMBER, STATEMENTS)` |
| `<statement_sequence>` | colon-separated statements on one line | `SequenceItemASTNode` list |
| `<line_number>` | numeric BASIC line number | `LineNumberASTNode(value)` |

## Statements

| Rule | Purpose | AST Result |
| --- | --- | --- |
| `<statement>` | statement dispatcher | one of the statement nodes below |
| `<let_statement>` | `LET target = expression` | `AssignmentASTNode(TARGET, VALUE)` |
| `<print_statement>` | `PRINT` with optional sequence | `PrintStatementASTNode(SEQUENCE)` |
| `<print_sequence>` | output sequence | `SequenceItemASTNode` list |
| `<print_element>` | expression or separator | `PrintExpressionItemASTNode` or `PrintSeparatorItemASTNode` |
| `<input_statement>` | `INPUT variable` | `InputStatementASTNode(TARGET)` |
| `<if_statement>` | `IF expression THEN statements` | `IfStatementASTNode(CONDITION, THEN_BRANCH)` |
| `<for_statement>` | `FOR var = from TO to [STEP step]` | `ForStatementASTNode` |
| `<next_statement>` | `NEXT var` | `NextStatementASTNode(VARIABLE)` |
| `<goto_statement>` | `GOTO line` | `GotoStatementASTNode(TARGET)` |
| `<gosub_statement>` | `GOSUB line` | `GosubStatementASTNode(TARGET)` |
| `<return_statement>` | `RETURN` | `ReturnStatementASTNode` |
| `<def_fn_statement>` | `DEF FN name(params)=expr` | `FunctionDeclarationASTNode` |
| `<dim_statement>` | `DIM a(dim,...)` | `DimStatementASTNode` |
| `<stop_statement>` | `STOP` | `StopStatementASTNode` |

## Values and Expressions

| Rule | Purpose | AST Result |
| --- | --- | --- |
| `<identifier>` | identifier plus type switch | `IdentifierASTNode(identifier, TYPE)` |
| `<type_switch>` | `$` string suffix or empty numeric default | `StringTypeASTNode` or `NumericTypeASTNode` |
| `<number>` | numeric literal | `NumberASTNode(value, text)` |
| `<expression>` | unified expression entry | expression node |
| `<or_expression>` / `<and_expression>` | boolean layers | `BinaryOperatorASTNode` |
| `<not_expression>` | unary `not` | `UnaryOperatorASTNode` |
| `<relational_expression>` | comparisons | `BinaryOperatorASTNode` |
| `<additive_expression>` | `+` / `-` | `BinaryOperatorASTNode` |
| `<multiplicative_expression>` | `*` / `/` | `BinaryOperatorASTNode` |
| `<unary_expression>` | unary `+` / `-` | `UnaryOperatorASTNode` |
| `<power_expression>` | `^` | `BinaryOperatorASTNode` |
| `<primary>` | leaves, builtins, identifiers, strings, groups | value/function/access nodes |

`<numeric_expression>` and `<string_expression>` are aliases for
`<expression>`. Type distinction is carried by AST node kind and identifier
`TYPE` child, then interpreted during lowering.

## Builtins, Functions, Arrays, and Slices

| Rule | Purpose | AST Result |
| --- | --- | --- |
| `<numeric_function_call>` | numeric builtin with numeric argument | `NumericUnaryFunctionASTNode` |
| `<string_arg_numeric_function_call>` | `VAL` / `CODE` | `StringArgNumericFunctionASTNode` |
| `<string_function_call>` | `CHR$` / `STR$` | `StringUnaryFunctionASTNode` |
| `<fn_call>` | user `FN` call | `FunctionCallASTNode` |
| `<fn_argument_list>` | function call arguments | `SequenceItemASTNode` list |
| `<dim_argument_list>` | array dimensions/subscripts | `SequenceItemASTNode` list |
| `<subscript_or_slice_opt>` | optional `(...)` or `[...]` postfix | array access or string slice |
| `<string_subscript_content>` | interior of subscript/slice postfix | `ArrayAccessASTNode` or `StringSliceASTNode` |

Numeric builtins parsed by `<numeric_unary_function>` include `ABS`, `ACS`,
`ASN`, `ATN`, `COS`, `EXP`, `INT`, `LN`, `SGN`, `SIN`, `SQR`, and `TAN`.
