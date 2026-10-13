<!-- Generated file. Do not edit directly. -->
<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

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

| n | BUCHAR | C++ | Python | NumPy (reference) |
| ---: | ---: | ---: | ---: | ---: |
| 100 | 137 µs (1.8x) | 77.5 µs | 24.4 ms (315x) | 2.01 ms |
| 300 | 2.35 ms (1.1x) | 2.12 ms | 765 ms (362x) | 25.8 ms |
| 1 000 | 179 ms (0.98x) | 182 ms | skipped | 1.20 s |

Smallest of 3 trials. The ratio in brackets is to C++. NumPy is the reference row: a tuned library, shown for where tuned code stands, and not ranked with the lanes.

![Each lane's time relative to C++ at each matrix order n, on a logarithmic axis, with NumPy, the reference row, drawn apart. BUCHAR is slowest against C++ at n = 100 and level with it at n = 1000; pure Python is several hundred times slower.](../../../../../benchmarks/cross_language/lu/content/ratio.svg)

*Figure 1.* Each lane's time relative to C++ at each matrix order n, on a logarithmic axis, with NumPy, the reference row, drawn apart. BUCHAR is slowest against C++ at n = 100 and level with it at n = 1000; pure Python is several hundred times slower.

![Seconds against n, both axes logarithmic. The compiled lanes converge as n grows; NumPy's line, which takes one Python-level step per column, lies above them.](../../../../../benchmarks/cross_language/lu/content/seconds.svg)

*Figure 2.* Seconds against n, both axes logarithmic. The compiled lanes converge as n grows; NumPy's line, which takes one Python-level step per column, lies above them.

## Where the time goes

Both compiled lanes vectorize the row update as they do the matrix product's:
16 elements an iteration. They differ in the end of each row. C++ finishes it
with 4-wide vector steps and then single elements. BUCHAR keeps its bounds
check on the column index, and the last 1 to 16 elements of every row run one
at a time, each checked. The optimiser removes such checks from most loops,
but not from a loop whose first index is another loop's variable, as `k + 1`
is here. C++ written with the same checks compiles to BUCHAR's loop and runs
at its speed. The cost is a share of each row, so it fades as rows lengthen:
by `n = 1000` BUCHAR and C++ are level.

At `n = 100` most of the difference is the copy, not the factorisation.
BUCHAR's `factors = a;` gives `factors` new storage and frees the old;
`std::vector`'s assignment copies into the storage it already has. For an
array of about 80 KB the Windows heap hands the freed memory back to the
operating system, and the new array's pages must be faulted in again on every
trial, which C++ written to allocate a new copy each trial pays as well. Timed
without the copy, BUCHAR's factorisation at `n = 100` runs as fast as the C++
with checks.

## The BUCHAR lane

```buchar
# lu.bu - LU factorisation without pivoting, the BUCHAR lane.
#
# ONE PROGRAM, SEVERAL LANGUAGES. lu.cpp, lu.py and this file are the same
# right-looking elimination, loop for loop; lu.py's docstring describes the
# matrix, the factorisation and the checksum. The matrix is
# `matrix[float, n, n]`; a trial copies it by assignment and factors the copy
# in place through a `ref` parameter.
#
# Usage: lu.exe <n> <trials>
# Prints `seconds <smallest trial>`, then the checksum.

def fill(n: int, seed: int) -> matrix[float, 1, 1]:
    var m: matrix[float, n, n];
    for i in range(n):
        for j in range(n):
            m[i, j] = float((7 * i + 3 * j + seed) % 10 + 1);
        ::
    ::
    return m;
::

def dominant(n: int) -> matrix[float, 1, 1]:
    var m: matrix[float, n, n] = fill(n, 2);
    for i in range(n):
        var row: float = 0.;
        for j in range(n):
            row += abs(m[i, j]);
        ::
        m[i, i] = row + 1.;
    ::
    return m;
::

def factor_inplace(ref a: matrix[float, 1, 1], n: int) -> void:
    for k in range(n):
        for i in range(k + 1, n):
            a[i, k] = a[i, k] / a[k, k];
            let l: float = a[i, k];
            for j in range(k + 1, n):
                a[i, j] = a[i, j] - l * a[k, j];
            ::
        ::
    ::
::

def checksum(m: matrix[float, 1, 1], n: int) -> float:
    var total: float = 0.;
    for i in range(n):
        for j in range(n):
            total += m[i, j] * float((i + 2 * j) % 5 + 1);
        ::
    ::
    return total;
::

let n: int = int(argv(1));
let trials: int = int(argv(2));
let a: matrix[float, n, n] = dominant(n);
var best: float = 1.0e300;
var factors: matrix[float, n, n];
for trial in range(trials):
    let started: float = now();
    factors = a;
    factor_inplace(ref factors, n);
    best = min(best, now() - started);
::
print("seconds", best);
print(int(checksum(factors, n) * 1.0e6));
```

## Recorded with

| Recorded with | |
| --- | --- |
| Machine | i5-8350u: Intel(R) Core(TM) i5-8350U CPU @ 1.70GHz |
| Operating system | Windows-10-10.0.19045-SP0 |
| Recorded | 2026-10-13, at commit `b2401d56`, with uncommitted changes |
| BUCHAR | 0.1.0 on LLVM 22.1.8, `-O 2`, CPU baseline x86-64-v3 (llvm-mingw-release-dev-win) |
| C++ | clang version 22.1.8, `-O2 -std=c++17 -march=x86-64-v3 -ffp-contract=off -static` |
| Python | Python 3.13.16, NumPy 2.2.5 |
| Trials | the smallest of 3, each timed inside the program |
| Sizes | n = 100, 300, 1 000 |

## What this does not measure

- **A tuned factorisation.** LAPACK turns the trailing updates into blocked
  matrix products, exchanges rows and runs on every core. No lane does, and
  the NumPy reference does not either.
- **Row exchanges.** The matrix is chosen so that none is needed.
- **Memory.** Time only.
