<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../errors/B0086.md"} -->
# B0086: a status result is discarded

A call that reports success or failure as a status value may not stand
alone as a statement: the program checks the status, or discards it by
name.

## The refused program

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0086_bad/main.bu","outcome":"compile-error","code":"B0086"} -->

The compiler reports:

<!-- case-diagnostic {"source":"tests/buchar/cases/compile/err_b0086_bad/main.bu"} -->

## Why

A failed `savebin` does not stop the program; it returns an `io_status`
saying why and carries on. Written as a bare statement, the call drops
that value, and the program would print
`results saved` after a write that did not happen. The same code reports a
dropped `net_status` and a dropped `numerical_status`.

## The repair

Bind the status and check it:

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0086_good/main.bu","outcome":"compile-pass"} -->

When a failure truly does not matter, `let ignored := savebin(...);`
discards the status deliberately.

[All error codes](../user/diagnostics_and_pitfalls.md)
