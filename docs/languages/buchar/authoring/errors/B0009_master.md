<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../errors/B0009.md"} -->
# B0009: a constant does not fit the range of its destination type

A constant written into a narrow integer type is judged by its value: it
is accepted when the type can hold it and refused when it lies outside the
type's range.

## The refused program

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0009_bad/main.bu","outcome":"compile-error","code":"B0009"} -->

The compiler reports:

<!-- case-diagnostic {"source":"tests/buchar/cases/compile/err_b0009_bad/main.bu"} -->

## Why

A `uint8` has eight bits and holds the 256 values from 0 to 255, so the
largest value it can store is 255, not 256. The compiler knows the
constant while compiling and refuses it rather than storing a wrapped
value. A negative constant for an unsigned type is refused the same way,
and so is a constant outside 0 to 255 passed to `chr`. A value that is not
a constant is judged by its type instead, and a wider integer type is
reported as a type mismatch.

## The repair

Write a value the type can hold, or declare a wider type such as `uint16`
when the value really is larger:

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0009_good/main.bu","outcome":"compile-pass"} -->

[All error codes](../user/diagnostics_and_pitfalls.md)
