<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../errors/B0055.md"} -->
# B0055: an argument the call only reads is marked `ref`

`ref` at a call says that the call may change the variable it names, so
it is written only where the call really writes that argument.

## The refused program

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0055_bad/main.bu","outcome":"compile-error","code":"B0055"} -->

The compiler reports:

<!-- case-diagnostic {"source":"tests/buchar/cases/compile/err_b0055_bad/main.bu"} -->

## Why

`savetxt` reads `grid` and writes its numbers to a file; `grid` itself is
left as it was. `ref grid` would tell a reader of the call that `grid`
changes, which is false, so the compiler refuses it. This is the mirror of
B0054, which requires `ref` where a call does write, as in
`loadtxt("grid.txt", ref grid)`. The same code reports `savebin`, a
`binwriter`'s prototype, and the methods of file and socket handles for an
argument they only read.

## The repair

Drop the `ref`:

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0055_good/main.bu","outcome":"compile-pass"} -->

[All error codes](../user/diagnostics_and_pitfalls.md)
