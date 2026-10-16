<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../errors/B0020.md"} -->
# B0020: a constant is shifted by a negative count

A shift count says how many places to move, so it must not be negative. A
negative count known while the program compiles is refused.

## The refused program

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0020_bad/main.bu","outcome":"compile-error","code":"B0020"} -->

The compiler reports:

<!-- case-diagnostic {"source":"tests/buchar/cases/compile/err_b0020_bad/main.bu"} -->

## Why

`sample shl -4` asks to shift left by minus four places. A shift in the
opposite direction is a different operator, `shr`, and `shl` does not turn
into it for a negative count. The count is a literal here; a `let` bound to
a negative value is refused the same way, and a `var` count that turns out
negative stops the program when the shift runs. A count of 64 or more is
not an error: the result is 0, or -1 for a negative value shifted right.

## The repair

Write the shift in the direction you mean, with a positive count:

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0020_good/main.bu","outcome":"compile-pass"} -->

[All error codes](../user/diagnostics_and_pitfalls.md)
