<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Pascalli Grammar Overview

Pascalli grammar is split into one root file and twelve feature modules. The
root start rule accepts either a program or a unit:

```text
<start> = <program_sequence> '.' , <unit_sequence> '.' ;
```

## Source Files

* `languages/pascalli/grammar/pascalli.bgsyn`
* `languages/pascalli/grammar/modules/pascalli_arithmetics.bgsyn`
* `languages/pascalli/grammar/modules/pascalli_conditionals.bgsyn`
* `languages/pascalli/grammar/modules/pascalli_constants.bgsyn`
* `languages/pascalli/grammar/modules/pascalli_declarations.bgsyn`
* `languages/pascalli/grammar/modules/pascalli_labels.bgsyn`
* `languages/pascalli/grammar/modules/pascalli_loops.bgsyn`
* `languages/pascalli/grammar/modules/pascalli_parameters.bgsyn`
* `languages/pascalli/grammar/modules/pascalli_procedures.bgsyn`
* `languages/pascalli/grammar/modules/pascalli_statements.bgsyn`
* `languages/pascalli/grammar/modules/pascalli_types.bgsyn`
* `languages/pascalli/grammar/modules/pascalli_values.bgsyn`
* `languages/pascalli/grammar/modules/pascalli_variables.bgsyn`

## Feature Modules

| Module | Main Responsibility |
| --- | --- |
| `pascalli_values.bgsyn` | identifiers, numbers, strings, booleans, lvalue/rvalue aliases |
| `pascalli_arithmetics.bgsyn` | operands, unary/binary expressions, array access, field access, pointer deref, sets |
| `pascalli_statements.bgsyn` | compound statements, assignment, calls, labels, `goto`, `new`, `dispose` |
| `pascalli_conditionals.bgsyn` | `if`, `case`, selectors, `otherwise` |
| `pascalli_loops.bgsyn` | `while`, `repeat`, `for`, `break`, `continue` |
| `pascalli_declarations.bgsyn` | program and unit structure, `uses`, declarations, interface/implementation |
| `pascalli_procedures.bgsyn` | procedure/function declarations, forward/external/body implementation |
| `pascalli_parameters.bgsyn` | `var`, `const`, `out`, value parameters, arguments |
| `pascalli_types.bgsyn` | scalar, alias, array, record, enum, subrange, pointer, procedure/function, set types |
| `pascalli_variables.bgsyn` | `var` declarations and identifier lists |
| `pascalli_constants.bgsyn` | `const` declarations |
| `pascalli_labels.bgsyn` | label declarations |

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
