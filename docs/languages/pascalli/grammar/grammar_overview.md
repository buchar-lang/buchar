<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Pascalli Grammar Overview

Pascalli grammar is split into one root file and twelve feature modules. The
root start rule accepts either a program or a unit:

```text
<start> = <program_sequence> '.' , <unit_sequence> '.' ;
```

## Source Files

* `languages/pascalli/grammar/pascalli.bg`
* `languages/pascalli/grammar/modules/pascalli_arithmetics.bg`
* `languages/pascalli/grammar/modules/pascalli_conditionals.bg`
* `languages/pascalli/grammar/modules/pascalli_constants.bg`
* `languages/pascalli/grammar/modules/pascalli_declarations.bg`
* `languages/pascalli/grammar/modules/pascalli_labels.bg`
* `languages/pascalli/grammar/modules/pascalli_loops.bg`
* `languages/pascalli/grammar/modules/pascalli_parameters.bg`
* `languages/pascalli/grammar/modules/pascalli_procedures.bg`
* `languages/pascalli/grammar/modules/pascalli_statements.bg`
* `languages/pascalli/grammar/modules/pascalli_types.bg`
* `languages/pascalli/grammar/modules/pascalli_values.bg`
* `languages/pascalli/grammar/modules/pascalli_variables.bg`

## Feature Modules

| Module | Main Responsibility |
| --- | --- |
| `pascalli_values.bg` | identifiers, numbers, strings, booleans, lvalue/rvalue aliases |
| `pascalli_arithmetics.bg` | operands, unary/binary expressions, array access, field access, pointer deref, sets |
| `pascalli_statements.bg` | compound statements, assignment, calls, labels, `goto`, `new`, `dispose` |
| `pascalli_conditionals.bg` | `if`, `case`, selectors, `otherwise` |
| `pascalli_loops.bg` | `while`, `repeat`, `for`, `break`, `continue` |
| `pascalli_declarations.bg` | program and unit structure, `uses`, declarations, interface/implementation |
| `pascalli_procedures.bg` | procedure/function declarations, forward/external/body implementation |
| `pascalli_parameters.bg` | `var`, `const`, `out`, value parameters, arguments |
| `pascalli_types.bg` | scalar, alias, array, record, enum, subrange, pointer, procedure/function, set types |
| `pascalli_variables.bg` | `var` declarations and identifier lists |
| `pascalli_constants.bg` | `const` declarations |
| `pascalli_labels.bg` | label declarations |

## Grammar Style

Pascalli grammar rules embed AST assembler actions directly. Common patterns:

* create typed AST nodes with `CREATE`
* build linked lists through `SequenceItemASTNode`
* set scalar roles such as `procedure_name`, `variable_assignment_lhs`, or `field_name`
* attach child nodes through `SETNODE*`
* use token seeding with `PUSHTOKEN` / `POPTOKEN*` for source locations

The grammar is intentionally source-oriented. Semantic meaning such as binding,
typing, mutability, builtin classification, and unit resolution is handled by
semantic passes, not by parser actions.
