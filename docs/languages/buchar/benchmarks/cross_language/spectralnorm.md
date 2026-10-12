<!-- Generated file. Do not edit directly. -->
<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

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
| BUCHAR | `dynarray[float, 1]`, `eval_a` a `def` |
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

| n | BUCHAR | C++ | Python | NumPy (reference) |
| ---: | ---: | ---: | ---: | ---: |
| 100 | 847 µs (1.8x) | 465 µs | 101 ms (217x) | 240 µs |
| 1 000 | 62.7 ms (1.4x) | 46.3 ms | 11.4 s (247x) | 59.0 ms |
| 5 500 | 1.82 s (1.2x) | 1.49 s | skipped | 1.95 s |

Smallest of 3 trials. The ratio in brackets is to C++. NumPy is the reference row: a tuned library, shown for where tuned code stands, and not ranked with the lanes.

![Each lane's time relative to C++ at each matrix order, on a logarithmic axis, with NumPy, the reference row, drawn apart.](../../../../../benchmarks/cross_language/spectralnorm/content/ratio.svg)

*Figure 1.* Each lane's time relative to C++ at each matrix order, on a logarithmic axis, with NumPy, the reference row, drawn apart.

![Seconds against matrix order n, both axes logarithmic.](../../../../../benchmarks/cross_language/spectralnorm/content/seconds.svg)

*Figure 2.* Seconds against matrix order n, both axes logarithmic.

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

```buchar
# spectralnorm.bu - the spectral norm by power iteration, the BUCHAR lane.
#
# ONE PROGRAM, SEVERAL LANGUAGES. spectralnorm.cpp, spectralnorm.py and this
# file are the same algorithm, loop for loop; spectralnorm.py's docstring
# describes it. eval_a is called for every element of every product, as in the
# other lanes.
#
# Usage: spectralnorm.exe <n> <trials>
# Prints `seconds <smallest trial>`, then the answer as int(x * 10^15), because
# a printed float carries six digits.

let STEPS: int = 10;

def eval_a(i: int, j: int) -> float:
    return 1. / float(((i + j) * (i + j + 1) shr 1) + i + 1);
::

def multiply_av(u: dynarray[float, 1], ref v: dynarray[float, 1]) -> void:
    let n: int = u.dimensions(0);
    for i in range(n):
        var s: float = 0.;
        for j in range(n):
            s += eval_a(i, j) * u[j];
        ::
        v[i] = s;
    ::
::

def multiply_atv(u: dynarray[float, 1], ref v: dynarray[float, 1]) -> void:
    let n: int = u.dimensions(0);
    for i in range(n):
        var s: float = 0.;
        for j in range(n):
            s += eval_a(j, i) * u[j];
        ::
        v[i] = s;
    ::
::

def multiply_atav(u: dynarray[float, 1], ref v: dynarray[float, 1],
                  ref tmp: dynarray[float, 1]) -> void:
    multiply_av(u, ref tmp);
    multiply_atv(tmp, ref v);
::

def spectral_norm(n: int) -> float:
    var u: dynarray[float, n];
    var v: dynarray[float, n];
    var tmp: dynarray[float, n];
    for i in range(n):
        u[i] = 1.;
    ::
    for step in range(STEPS):
        multiply_atav(u, ref v, ref tmp);
        multiply_atav(v, ref u, ref tmp);
    ::
    var vbv: float = 0.;
    var vv: float = 0.;
    for i in range(n):
        vbv += u[i] * v[i];
        vv += v[i] * v[i];
    ::
    return sqrt(vbv / vv);
::

let n: int = int(argv(1));
let trials: int = int(argv(2));
var best: float = 1.0e300;
var answer: float = 0.;
for trial in range(trials):
    let started: float = now();
    answer = spectral_norm(n);
    best = min(best, now() - started);
::
print("seconds", best);
print(int(answer * 1.0e15));
```

## Recorded with

| Recorded with | |
| --- | --- |
| Machine | i5-8350u: Intel(R) Core(TM) i5-8350U CPU @ 1.70GHz |
| Operating system | Windows-10-10.0.19045-SP0 |
| Recorded | 2026-10-12, at commit `65e42353`, with uncommitted changes |
| BUCHAR | 0.1.0 on LLVM 22.1.8, `-O 2`, CPU baseline x86-64-v3 (llvm-mingw-release-dev-win) |
| C++ | clang version 22.1.8, `-O2 -std=c++17 -march=x86-64-v3 -ffp-contract=off -static` |
| Python | Python 3.13.15, NumPy 2.2.5 |
| Trials | the smallest of 3, each timed inside the program |
| Sizes | n = 100, 1 000, 5 500 |

## What this does not measure

- **A tuned spectral norm.** The published fast programs vectorize the
  products by hand and run them on several threads; no lane here does either.
- **Memory.** Time only.
