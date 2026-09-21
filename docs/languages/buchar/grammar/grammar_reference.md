<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR Grammar Reference

This page summarizes BUCHAR grammar rules by module. See the source files for
the exact assembler snippets and generated AST fields.

## Root

| Rule | Purpose | AST Result |
| --- | --- | --- |
| `<program_body>` | sequence of top-level declarations | `ProgramASTNode(DECLS)` |
| `<start>` | parse entry | program body |

## Declarations

| Rule | Purpose | AST Result |
| --- | --- | --- |
| `<uses_decl>` | `import a.b.name [as alias];` | `UsesDeclarationASTNode` |
| `<module_decl>` | `module a.b.name;` | `ModuleDeclarationASTNode` |
| `<initialization_block>` | module initialization block | `InitializationBlockASTNode` |
| `<finalization_block>` | module finalization block | `FinalizationBlockASTNode` |
| `<let_decl>` | immutable value declaration | `LetValueDeclASTNode`, `GroupedValueDeclASTNode`, or `TupleUnpackASTNode` |
| `<expr_decl>` | symbolic expression declaration | `ExpressionDeclASTNode` |
| `<var_decl>` | mutable value or tuple declaration | `VarValueDeclASTNode`, `GroupedValueDeclASTNode`, or `TupleUnpackASTNode` |
| `<def_decl>` | runtime function | `DefFunctionDeclASTNode` |
| `<basedim_decl>` | base dimension declaration | `BasedimDeclASTNode` |
| `<dim_decl>` | dimension alias declaration | `DimDeclASTNode` |
| `<unit_decl>` | scaled unit declaration | `UnitDeclASTNode` |
| `<prefix_decl>` | dimension prefix declaration | `PrefixDeclASTNode` |
| `<using_decl>` | dimension-system scope | `UsingDeclASTNode` |
| `<rules_decl>` | conversion rules | `RulesDeclASTNode` and `ConversionRuleASTNode` |
| `<type_decl>` | record type or type alias declaration | `TypeDeclASTNode` |
| `<top_decl>` | top-level dispatcher | one declaration node |

## Types

| Rule | Purpose | AST Result |
| --- | --- | --- |
| `<type_expr>` | all type forms | primitive, collection, function, or physical quantity type node |
| `<quantity_size_opt>` | optional fixed quantity-array size | `QuantityArrayTypeASTNode` when present |
| `<array_size_opt>` | optional static-array dimensions | `StaticArrayTypeASTNode` when present |
| `<string_capacity_opt>` | optional fixed byte capacity after `string` | `FixedStringTypeASTNode` when present |

Current type forms include primitive types, `string[N]`, `array[T]`,
`array[T, n1, n2, ...]`, `dynarray[T, extent, ...]`, `view[T]`, `list[T]`, `set[T]`, `tuple[...]`,
`def(...) -> T`, `quantity[dim_expr]`, `quantity[dim_expr, n]`, and bare
dimension expressions such as `length` or `newton / meter`.

`array[T, ...]` is the static dense-array form. `dynarray[T, extent, ...]` is
the owning runtime-resizable form and accepts integer extent expressions;
semantic analysis rejects bare ambiguous dynamic-storage forms. List and set
constructors use `list[T](...)` and `set[T](...)`; dynamic arrays are created by
their typed declaration/initializer path rather than a call constructor.

A character literal is written `'x'` and lexes to its own terminal, `TK_CHARLIT`,
which the grammar matches with the `&` placeholder exactly as `@` matches
`TK_STRING` (BUCHAR/1-38). Before that phase `'...'` was a second delimiter
producing `TK_STRING`, so `'abc'` was a string; it is now a character literal
whose payload semantics requires to be one character. The grammar does not
constrain the length - a length error is a source-located semantic diagnostic
(SG1), which is what lets it name the literal and point at it.

`string[a..b](s)` is an expression, not a type: the `string` keyword followed by
the same `<slice_spec_list>` that `view[T, ...](src)` uses and a mandatory
parenthesized source. Semantics accepts exactly one range spec (`a..b`, `a..`,
`..b`, or `..`), so `string[N]` without a source remains the fixed-capacity type
form.

## Expressions

| Rule | Purpose | AST Result |
| --- | --- | --- |
| `<primary_expr>` | literals, identifiers, constructors, tuple/grouping, array literal, symbolic ops | expression node |
| `<postfix_expr>` | calls, members, and subscripts | `CallASTNode`, `MemberExprASTNode`, `SubscriptASTNode` |
| `<expr_sequence>` | comma-separated expression chain | `SequenceItemASTNode` |
| `<unary_expr>` through `<expr>` | operator precedence | `UnaryOpASTNode`, `BinaryOpASTNode` |

Array literals use `[expr, ...]`. Because each element is a full expression,
nested literals such as `[[a, b, c], [t, h, u]]` parse as an `ArrayLiteralASTNode`
whose elements are themselves `ArrayLiteralASTNode`s. Full static-array
initializer validation and lowering are separate from parsing.

## Statements

| Rule | Purpose | AST Result |
| --- | --- | --- |
| `<stmt>` | statement dispatcher | one statement/expression node |
| `<postfix_stmt>` | expression-led statements | assignment, augmented assignment, call/expression statement, tuple assignment |
| `<if_stmt>` | conditional block | `IfASTNode` |
| `<while_stmt>` | while loop | `WhileASTNode` |
| `<for_stmt>` | range loop | `ForASTNode` and `RangeExprASTNode` |
| `<return_stmt>` | function return | `ReturnASTNode` |
| `<match_stmt>` | match/case | `MatchASTNode` and `CaseItemASTNode` |
| `<rebase_stmt>` | mutable unit-system conversion block | `RebaseDeclASTNode` |
| `<show_stmt>` | display-only unit-system conversion block | `ShowDeclASTNode` |

## Dimensions and Symbolics

Dimension grammar builds `DimNameASTNode`, `DimBinaryOpASTNode`, and
`DimPowerASTNode`. Symbolic grammar builds `Sym*ASTNode` forms for `@d`,
`@simplify`, `@expand`, `@factor`, `@canonical`, `@int`, `@substitute`,
`@series`, `@init`, `@text`, `@latex`, `@units`, and `@dimension`.

## Prediction and Recovery

The current grammar uses `predict`/`predict!` for disjoint type and statement
forks, `cut` after committed declaration prefixes, and
`recover(';', '::')` at statement-list boundaries. These markers keep dynamic
and generated hardcoded parsing aligned while producing localized multi-error
diagnostics. They do not change the AST of correct input.
