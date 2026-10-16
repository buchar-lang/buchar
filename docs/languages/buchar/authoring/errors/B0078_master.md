<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../errors/B0078.md"} -->
# B0078: a binding's target count does not match the values it unpacks

Unpacking pairs targets with values one for one, so a binding names exactly
as many targets as the value it unpacks has elements.

## The refused program

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0078_bad/main.bu","outcome":"compile-error","code":"B0078"} -->

The compiler reports:

<!-- case-diagnostic {"source":"tests/buchar/cases/compile/err_b0078_bad/main.bu"} -->

## Why

`stats` returns three values in a `tuple[float, float, float]`, and the
assignment names two targets. The third value would have nowhere to go,
and the compiler does not drop it silently. The same code reports an
`expr {...}` binding whose targets differ in number from the outputs of
the `derive` it applies.

## The repair

Name a target for every element of the tuple:

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0078_good/main.bu","outcome":"compile-pass"} -->

[All error codes](../user/diagnostics_and_pitfalls.md)
