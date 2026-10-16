<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../../by_example/10_vectors_and_matrices/03_in_place.md"} -->
# Updating vectors in place

The builtins `axpy`, `scale_into`, `copy_into` and `fill_into` write their
result into a vector you already have, named with `ref` at the call, and a
`view` lets them work on one row or column of a matrix.

## The program

<!-- case-source {"source":"tests/buchar/cases/compile/rbe_10_in_place/main.bu"} -->

It prints:

<!-- case-output {"source":"tests/buchar/cases/compile/rbe_10_in_place/main.bu"} -->

## How it works

- `axpy(0.5, direction, ref position)` adds `0.5 * direction` to `position`.
  `ref` marks the argument the call writes.
- `scale_into(2., direction, ref work)` writes `2. * direction` into `work`.
  The destination is reused, so it must already have the right length:
  `var work: vector[float, 3];` gives it three elements.
- `copy_into(position, ref work)` copies a vector element by element, and
  `fill_into(0., ref work)` writes one number into every element.
- `view[float, 1, ..](grid)` is row 1 of `grid`: the `1` fixes the first index
  and `..` keeps the second axis. `view[float, .., 2](grid)` is column 2. A
  rank-1 view goes wherever a vector goes, so `sum(row)` is 4 + 5 + 6 and
  `dot(column, column)` is 9 + 36.
- A view is not a copy. `fill_into(-1., ref column)` writes into `grid`
  itself, as the last line shows.

## What the compiler refuses

A call that writes a vector without saying `ref` does not compile:

<!-- snippet {"source":"tests/buchar/cases/compile/rbe_10_missing_ref_bad/main.bu","outcome":"compile-error"} -->

## Activity

Replace the `axpy` call with
`axpby_into(position, 0.5, direction, ref position)`, which writes
`position + 0.5 * direction` into its last argument, and check that the first
line of output does not change.

<!-- activity {"source":"tests/buchar/cases/compile/rbe_10_in_place_activity/main.bu"} -->

## See also

- [Matrices](02_matrices.md)
- [Linear algebra](../../reference/linear_algebra.md) - every destination
  builtin and what it requires of its arguments.
- [BUCHAR style contract](../../buchar_style_contract.md) - why a mutating
  call always shows `ref`.
