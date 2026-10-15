<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# LU factorisation - one program, three languages, row updates that shrink

Gaussian elimination without pivoting, written as the same program in BUCHAR,
C++ and Python. The question: what a triangular loop nest over
`matrix[float, n, n]` compiles to - the same row update as `matmul`'s, but with
loops that start at `k + 1`, so each row is shorter than the last.

```powershell
python benchmarks/cross_language/lu/run.py --build dev
python benchmarks/cross_language/lu/run.py --build dev --sizes 100,300
python benchmarks/cross_language/lu/run.py --build dev --json r.json
```

The conventions every cross-language benchmark keeps - the clock inside each
program, the smallest of several trials, one LLVM for both compiled lanes,
every answer checked - are in [the directory's README](../README.md). The fill
and the checksum are `matmul/`'s.

## The program

`lu.py` is the readable statement of it; the other lanes follow it line for
line.

- **The matrix** is `fill(n, 2)` from `matmul`, with each diagonal entry
  replaced by the sum of its row's absolute values plus 1. It is strictly
  diagonally dominant, so no pivot is needed and none is small. It is built
  before the timed trials.
- **A trial** copies the matrix by assignment and factors the copy in place,
  right looking: for each `k`, each row `i > k` divides `a[i, k]` by the pivot
  `a[k, k]`, and subtracts that multiplier times row `k` from the rest of the
  row, `j > k`. The strict lower triangle then holds `L`, the rest `U`.
- **The answer** is one integer, `matmul`'s weighted sum of the factored
  matrix in index order, computed after the timed trials and printed as
  `int(sum * 10^6)`.

| Lane | The matrix | The copy | The factorisation |
| --- | --- | --- | --- |
| `lu.bu` | `matrix[float, n, n]` | `factors = a;` | `factor_inplace(ref factors, n)`, the loop |
| `lu.cpp` | a flat `std::vector<double>` | `factors = a;` | `factor_inplace(factors, n)`, the loop |
| `lu.py` | lists of lists | a list of row copies | the loop |
| `lu_reference.py` | the reference row: a NumPy array | `a.copy()` | per `k`, the column divided by the pivot and an outer product subtracted from the trailing block |

## How it is checked

The checksum exactly, against NumPy's. An entry of the factored matrix goes
through the same divisions and subtractions, in the same order of `k`, in
every lane and in NumPy's rank-1 updates, with nothing fused, so all of them
produce the same bits; they agree at every size each runs. The pure-Python
lane stops at `--python-max-size` (300).

**NumPy is required**, as the reference row and the oracle at every size
(`DG-BENCHMARK-6-A`). LAPACK's factorisation was not used: it pivots, so its
factors differ from the lanes', and it would have needed SciPy as well. The
reference writes each outer product into one buffer allocated per
factorisation, through `numpy.outer`'s `out`; that ran 1.3-1.4x faster than a
new array per step at `n = 300` and 1000, and its time is still dominated by
the `n` Python-level steps, which is why the compiled lanes beat it.

## Results

The recorded results - the table, the figures and the record that produced them -
are on [the benchmark's page](../../../docs/languages/buchar/benchmarks/cross_language/lu.md).
`run.py --record <machine>` writes the record, `results/<machine>.json`, and
`benchmarks/generate_content.py` draws the page's tables and figures from it.
This README keeps no copy, so each number has one source.

## What the loop compiles to

The row update vectorizes in both compiled lanes, 16 elements an iteration in
four `<4 x double>` operations, as `matmul`'s does, and both finish each row
alike: a 4-wide vector loop, then a scalar loop unrolled four times. BUCHAR's
bounds check on `j` is in neither. LLVM's inductive range check elimination,
which 6-8 added to `-O 2`, splits the loop into a main loop that runs
unchecked as far as the extents allow, and a checked loop after it that runs
only when a row would pass an extent, so it fails where the checked loop
would.

Until `BUCLE/OPT-5` it split nothing here. Its first round ran before
inlining, where the checks were still calls; it took the inner loop's entry
guard `k + 1 < n` for the outer loop's check and split the outer loop by it,
which lost the one fact that proves the inner loop's start below its bound.
The check stayed in the loop as a second exit, the vectorizer covered only the
trip count both exits allowed, and the last 1 to 16 elements of every row ran
one at a time, each checked: 1.30x C++ at `n = 50` and 1.05x at 200, smallest
of 200 trials on the i7-10700, against 1.10x and 1.02x after.

The split costs code. Every loop of the nest is split, the outer two by the
entry guards of the loops inside them, and `factor_inplace` grows from 181 to
1575 lines of optimised IR.

## What the gap is made of

What is left is a few percent at short rows: 1.13x C++ at `n = 30`, 1.10x at
50, 1.05x at 100, 1.02x at 200, and none at 500, smallest of 200 trials. It
was not taken apart further.

**The copy is `std::vector`'s.** Since `BUCHAR/6-12`, `factors = a;` copies
into the storage `factors` already has, because nothing else holds it and the
two arrays have one shape. Before, it gave `factors` a new array and freed the
old one. At `n = 100` the new array's pages faulted in again every trial - 20
page faults a trial, one per 4 KB of its 80 KB, against none at `n = 80` or
`n = 104` on the i5-8350U - and the copy took about 45 µs instead of 4: the
Windows heap evidently returns a freed block of that size to the operating
system. C++ written to allocate a new copy every trial took the same 20
faults. BUCHAR ran 1.5-1.6x the checked C++ from `n = 88` or a little below to
`n = 101`, and 1.8x C++ at `n = 100`. On the i7-10700, smallest of 200 trials,
the change took `n = 96` from 90 µs to 59, `n = 100` from 97 to 65 and
`n = 104` from 107 to 72, where the window evidently reaches further; `n = 80`
and 300 did not move.

The data's alignment, which costs `matmul` 15% at `n = 300`, costs nothing
here: each step starts its rows at a new column, so no alignment lasts.

## Layout

| File | What it is |
| --- | --- |
| `lu.py` | the program, and the pure-Python lane |
| `lu.bu` | the BUCHAR lane |
| `lu.cpp` | the C++ lane |
| `lu_reference.py` | the reference row, NumPy |
| `run.py` | builds, runs, checks and tabulates, on `../driver.py` |

## What this does not measure

- **A tuned factorisation.** LAPACK's blocks the trailing update into matrix
  products, pivots and runs on every core; no lane does, and the NumPy
  reference does not either.
- **Pivoting.** The matrix is chosen so that none is needed; a row search and
  swap would add a pass over a column per step.
- **Memory.** Time only.
