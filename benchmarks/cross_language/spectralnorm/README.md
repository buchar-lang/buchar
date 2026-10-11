<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Spectral norm - one program, three languages, a call per element

The Computer Language Benchmarks Game's spectral-norm, written as the same
program in BUCHAR, C++ and Python. The question: how fast BUCHAR runs a
floating-point loop that calls a small function for every element, and whether
it removes the call as C++ does.

```powershell
python benchmarks/cross_language/spectralnorm/run.py --build dev
python benchmarks/cross_language/spectralnorm/run.py --build dev --sizes 100,1000
python benchmarks/cross_language/spectralnorm/run.py --build dev --json r.json
```

The conventions every cross-language benchmark keeps - the clock inside each
program, the smallest of several trials, one LLVM for both compiled lanes,
every answer checked - are in [the directory's README](../README.md).

## The program

`spectralnorm.py` is the readable statement of it; the other lanes follow it
line for line.

- **The matrix** is `A[i][j] = 1 / ((i + j)(i + j + 1) / 2 + i + 1)`, truncated
  to `n x n` and never stored: `eval_a(i, j)` computes one element, with the
  denominator as an exact integer, and is called for every element of every
  product. The halving is a right shift by one in every lane - `shr 1` in
  BUCHAR, `>> 1` in C++ and Python - which is exact because the product is
  never negative.
- **The iteration** starts from `u` all ones and runs 10 steps of
  `v = A^T A u` then `u = A^T A v`, each product as `A` times the vector and
  then `A^T` times that, every sum in index order. A trial is the whole
  iteration.
- **The answer** is `sqrt(u.v / v.v)`, the largest singular value of `A`.

| Lane | Vectors |
| --- | --- |
| `spectralnorm.bu` | `dynarray[float, 1]`, `eval_a` a `def` |
| `spectralnorm.cpp` | `std::vector<double>`, `eval_a` an ordinary function |
| `spectralnorm.py` | lists |
| `spectralnorm_reference.py` | the reference row: `A` built once per trial as a NumPy matrix, each product `A @ x` or `A.T @ x` |

## How it is checked

Every program prints the answer as `int(x * 10^15)`, because BUCHAR prints a
`float` with six significant digits, and the driver accepts a relative
difference up to 1e-12 from the reference. The three lanes perform the same
operations and agree exactly; NumPy's BLAS sums in its own order and differs in
the last bits.

The reference is itself checked before it is trusted: at `n = 100` and
`n = 5500` its answer rounded to nine places must be the published
`1.274219991` and `1.274224153`.

**NumPy is required**, as the reference row and the oracle at every size. The
pure-Python lane stops at `--python-max-size` (1000).

## First results

Dev tree at `77e22838`, one Windows 10 machine, smallest of
three trials, every lane agreeing with the reference:

| n | BUCHAR | C++ | Python lane | NumPy (reference) |
| ---: | ---: | ---: | ---: | ---: |
| 100 | 0.64 ms (1.42x) | 0.45 ms | 82 ms (181x) | 0.21 ms |
| 1000 | 67 ms (1.34x) | 50 ms | 11.5 s (229x) | 67 ms |
| 5500 | 2.08 s (1.44x) | 1.45 s | skipped | 2.09 s |

The ratio is to C++. NumPy builds the whole matrix each trial - 242 MB at
`n = 5500` - and spends most of its time doing so; the products themselves are
the fast part.

## BUCHAR inlines the call

The prediction was that `eval_a` would be inlined, because it is a handful of
integer operations and one divide; the optimised IR confirms it. No call to
`eval_a` remains in `multiply_av`, `multiply_atv` or `multiply_atav`. The call
costs one thing in source: lowering decides whether a loop can keep its
`dynarray` header in registers before LLVM inlines anything, and a loop that
calls a user function is refused (`6-3`), so the inner loop keeps a bounds check
on `u[j]` and re-reads `u`'s store pointer and stride every element. Writing
`eval_a`'s expression into the loop by hand removes all of that, and gains
about 3%.

## After the shift

`BUCHAR/1-60` gave BUCHAR `shr`, and every lane's `/ 2` became a shift by one.
Dev tree, same machine, smallest of three, every lane agreeing with the
reference:

| n | BUCHAR | C++ | Python lane | NumPy (reference) |
| ---: | ---: | ---: | ---: | ---: |
| 100 | 0.59 ms (1.32x) | 0.45 ms | 88 ms (194x) | 0.21 ms |
| 1000 | 64 ms (1.31x) | 49 ms | 13.1 s (269x) | 54 ms |
| 5500 | 2.04 s (1.37x) | 1.49 s | skipped | 2.28 s |

The gain is a few percent, inside run-to-run spread, and not the 15% the
`-fwrapv` rows below suggest: the division alone was not that cost. The loop
that is not unrolled remains.

## What the gap is made of

Not the call. Two other differences, each shown by building C++ the way BUCHAR
builds, at `n = 2000`, smallest of three:

| Variant | seconds |
| --- | ---: |
| C++, plain | 0.19 |
| C++, `-fwrapv` | 0.22 |
| C++, `-fno-unroll-loops` | 0.19-0.20 |
| C++, `-fwrapv -fno-unroll-loops` | 0.24-0.26 |
| BUCHAR | 0.25-0.26 |

- **Integer arithmetic wraps.** BUCHAR defines overflow as wrapping, so
  `(i + j) * (i + j + 1)` may be negative as far as LLVM knows, and `// 2` stays
  a signed division with a sign correction. In C++ overflow is undefined, so
  clang proves the product non-negative and shifts once. `-fwrapv` gives C++
  BUCHAR's rule and its speed. This is the language contract, not a defect, and
  the program now states what the author knows: every lane halves with a shift,
  and BUCHAR's `eval_a` compiles to one `ashr` where it had an `sdiv`.
- **The loop is not unrolled.** Clang unrolls the inner loop four times; BUCLE
  does not. Alone that costs C++ little, but beside the longer division it
  costs another 10-15%. BUCLE's middle end runs without a target (`BUCLE/OPT-2`); whether that is
  the reason here is not established, since `--lto`, which does run with one,
  leaves this figure where it is.

Neither compiled lane vectorizes the loop: each sum is in index order, and
without permission to reassociate, clang keeps it scalar too.

## Layout

| File | What it is |
| --- | --- |
| `spectralnorm.py` | the program, and the pure-Python lane |
| `spectralnorm.bu` | the BUCHAR lane |
| `spectralnorm.cpp` | the C++ lane |
| `spectralnorm_reference.py` | the reference row, NumPy |
| `run.py` | builds, runs, checks and tabulates, on `../driver.py` |

## What this does not measure

- **A tuned spectral norm.** The published fast programs vectorize the
  products by hand and run them on several threads; no lane here does either.
- **Memory.** Time only.
