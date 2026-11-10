<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Pascalli Grammar Reference

This page summarizes Pascalli grammar rules by module. See the source files for
the exact AST assembler instructions.

## Source Files

* `languages/pascalli/grammar/pascalli.bg`
* `languages/pascalli/grammar/modules/*.bg`

## Root

| Rule | Purpose | Result |
| --- | --- | --- |
| `<start>` | top-level parse entry | accepts `<program_sequence> '.'` or `<unit_sequence> '.'` |

## Values

| Rule | Purpose | AST Result |
| --- | --- | --- |
| `<identifier>` | identifier token | `IdentifierASTNode(identifier=..., role maybe later)` |
| `<number>` | numeric literal | `NumberASTNode(value, text)` |
| `<string>` | string literal | `StringASTNode(text)` |
| `<true>` / `<false>` | boolean literals | `BooleanASTNode(value)` |
| `<cvalue>` | constant-like selector value | alias over literal/identifier forms |
| `<lvalue>` / `<rvalue>` | expression aliases | currently routed through expression/value grammar |

## Expressions

| Rule | Purpose | AST Result |
| --- | --- | --- |
| `<operand>` | leaves, unary operators, set literal, address-of, nil, grouping | value node, `UnaryOperatorASTNode`, `SetLiteralASTNode`, `AddressOfASTNode`, `NilLiteralASTNode` |
| `<after_ident_operand_forking>` | identifier postfix in expression context | function call, array access, field access, dereference, or variable operand |
| `<subscript_continuation>` | chained array access | nested `ArrayAccessASTNode` |
| `<field_access_continuation>` | chained record field access | nested `FieldAccessASTNode` |
| `<set_literal>` | set literal `[...]` | `SetLiteralASTNode` |
| `<set_element>` | set element or range | expression node or `SetElementRangeASTNode` |
| `<term>` | multiplicative precedence | `BinaryOperatorASTNode` |
| `<simple_expression>` | additive precedence | `BinaryOperatorASTNode` |
| `<expression>` | relational precedence | `BinaryOperatorASTNode` |

Operators represented by `BinaryOperatorASTNode.oper` include `*`, `/`, `div`,
`mod`, `and`, shifts, `+`, `-`, `or`, `xor`, comparisons, and `in`.

## Statements

| Rule | Purpose | AST Result |
| --- | --- | --- |
| `<statement>` | statement dispatcher | one of the statement nodes below |
| `<after_ident_statement_forking>` | identifier-led statement disambiguation | assignment, call, label entry, array/field/deref assignment, bare call |
| `<compound_statement>` | `begin ... end` block | `CompoundStatementASTNode(STATEMENTS)` |
| `<goto_statement>` | `goto label` | `GotoStatementASTNode(LABEL)` |
| `<new_statement>` | `new(p)` | `NewStmtASTNode(POINTER_VAR)` |
| `<dispose_statement>` | `dispose(p)` | `DisposeStmtASTNode(POINTER_VAR)` |
| `<pointer_variable_reference>` | `new`/`dispose` operand: `p`, `c^.next`, `a[i]`, `r.p`, `pp^` | the identifier, or the selector chain with its outermost link in lvalue role |

Identifier-led statement parsing is a key noncontextual trick: after an
identifier, the next token determines the shape (`:=`, `(`, `:`, `[`, `.`, `^`,
or empty).

## Declarations and Units

| Rule | Purpose | AST Result |
| --- | --- | --- |
| `<program_declaration>` | `program Name;` | `ProgramDeclarationASTNode(NAME)` |
| `<program_body>` | declaration list plus main compound statement | fills `DECLARATIONS` and `MAIN` |
| `<uses_clause>` | `uses A, B;` | `UsesClauseASTNode(UNITS)` |
| `<program_sequence>` | full program | program node with optional `USES` |
| `<unit_declaration>` | `unit Name;` | `UnitDeclarationASTNode(NAME)` |
| `<interface_section>` | unit interface section | `InterfaceSectionASTNode` |
| `<implementation_section>` | unit implementation section | `ImplementationSectionASTNode` |
| `<initialization_section>` | optional unit initialization | `CompoundStatementASTNode` |
| `<finalization_section>` | optional unit finalization | `CompoundStatementASTNode` |
| `<unit_sequence>` | full unit | `UnitDeclarationASTNode` with section children |

## Procedures, Functions, and Parameters

| Rule | Purpose | AST Result |
| --- | --- | --- |
| `<procedure_declaration>` | procedure declaration/body/header | `ProcedureDeclarationASTNode` |
| `<function_declaration>` | function declaration/body/header | `FunctionDeclarationASTNode` |
| `<routine_implementation>` | `forward`, `external`, or declarations plus body | implementation sequence |
| `<param_variables_sequence>` | comma-separated parameter names | `SequenceItemASTNode` list |
| `<param_declaration_item>` | value/`var`/`const`/`out` parameter | `ParamDeclarationItemASTNode(mode, IDENTIFIERS, TYPE)` |
| `<param_list>` | parenthesized parameter block | `ParamDeclarationBlockASTNode` |
| `<argument_list>` | call arguments | `SequenceItemASTNode` list |

## Types

| Rule | Purpose | AST Result |
| --- | --- | --- |
| `<type_specification>` | all type forms | scalar type item or specific type node |
| `<record_type_spec>` | `record ... end` | `RecordTypeSpecificationASTNode(FIELDS)` |
| `<enum_type_spec>` | `(A, B, C)` | `EnumTypeASTNode(VALUES)` |
| `<subrange_type_spec>` | `low..high` | `SubrangeTypeASTNode(LOW, HIGH)` |
| `<type_alias_declaration>` | `type Name = T;` block | `TypeAliasDeclarationBlockASTNode` |
| `<field_declaration_item>` | record field | `FieldDeclarationItemASTNode` |

Type forms include scalar names, user-defined aliases, arrays, records, enums,
subranges, pointers, procedure/function types, and sets.

## Conditionals and Loops

| Rule | Purpose | AST Result |
| --- | --- | --- |
| `<if_statement>` | `if ... then ... [else ...]` | `IfStatementASTNode` |
| `<case_statement>` | `case ... of ... [otherwise ...] end` | `CaseStatementASTNode` |
| `<while_statement>` | `while ... do ...` | `WhileStatementASTNode` |
| `<repeat_statement>` | `repeat ... until ...` | `RepeatStatementASTNode` |
| `<loop_control_statement>` | `break` / `continue` | `LoopControlStatementASTNode(type)` |
| `<for_statement>` | `for i := a to/down to b do ...` | `ForStatementASTNode` |

## Variable, Constant, and Label Blocks

| Module | Rules | AST Result |
| --- | --- | --- |
| constants | `<const_declaration_item>`, `<const_declaration>` | `ConstDeclarationItemASTNode`, `ConstDeclarationBlockASTNode` |
| variables | `<variables_sequence>`, `<var_declaration_item>`, `<var_declaration>` | `VarDeclarationItemASTNode`, `VarDeclarationBlockASTNode` |
| labels | `<label_declaration>` | `LabelDeclarationBlockASTNode` |
