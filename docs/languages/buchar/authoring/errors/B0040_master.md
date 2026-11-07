<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../errors/B0040.md"} -->
# B0040: a set element or assoc key type cannot be hashed

A `set` element and an `assoc` key are found by hashing and comparing them
by value, so their type must have a reliable equality. Types such as
`float`, `complex`, `variant`, `set` and `assoc` do not qualify.

## The refused program

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0040_bad/main.bu","outcome":"compile-error","code":"B0040"} -->

The compiler reports:

<!-- case-diagnostic {"source":"tests/buchar/cases/compile/err_b0040_bad/main.bu"} -->

## Why

A set keeps each element once, which needs every element to equal itself.
A `float` can be `nan`, and `nan == nan` is false, so a set of `float`
could not find or deduplicate such an element. A tuple, record, array or
list is a valid key only when every element or field is one.

`list.remove` finds its element with the same equality, so B0040 also refuses
`remove` on a list whose element holds a `string` or a collection but is not
a valid key, such as a record with a `string` and a `float` field.

## The repair

Store the depths as whole millimetres in a `set[int]`:

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0040_good/main.bu","outcome":"compile-pass"} -->

[All error codes](../user/diagnostics_and_pitfalls.md)
