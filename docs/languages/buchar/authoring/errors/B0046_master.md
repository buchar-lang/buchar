<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../errors/B0046.md"} -->
# B0046: a reference binding has no initializer

A variable of type `ref[T]` is bound to existing storage where it is
declared. A `ref` parameter is the exception, since each call binds it to
the caller's argument.

## The refused program

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0046_bad/main.bu","outcome":"compile-error","code":"B0046"} -->

The compiler reports:

<!-- case-diagnostic {"source":"tests/buchar/cases/compile/err_b0046_bad/main.bu"} -->

## Why

A reference has no default value and is never null: it always aliases some
variable. `larger` is declared without one, and until the `if` assigns it
there is nothing for it to alias. When the condition is false it would
stay that way, and `larger += 100` would write to nothing.

## The repair

Bind `larger` to `low` where it is declared; the `if` then rebinds it to
`high` when that is the larger value:

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0046_good/main.bu","outcome":"compile-pass"} -->

[All error codes](../user/diagnostics_and_pitfalls.md)
