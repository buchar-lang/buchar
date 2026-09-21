<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Pascalli AST Construction Patterns

Pascalli grammar embeds AST assembler actions directly in `.bgsyn` rules. These
patterns are useful when modifying grammar or debugging wrong AST shape.

## Source Files

* `languages/pascalli/grammar/modules/*.bgsyn`
* `languages/pascalli/ast/pascalli_ast.json`
* `docs/references/frontend/ast_assembler_instruction_set.md`

## Sequence Lists

Many grammar rules build source-order lists with `SequenceItemASTNode`:

```text
create head item
push head
dup tail
repeat append by setting tail.NEXT = newTail
drop tail
attach head to parent
```

Used for declarations, statements, parameters, arguments, enum values, set
elements, `uses` unit lists, and unit section declarations.

## Identifier Forking

Identifier-led syntax is factored to stay noncontextual:

* expression context uses `<after_ident_operand_forking>`
* statement context uses `<after_ident_statement_forking>`

The next token determines whether the identifier becomes a variable operand,
function call, procedure call, assignment target, label entry, array access,
field access, or pointer dereference.

## Role Annotation

Grammar actions set `IdentifierASTNode.role` before semantic analysis. Semantic
passes use these roles to avoid guessing intent from tree position alone.

Examples:

| Role | Meaning |
| --- | --- |
| `program_name` | program declaration identifier |
| `unit_name` | unit declaration identifier |
| `uses_unit_name` | unit named in a `uses` clause |
| `procedure_name` / `function_name` | routine declaration |
| `procedure_callee` / `func_callee` | call site |
| `variable_assignment_lhs` | scalar assignment target |
| `variable_operand_rhs` | identifier expression |
| `array_base` / `record_base` / `pointer_base` | base of access node |
| `field_name` | record field identifier |
| `enum_value_declaration` | enum value declaration |

## Token Seeding

Rules use `PUSHTOKEN` and `POPTOKEN*` around declaration and statement keywords
or operators so generated AST nodes retain useful source locations.

## Chained Access

Array, field, and pointer access are represented as explicit AST nodes:

* `a[i][j]` becomes nested `ArrayAccessASTNode`
* `r.inner.x` becomes nested `FieldAccessASTNode`
* `p^` becomes `DereferenceASTNode`

Statement-context access may promote `role` from RHS to LHS before creating
`AssignmentStatementASTNode`.

## Routine Implementations

Procedure/function bodies are stored as a sequence under `IMPLEMENTATION`.
`forward` and `external` are represented by a sequence containing a
`StringASTNode` marker with text `forward` or `external`.
