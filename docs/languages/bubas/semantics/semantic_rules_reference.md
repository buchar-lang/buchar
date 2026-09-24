<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUBAS Semantic Rules Reference

## Sources of Truth

* `languages/bubas/sem/bubas_sem.json`
* `languages/bubas/sem/src/semantic_filter_pass.cpp`

## Current Rule Set

BUBAS has no declarative semantic pass rules:

```json
"passes": []
```

The package defines the shared builtin spellings `error`, `void`, and `string`,
plus the literal type policy `number`. The filter owns the `number` type and all
language rules because the generic builtin spelling map has no BUBAS-specific
alias.

## Filter Rules

The filter's collection stage rejects duplicate program lines, duplicate or
conflicting arrays/functions, and duplicate parameters. It records forward
contracts for jumps, arrays, and `DEF FN` calls.

Its validation stage enforces:

* suffix-derived scalar, array, parameter, and function types;
* exact function arity and argument types;
* declared array existence, rank, numeric indices, and element type;
* numeric and string builtin signatures;
* unary, binary, comparison, and boolean operand contracts;
* assignment, `IF`, `FOR`, `NEXT`, `INPUT`, `PRINT`, `DIM`, and string-slice
  contracts;
* existence of `GOTO` and `GOSUB` target lines.

Every rejected construct receives a source-located diagnostic and an `error`
resolved type, suppressing derivative cascades while allowing independent
errors to be collected.

## Boundary

Grammar remains responsible for malformed syntax, including committed grouped
expressions, `fn` calls, and `CHR$`/`STR$`/`COMMAND$` spellings. Semantics owns
well-formed type, kind, dimension, arity, and binding failures. Lowering assumes
those checks have passed.
