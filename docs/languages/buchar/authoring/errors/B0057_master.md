<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../errors/B0057.md"} -->
# B0057: a builtin is given an argument of a kind it does not accept

Each builtin accepts arguments of particular kinds, and a call that passes
a value of any other kind is refused.

## The refused program

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0057_bad/main.bu","outcome":"compile-error","code":"B0057"} -->

The compiler reports:

<!-- case-diagnostic {"source":"tests/buchar/cases/compile/err_b0057_bad/main.bu"} -->

## Why

`print` writes numbers, `bool`, strings, `char`, enumerations, quantities,
`complex` and `variant` values. A `list` is a collection, and a collection,
like a tuple, record, array, or view, has no printed form of its own. The
same code reports any other builtin given a kind of value it does not take,
such as `sqrt` given a string, or `range` given a `float` bound or a zero
step; the message names what the builtin expected. A bracket literal passed
where a vector is expected is reported as B0007 instead, because the literal
has no type.

## The repair

Print the elements one at a time:

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0057_good/main.bu","outcome":"compile-pass"} -->

[All error codes](../user/diagnostics_and_pitfalls.md)
