<!-- Generated file. Do not edit directly. -->
<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Vectors

A `vector` is a numbered row of values of one type, and the arithmetic
operators work on it as a whole: `+` adds element by element, a number scales
it, and `*` between two vectors is their inner product.

## The program

```buchar
# A vector holds numbers of one type, indexed from 0.
var position: vector[float, 3] = [1., 2., 2.];
let velocity: vector[float, 3] = [0.5, -1., 0.];
print(position.dimensions(0), position[0], position[2]);

# An element is assigned through its index.
position[2] = 4.;
print(position[2]);

# + and - work element by element; a number scales every element.
let moved: vector[float, 3] = position + 2. * velocity;
for x in moved:
    print(x);
::

# Two vectors multiplied with * give one number: the inner product.
print(position * velocity);
print(dot(position, velocity));      # the same product, by name
print(norm(velocity));               # the Euclidean length

# The length may be any integer expression.
let n: int = 5;
var counts: vector[int, n];
for i in range(n):
    counts[i] = (3 * i + 1) % 7;
::
print(counts[0], counts[1], counts[2], counts[3], counts[4]);
print(sum(counts), minimum(counts), maximum(counts));
```

It prints:

```text
3 1 2
4
2
0
4
-1.5
-1.5
1.11803
1 4 0 3 6
14 0 6
```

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

## See also

- [Matrices](02_matrices.md)
- [Linear algebra](../../reference/linear_algebra.md) - every vector operator
  and builtin, with its shape rules.
- [Builtin lookup](../../reference/builtins.md)
