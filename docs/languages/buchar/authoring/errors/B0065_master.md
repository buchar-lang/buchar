<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../errors/B0065.md"} -->
# B0065: a value has no member of this name

A member written after a dot must be one that the value's type provides.
Each type has a fixed set of members, and any other name is refused.

## The refused program

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0065_bad/main.bu","outcome":"compile-error","code":"B0065"} -->

The compiler reports:

<!-- case-diagnostic {"source":"tests/buchar/cases/compile/err_b0065_bad/main.bu"} -->

## Why

`greeting` is a `string`, and the only member a string has is `len`, the
number of bytes it holds. `length` is a name other languages use, but it is
not a member of a BUCHAR string. The same code reports a field that a
record type does not declare, such as `p.z` on a record of `x` and `y`, a
member that a `list` does not have, such as `size`, a named argument that a
record constructor does not declare, and a member that a file or network
handle does not have.

## The repair

Use the member the string provides:

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0065_good/main.bu","outcome":"compile-pass"} -->

The function form `len(greeting)` gives the same number.

[All error codes](../user/diagnostics_and_pitfalls.md)
