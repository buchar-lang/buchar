<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR AST Construction Patterns

BUCHAR grammar snippets follow the normal BGSYN AST assembler model: tokens and
children are consumed by a grammar rule and assembled into generated AST nodes.

## Sequence Chains

BUCHAR uses chain nodes instead of vector fields. Declarations and generic
expression sequences use `SequenceItemASTNode`. Call arguments use
`ArgItemASTNode`. Statement blocks use `StmtItemASTNode`.

## Identifier Roles

`IdentifierASTNode` carries `name` and `role`. Roles are used by semantic and
lowering passes to distinguish declarations, assignment targets, function
callees, and value references.

## Postfix Expressions

Calls, member access, and subscripts are parsed as postfix suffixes over a base
expression. Subscript indices are stored in the `INDICES` child as a sequence,
so both `a[i]` and `a[i, j]` use the same AST node.

## Static Array Syntax

Static-array type dimensions are stored on `StaticArrayTypeASTNode.DIMS`.
Array literals are `ArrayLiteralASTNode(ELEMENTS)`. Nested initializers parse as
nested array literal nodes; semantic shape validation is not a grammar concern.
