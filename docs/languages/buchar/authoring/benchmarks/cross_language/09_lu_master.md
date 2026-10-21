<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../../benchmarks/cross_language/lu.md","benchmark":"benchmarks/cross_language/lu"} -->
# LU factorisation - a triangular loop nest

Gaussian elimination without pivoting, written as the same program in BUCHAR,
C++ and Python. Its inner loop is the matrix product's row update, but the
loops start at `k + 1`, so the rows shrink as the factorisation proceeds. The
question: what BUCHAR makes of a triangular loop nest over a `matrix`.

The rules every benchmark here keeps are on
[How the cross-language benchmarks are measured](method.md).

## The program

- **The matrix** is filled as the [matrix product](matmul.md)'s, with seed
  2, and each diagonal entry is then replaced by the sum of its row's absolute
  values plus 1. It is strictly diagonally dominant, so elimination needs no
  row exchanges and no pivot is small.
- **A trial** copies the matrix by assignment and factors the copy in place.
  For each `k`, every row `i` below it divides its entry in column `k` by the
  pivot `a[k, k]`, and subtracts that multiplier times row `k` from the rest of
  the row. Afterwards the lower triangle holds `L` and the upper `U`. The work
  is about a third of a matrix product's.
- **The answer** is one integer, the matrix product's weighted sum of the
  factored matrix, scaled by 10^6 and truncated, computed after the timed
  trials.

| Lane | The matrix | The factorisation |
| --- | --- | --- |
| BUCHAR | `matrix[float, n, n]`, copied by `factors = a;` | the loop, through a `ref` parameter |
| C++ | one `std::vector<double>`, copied by `factors = a;` | the loop, through a reference |
| Python | lists of lists | the loop |
| NumPy (reference) | an array | for each `k`, the column divided by the pivot, then one outer product subtracted from the block below and to the right |

## How it is checked

Every entry of the factored matrix goes through the same divisions and
subtractions, in the same order of `k`, in every lane and in NumPy's
column-at-a-time updates, and nothing is fused, so all of them compute the
same bits. Every lane must print exactly the reference's checksum. The
pure-Python lane stops at `n = 300`.

NumPy's own LU factorisation, from LAPACK, is not the reference: it exchanges
rows, so its factors differ from the lanes', and it ships in a second library.

## Results

<!-- benchmark-table {"file":"content/results.md"} -->

<!-- benchmark-figure {"file":"content/ratio.svg","caption":"Each lane's time relative to C++ at each matrix order n, on a logarithmic axis, with NumPy, the reference row, drawn apart. BUCHAR is slowest against C++ at n = 100 and level with it at n = 1000; pure Python is several hundred times slower."} -->

<!-- benchmark-figure {"file":"content/seconds.svg","caption":"Seconds against n, both axes logarithmic. The compiled lanes converge as n grows; NumPy's line, which takes one Python-level step per column, lies above them."} -->

## Where the time goes

Both compiled lanes vectorize the row update as they do the matrix product's:
16 elements an iteration, then 4-wide vector steps, then single elements. In
BUCHAR the bounds checks are not in that loop. The optimiser splits each loop
of the nest into a main part, which runs without the checks for every index it
can prove inside the matrix, and checked parts around it, which run only for an
index past an extent and stop the program at the same element as a checked
loop would. The price is code: the factorisation compiles to about eight times
as much as it would unsplit. BUCHAR is behind C++ at `n = 100`,
where rows are short and a trial takes tens of microseconds, and level with
it by `n = 1000`.

The copy costs no more than C++'s. BUCHAR's `factors = a;` copies into the
storage `factors` already has, as `std::vector`'s assignment does, because
nothing else holds that storage and the two arrays have one shape. New storage
on every trial would cost more than the factorisation at `n = 100`: for an
array of about 80 KB the Windows heap hands freed memory back to the operating
system, and a new array's pages must be faulted in again each time, which C++
written to allocate a new copy each trial pays as well.

## The BUCHAR lane

<!-- benchmark-source {"lane":"BUCHAR"} -->

## Recorded with

<!-- benchmark-provenance {} -->

## What this does not measure

- **A tuned factorisation.** LAPACK turns the trailing updates into blocked
  matrix products, exchanges rows and runs on every core. No lane does, and
  the NumPy reference does not either.
- **Row exchanges.** The matrix is chosen so that none is needed.
- **Memory.** Time only.
