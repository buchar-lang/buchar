<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../errors/B0054.md"} -->
# B0054: a writing argument is passed without `ref`

When a function may write to a caller's variable, both the parameter and
the call say so with `ref`.

## The refused program

<!-- snippet {"source":"tests/buchar/cases/compile/guide_diag_ref_bad/main.bu","outcome":"compile-error","code":"B0054"} -->

The compiler reports:

<!-- case-diagnostic {"source":"tests/buchar/cases/compile/guide_diag_ref_bad/main.bu"} -->

## Why

`bump` declares its parameter `ref value: int`, so it writes to the
variable it is given. The call `bump(count)` does not mark `count` as one
the call may change, and the compiler refuses it, so a reader of the call
alone can see which variables it modifies.

## The repair

Write `ref` at the call site as well:

<!-- snippet {"source":"tests/buchar/cases/compile/guide_diag_ref_good/main.bu","outcome":"compile-pass"} -->

[All error codes](../user/diagnostics_and_pitfalls.md)
