<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../errors/B0068.md"} -->
# B0068: a name is declared twice in one scope

Within one scope a name is declared once. Every later use of it refers to
that one declaration, whether it is a value, a function or a type.

## The refused program

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0068_bad/main.bu","outcome":"compile-error","code":"B0068"} -->

The compiler reports:

<!-- case-diagnostic {"source":"tests/buchar/cases/compile/err_b0068_bad/main.bu"} -->

## Why

Both lines `var attempts: int = ...` stand at the top level of the same
file, so the second one declares a name that already exists. A declaration
creates a variable; it does not give an existing one a new value. The same
code reports a second function of the same name, a repeated enumerator in
one `enum`, and two imports that give their modules the same alias.

## The repair

Assign the new value to the variable that already exists:

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0068_good/main.bu","outcome":"compile-pass"} -->

[All error codes](../user/diagnostics_and_pitfalls.md)
