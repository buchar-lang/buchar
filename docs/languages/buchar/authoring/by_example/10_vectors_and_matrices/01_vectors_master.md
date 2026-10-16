<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../../by_example/10_vectors_and_matrices/01_vectors.md"} -->
# Vectors

A `vector` is a numbered row of values of one type, and the arithmetic
operators work on it as a whole: `+` adds element by element, a number scales
it, and `*` between two vectors is their inner product.

## The program

<!-- case-source {"source":"tests/buchar/cases/compile/rbe_10_vectors/main.bu"} -->

It prints:

<!-- case-output {"source":"tests/buchar/cases/compile/rbe_10_vectors/main.bu"} -->

## How it works

- `vector[float, 3]` is a vector of three `float` values. The bracket literal
  gives them in order, and `position[0]` is the first: indices start at 0.
- `.dimensions(0)` is the vector's length.
- `position` is a `var`, so `position[2] = 4.;` may replace one of its
  elements. `velocity` is a `let` and keeps the values it was given.
- `position + 2. * velocity` adds element by element after scaling every
  element of `velocity` by `2.`. `for x in moved` visits the elements in
  order.
- `position * velocity` multiplies two vectors into one number, the inner
  product, and `dot` is the same product by name. `norm` is the Euclidean
  length, here the square root of 1.25.
- The length in `vector[int, n]` may be any integer expression. `%` is the
  remainder, so the loop fills `counts` with 1, 4, 0, 3, 6.
- `sum`, `minimum` and `maximum` reduce a vector to one value of its element
  type: an `int` vector gives `int` answers.

## Activity

Divide `velocity` by its own `norm` with `/` to get a vector of length one,
and print its `norm` and its three elements. Call it `heading`: `unit` is a
keyword.

<!-- activity {"source":"tests/buchar/cases/compile/rbe_10_vectors_activity/main.bu"} -->

## See also

- [Matrices](02_matrices.md)
- [Linear algebra](../../reference/linear_algebra.md) - every vector operator
  and builtin, with its shape rules.
- [Builtin lookup](../../reference/builtins.md)
