<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../errors/B0087.md"} -->
# B0087: an unknown symbolic operator is used

The symbolic operators form a fixed set, and a name written after `@` must
be one of them.

## The refused program

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0087_bad/main.bu","outcome":"compile-error","code":"B0087"} -->

The compiler reports:

<!-- case-diagnostic {"source":"tests/buchar/cases/compile/err_b0087_bad/main.bu"} -->

## Why

There is no `@integral`; the operator that integrates is `@integrate`. The
compiler does not guess which operator was meant, but when a known name is
only a few letters away from the written one, it names that operator in
the message. A program cannot add an operator of its own. `@symbol`,
`@name` and `@eval` are refused with the same code, because no operator
turns text into a name or into source.

## The repair

Spell the operator as the language names it:

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0087_good/main.bu","outcome":"compile-pass"} -->

[All error codes](../user/diagnostics_and_pitfalls.md)
