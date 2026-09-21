<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR Grammar Overview

The BUCHAR grammar is authored in BGSYN and split into a root file plus modules.
It constructs BUCHAR AST nodes directly through AST assembler snippets.

## Sources

* `languages/buchar/grammar/buchar.bgsyn`
* `languages/buchar/grammar/modules/buchar_declarations.bgsyn`
* `languages/buchar/grammar/modules/buchar_dimensions.bgsyn`
* `languages/buchar/grammar/modules/buchar_expressions.bgsyn`
* `languages/buchar/grammar/modules/buchar_statements.bgsyn`
* `languages/buchar/grammar/modules/buchar_symbolic.bgsyn`
* `languages/buchar/grammar/modules/buchar_types.bgsyn`

## Grammar Shape

The root `<start>` rule parses a program body made from top-level declarations.
Declarations, statements, expressions, dimension expressions, symbolic operators,
and types are separated by module.

Blocks use `:` to open and `.` to close. Simple statements use `;`. Expression
precedence is encoded through layered rules ending in `<expr>`.
