<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../errors/B0092.md"} -->
# B0092: a symbolic expression is defined in terms of itself

An `expr` or a `derive` is expanded while the program compiles, and its
body may not lead back to its own name.

## The refused program

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0092_bad/main.bu","outcome":"compile-error","code":"B0092"} -->

The compiler reports:

<!-- case-diagnostic {"source":"tests/buchar/cases/compile/err_b0092_bad/main.bu"} -->

## Why

To use `velocity`, the compiler replaces the name with its body,
`@d[t](velocity)`. That body names `velocity` again, so the expansion
would never finish. Expansion does not evaluate anything, so no condition
can stop it after some depth. A `derive` whose body replays the same
`derive` is refused with this code too.

## The repair

Differentiate the expression that was meant, `position`:

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0092_good/main.bu","outcome":"compile-pass"} -->

[All error codes](../user/diagnostics_and_pitfalls.md)
