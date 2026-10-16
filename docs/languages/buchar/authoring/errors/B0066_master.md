<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../errors/B0066.md"} -->
# B0066: a method is used as a property, or a property is called

A file, stream or network handle has two kinds of member. A property reads a
value the handle holds and is written without parentheses; a method acts or
takes arguments and is always called with them.

## The refused program

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0066_bad/main.bu","outcome":"compile-error","code":"B0066"} -->

The compiler reports:

<!-- case-diagnostic {"source":"tests/buchar/cases/compile/err_b0066_bad/main.bu"} -->

## Why

`size` is the length of the open file in bytes, a value the handle reads
without doing anything, so it is a property, as `len` is on a list. The
parentheses in `data.size()` ask for a call that does not exist. The same
code reports the opposite mistake, a method such as `close` written without
its parentheses, which would otherwise read as a value and close nothing.

## The repair

Write the property without parentheses:

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0066_good/main.bu","outcome":"compile-pass"} -->

[All error codes](../user/diagnostics_and_pitfalls.md)
