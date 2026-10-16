<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../errors/B0074.md"} -->
# B0074: a function's local frame exceeds the target's storage limit

The locals a function declares are held in its frame, the storage each
call sets aside, and a frame may hold at most 8 MiB (8388608 bytes).

## The refused program

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0074_bad/main.bu","outcome":"compile-error","code":"B0074"} -->

The compiler reports:

<!-- case-diagnostic {"source":"tests/buchar/cases/compile/err_b0074_bad/main.bu"} -->

## Why

An `array` keeps its elements inside the frame, because its extents are
part of its type. A 2000 by 2000 array of `float` takes 32000000 bytes,
almost four times the limit. The compiler adds up every `array`, record
and fixed-capacity `string[n]` a function declares, and checks the
program's top-level code the same way.

## The repair

Declare the grid as a `dynarray`, whose elements live outside the frame:

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0074_good/main.bu","outcome":"compile-pass"} -->

[All error codes](../user/diagnostics_and_pitfalls.md)
