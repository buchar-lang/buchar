<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUBAS Grammar Overview

BUBAS grammar is intentionally smaller than Pascalli grammar. It models a
line-numbered Tiny BASIC with newline-significant source structure, colon-
separated statements, unified numeric/string expressions, and explicit
line-number control flow.

## Source Files

* `languages/bubas/grammar/bubas.bgsyn`
* `languages/bubas/grammar/modules/bubas_arithmetics.bgsyn`
* `languages/bubas/grammar/modules/bubas_strings.bgsyn`
* `languages/bubas/grammar/modules/bubas_statements.bgsyn`

## Root

```text
<start> = <program> ;
```

The root includes the arithmetic, string, and statement modules.

## Modules

| Module | Responsibility |
| --- | --- |
| `bubas_statements.bgsyn` | program lines, line numbers, statement sequences, LET/PRINT/INPUT/IF/FOR/NEXT/GOTO/GOSUB/RETURN/DEF FN/DIM/STOP |
| `bubas_arithmetics.bgsyn` | identifiers, numeric/string type switch, unified expression hierarchy, numeric builtins, `FN` calls, array/slice postfixes |
| `bubas_strings.bgsyn` | `CHR$`, `STR$`, string slice/subscript interior rules |

## Key Grammar Properties

* Newlines are real tokens (`nl`) and terminate program lines.
* Each program line starts with a numeric line number.
* Multiple statements on a line are separated by `:`.
* Identifiers always receive a `TYPE` child from the `$` suffix or empty numeric default.
* Numeric and string expressions share one expression hierarchy.
* `+` is used for both numeric addition and string concatenation; lowering decides the runtime operation.
* BASIC control flow is parsed as line-number jumps and lowered later into a state machine.
