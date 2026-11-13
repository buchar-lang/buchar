<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../errors/B0084.md"} -->
# B0084: an I/O mode or delimiter is not one of the literal strings it accepts

A file mode, a text delimiter or a comment prefix is a literal string at the
call, so the compiler can check it.

## The refused program

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0084_bad/main.bu","outcome":"compile-error","code":"B0084"} -->

The compiler reports:

<!-- case-diagnostic {"source":"tests/buchar/cases/compile/err_b0084_bad/main.bu"} -->

## Why

`open` accepts the modes `"read"`, `"write"`, `"append"`, and
`"readwrite"`, and `"w"` is none of them; the compiler does not guess what
an abbreviation means. The same code reports a mode held in a variable, a
`binwriter` mode, a text delimiter that is neither `"whitespace"`, `"csv"`,
`"tsv"` nor one character a number cannot contain, and a comment prefix that
would hide a data row.

## The repair

Spell the mode in full:

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0084_good/main.bu","outcome":"compile-pass"} -->

[All error codes](../user/diagnostics_and_pitfalls.md)
