<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../errors/B0011.md"} -->
# B0011: a character literal does not hold exactly one character

Single quotes write a `char`, which is one byte, so a character literal
holds exactly one character. Text of any other length is a string and is
written in double quotes.

## The refused program

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0011_bad/main.bu","outcome":"compile-error","code":"B0011"} -->

The compiler reports:

<!-- case-diagnostic {"source":"tests/buchar/cases/compile/err_b0011_bad/main.bu"} -->

## Why

`'Hello, '` is in single quotes, so it is read as one `char`, but it holds
seven characters. In BUCHAR the two kinds of quote are not interchangeable:
`'H'` is a `char` and `"Hello, "` is a `string`. The same code reports an
empty character literal `''`, and a string literal of more than one
character that initializes a `char`.

## The repair

Write the text in double quotes:

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0011_good/main.bu","outcome":"compile-pass"} -->

[All error codes](../user/diagnostics_and_pitfalls.md)
