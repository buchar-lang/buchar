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
four `<4 x double>` operations, as `matmul`'s does. The difference is the
remainder of each row. Clang's C++ finishes it with a 4-wide vector loop and
then a scalar loop unrolled four times. BUCHAR's keeps the bounds check on `j`
as a second exit of the loop, so the vectorizer covers only the trip count both
exits allow and leaves the last 1 to 16 elements of every row to a scalar loop
that still checks each one, with no 4-wide step.

The check survives because LLVM's inductive range check elimination, which
6-8 added to `-O 2` to split checks off a loop, splits nothing here. A probe
narrowed it to the loop's start: a loop whose start is an enclosing loop's
induction variable, `for k: for j in range(k + 1, n)`, keeps every check, while
the same nest over `range(n)`, or `range(k + 1, n)` for a `k` that is not a
loop variable, is split. `BUCLE/OPT-5` is queued for it; it is the loop shape
of every triangular algorithm.

## What the gap is made of

C++ written with the same check - every subscript compared with its extent,
unsigned, trapping - compiles to BUCHAR's loop shape and runs at BUCHAR's
speed: smallest of 200 trials on the i5-8350U, before the record moved to the
i7-10700,

| n | C++ | C++, checked as BUCHAR checks | BUCHAR |
| ---: | ---: | ---: | ---: |
| 50 | 11 µs | 14 µs | 15 µs |
| 200 | 536 µs | 570 µs | 575 µs |

So the gap is the check's scalar tail, a few percent and shrinking as rows
lengthen.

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
