<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../../benchmarks/cross_language/spectralnorm.md","benchmark":"benchmarks/cross_language/spectralnorm"} -->
# Spectral norm - a call per element

The Computer Language Benchmarks Game's spectral-norm, written as the same
program in BUCHAR, C++ and Python. The question: how fast BUCHAR runs a
floating-point loop that calls a small function for every element, and whether
it removes the call as C++ does.

The rules every benchmark here keeps are on
[How the cross-language benchmarks are measured](method.md).

## The program

- **The matrix** is `A[i][j] = 1 / ((i + j)(i + j + 1) / 2 + i + 1)`, truncated
  to `n x n` and never stored: `eval_a(i, j)` computes one element, with the
  denominator as an exact integer, and is called for every element of every
  product. The halving is a right shift by one in every lane, which is exact
  because the product is never negative.
- **The iteration** starts from `u` all ones and runs 10 steps of
  `v = A^T A u` then `u = A^T A v`, each product as `A` times the vector and
  then `A^T` times that, every sum in index order. A trial is the whole
  iteration.
- **The answer** is `sqrt(u.v / v.v)`, the largest singular value of `A`.

| Lane | Vectors |
| --- | --- |
| BUCHAR | `dynarray[float, ..]`, `eval_a` a `def` |
| C++ | `std::vector<double>`, `eval_a` an ordinary function |
| Python | lists |
| NumPy (reference) | `A` built once per trial as a NumPy matrix, each product `A @ x` or `A.T @ x` |

## How it is checked

Every program prints the answer as `int(x * 10^15)`, because BUCHAR prints a
`float` with six significant digits, and a lane must agree with the reference
to a relative 1e-12. The three lanes perform the same operations and agree
exactly; NumPy sums in its own order and differs in the last bits.

The reference is itself checked before it is trusted: at `n = 100` and
`n = 5500` its answer rounded to nine places must be the published
`1.274219991` and `1.274224153`. The pure-Python lane stops at `n = 1000`.

## Results

<!-- benchmark-table {"file":"content/results.md"} -->

<!-- benchmark-figure {"file":"content/ratio.svg","caption":"Each lane's time relative to C++ at each matrix order, on a logarithmic axis, with NumPy, the reference row, drawn apart."} -->

<!-- benchmark-figure {"file":"content/seconds.svg","caption":"Seconds against matrix order n, both axes logarithmic."} -->

NumPy builds the whole matrix in every trial - 242 MB at `n = 5500` - and
spends most of its time doing so; the products themselves are the fast part.

## BUCHAR inlines the call

`eval_a` is a handful of integer operations and one division, and in the
optimised code no call to it remains: both products compute each element in
the loop, with the halving a single arithmetic shift.

One difference from C++ is the language's own rule. BUCHAR defines integer
overflow as wrapping, so as far as the optimiser knows `(i + j) * (i + j + 1)`
may be negative. In C++ overflow is undefined, so clang may assume the product
is not, and simplify the arithmetic around it further.

## The BUCHAR lane

<!-- benchmark-source {"lane":"BUCHAR"} -->

## Recorded with

<!-- benchmark-provenance {} -->

## What this does not measure

- **A tuned spectral norm.** The published fast programs vectorize the
  products by hand and run them on several threads; no lane here does either.
- **Memory.** Time only.
