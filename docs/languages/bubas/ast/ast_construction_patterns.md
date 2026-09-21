<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUBAS AST Construction Patterns

BUBAS grammar embeds AST assembler actions directly in `.bgsyn` rules. The
patterns are shaped by BASIC source structure and by the four-register
ASTComputer model.

## Source Files

* `languages/bubas/grammar/modules/*.bgsyn`
* `languages/bubas/ast/bubas_ast.json`
* `docs/references/frontend/ast_assembler_instruction_set.md`

## Sequence Lists

BUBAS uses `SequenceItemASTNode` for:

* program line lists
* statements on a line
* print sequences
* DEF FN parameters
* function arguments
* array dimensions and indices

The standard pattern is head/tail construction:

```text
CREATE SequenceItemASTNode
SET ITEM
PUSH head
DUP tail
append with head in RC and new tail in RD
drop tail
```

## Line-Oriented Root

`<program>` skips leading blank lines, parses one or more `<program_line>`
rules, then wraps the sequence in `ProgramBlockASTNode`.

Each `<program_line>` creates:

```text
ProgramLineASTNode(LINE_NUMBER, STATEMENTS)
```

This shape is consumed by state-machine lowering.

## Type Switch Pattern

Every `<identifier>` immediately parses `<type_switch>`:

```text
'$'   -> StringTypeASTNode
empty -> NumericTypeASTNode
```

The result is attached as `IdentifierASTNode.TYPE`. This lets lowering choose
numeric or string paths without a full semantic type pass.

## Unified Expression Pattern

`<expression>`, `<numeric_expression>`, and `<string_expression>` share the same
hierarchy. Node kind and `TYPE` child determine runtime interpretation later.

Operator precedence is represented by nested `UnaryOperatorASTNode` and
`BinaryOperatorASTNode` values. `+` can mean numeric add or string concat.

## Subscript and Slice Pattern

BUBAS has two related postfix patterns:

* `<subscript_continuation>` for LET targets and numeric array indices
* `<subscript_or_slice_opt>` plus `bubas_strings.bgsyn` rules for general
  expression postfixes

The latter can produce either `ArrayAccessASTNode` or `StringSliceASTNode`
depending on the presence of `to`.

## Statement Pattern

Statement rules create one typed node per BASIC statement. Control-flow
statements carry line-number target nodes rather than resolved block labels;
state-machine lowering later resolves line numbers into dispatch behavior.
