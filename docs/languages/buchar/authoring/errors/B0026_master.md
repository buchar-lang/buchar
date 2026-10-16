<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../errors/B0026.md"} -->
# B0026: a quantity is used outside a `using` block

A binding whose type is a physical quantity, or holds one, is declared
inside a `using <system>:` block, which names the system of units its
numbers are measured in.

## The refused program

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0026_bad/main.bu","outcome":"compile-error","code":"B0026"} -->

The compiler reports:

<!-- case-diagnostic {"source":"tests/buchar/cases/compile/err_b0026_bad/main.bu"} -->

## Why

`lap_length` is declared as a `meter` at the top level of the program, where
no system of units is in force. The number `400.` is a length only once a
system says what it is measured against, and `using SI:` is what says it.
The same rule covers a record, array or tuple holding a quantity, and the
same code reports a `rebase` or `show` block written outside `using`.

## The repair

Put the quantities and the code that uses them inside `using SI:`:

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0026_good/main.bu","outcome":"compile-pass"} -->

[All error codes](../user/diagnostics_and_pitfalls.md)
