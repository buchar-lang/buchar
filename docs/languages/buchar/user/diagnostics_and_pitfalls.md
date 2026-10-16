<!-- Generated file. Do not edit directly. -->
<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Diagnostics and error codes

BUCHAR reports syntax, type, shape, mutability, and dimension failures at their
source before LLVM emission. Many messages carry a code, and each code listed
below has a page with a refused program, the message it produces, why the
compiler refuses it, and a program that compiles.

## Reading a message

A message names the file, the line and the column, then the error with its
code in brackets, as in `error[B0023]:`, and then the source line with a caret
under the place the compiler means. Each page below quotes its message in
full.

The page for a code is also installed with the compiler, and `buchar explain`
prints it in the terminal:

```powershell
buchar explain B0023
```

## Error codes

| Code | What the compiler refused |
| --- | --- |
| [B0015](../errors/B0015.md) | no operator is defined for these operand types |
| [B0016](../errors/B0016.md) | collection operands have incompatible ranks or extents |
| [B0023](../errors/B0023.md) | quantities of different dimensions are combined |
| [B0049](../errors/B0049.md) | an immutable binding is written |
| [B0054](../errors/B0054.md) | an argument the call writes is passed without 'ref' |
| [B0088](../errors/B0088.md) | a symbolic operator's parameters do not match its signature |
| [B0093](../errors/B0093.md) | a symbolic expression with formals is used as a plain symbol |

A code that is not in this table has no page.

## When a message surprises you

Read the first source-located error first; later errors may be consequences.
Then reduce the expression while preserving its type, shape, and dimension.
The [language guide](../overview/buchar_ai_guide.md) is the syntax authority,
and [current limits](current_limits.md) separates a refused spelling from an
unsupported capability.
