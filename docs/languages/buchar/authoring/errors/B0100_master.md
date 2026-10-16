<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../errors/B0100.md"} -->
# B0100: an `@log` is misplaced or misconfigured

`@log` writes a line while the program compiles, and its parameters must
describe something that can happen where the `@log` is written.

## The refused program

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0100_bad/main.bu","outcome":"compile-error","code":"B0100"} -->

The compiler reports:

<!-- case-diagnostic {"source":"tests/buchar/cases/compile/err_b0100_bad/main.bu"} -->

## Why

`when` chooses between the moment a declaration is read and the moment a
`derive` recipe is replayed for a use. Only a `derive` body is replayed, so
outside one `when = replay` and `when = both` name an event that never
comes, and the compiler refuses them rather than keep a log that would not
appear. The same code reports `rewrite` without a `file`, and `rewrite` on
a file an earlier `@log` is already writing.

## The repair

Drop `when`, so the `@log` runs once when the compiler reads it:

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0100_good/main.bu","outcome":"compile-pass"} -->

[All error codes](../user/diagnostics_and_pitfalls.md)
