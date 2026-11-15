<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../user/diagnostics_and_pitfalls.md"} -->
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

<!-- error-index {} -->

A code that is not in this table has no page.

## Keywords that read like names

`at`, `show`, `variant`, `unit` and `bigint` are keywords, so a declaration
such as `let at: int = 0;` is refused with "'at' is a keyword and cannot be
used as a name". Choose another name: `pos` or `index` for `at`, `report` for
`show`, `kind` for `variant`, `unit_name` for `unit`, and `big` for `bigint`.
The [language guide](../overview/buchar_ai_guide.md) lists every keyword.

## When a message surprises you

Read the first source-located error first; later errors may be consequences.
Then reduce the expression while preserving its type, shape, and dimension.
The [language guide](../overview/buchar_ai_guide.md) is the syntax authority,
and [current limits](current_limits.md) separates a refused spelling from an
unsupported capability.
