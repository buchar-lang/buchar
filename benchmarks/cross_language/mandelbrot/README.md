<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Mandelbrot - one program, three languages, complex arithmetic

The Computer Language Benchmarks Game's mandelbrot without its bit packing,
written as the same program in BUCHAR, C++ and Python. The question: what
BUCHAR's `complex` compiles to in a hot loop - whether `z * z + c` is a handful
of multiplies and adds, or carries the NaN recovery that C's Annex G requires
of a complex multiply.

```powershell
python benchmarks/cross_language/mandelbrot/run.py --build dev
python benchmarks/cross_language/mandelbrot/run.py --build dev --sizes 200,1000
python benchmarks/cross_language/mandelbrot/run.py --build dev --json r.json
```

The conventions every cross-language benchmark keeps - the clock inside each
program, the smallest of several trials, one LLVM for both compiled lanes,
every answer checked - are in [the directory's README](../README.md). This one
adds a second C++ lane (`DG-BENCHMARK-4-A`), below.

## The program

`mandelbrot.py` is the readable statement of it; the other lanes follow it
line for line.

- **The grid** is `n x n` points over `[-1.5, 0.5] x [-1, 1]`; the point in
  column `x` and row `y` is `c = (2x/n - 1.5) + (2y/n - 1) i`, each coordinate
  computed as `(2.0 * x) / n` and then offset in every lane.
- **The iteration** starts from `z = 0` and computes `z = z * z + c` in the
  language's complex type, at most 50 times. A point escapes at the first
  iteration `k`, counted from 1, after which `|z|^2 > 4`, tested as the squared
  magnitude - never `abs(z) > 2`, whose square root rounds.
- **The answer** is the number of points that never escape and the sum of `k`
  over those that do. A trial is the whole grid.

| Lane | `z` and `c` | The escape test |
| --- | --- | --- |
| `mandelbrot.bu` | `complex` | `abs2(z) > LIMIT` |
| `mandelbrot.cpp` | `std::complex<double>` | `std::norm(z) > LIMIT` |
| `mandelbrot_unguarded.cpp` | `std::complex<double>`, built with `-fcx-limited-range` | `z.real() * z.real() + z.imag() * z.imag() > LIMIT` |
| `mandelbrot.py` | `complex` | `z.real * z.real + z.imag * z.imag > LIMIT` |
| `mandelbrot_reference.py` | the reference row: blocks of about 2^14 points as a NumPy complex array, iterated in place over the points still inside | the same, over the array |

## Two C++ lanes

C++ as written carries two guards that BUCHAR does not:

- **Annex G recovery in the multiply.** Clang follows the inline product with
  `fcmp uno` on each component and, if both are NaN, a call to `__muldc3`.
  `-fcx-limited-range` removes it.
- **Infinity tests in `std::norm`.** libc++ tests both components with
  `fabs(x) == inf` before squaring. No flag removes it.

Neither fires here - a point stops at `|z|^2 > 4`, far below overflow. `C++` is
the program as written and the baseline of every ratio; `C++ (unguarded)` is
`mandelbrot_unguarded.cpp`, the same program with neither guard. `run.py`
passes the flag to `driver.build_cpp` and to the lane, so the record keeps it.

## How it is checked

Both counts exactly, against NumPy's. Every lane and NumPy perform the same
operations in the same order and fuse none, so a boundary point escapes at the
same iteration everywhere; all of them agree at every size each runs. The
Benchmarks Game publishes a bitmap, not these counts (`DG-BENCHMARK-4-B`), so
the reference has no published value to be held to.

**NumPy is required**, as the reference row and the oracle at every size. The
pure-Python lane stops at `--python-max-size` (1000).

## Results

The recorded results - the table, the figures and the record that produced them -
are on [the benchmark's page](../../../docs/languages/buchar/benchmarks/cross_language/mandelbrot.md).
`run.py --record <machine>` writes the record, `results/<machine>.json`, and
`benchmarks/generate_content.py` draws the page's tables and figures from it.
This README keeps no copy, so each number has one source.

## What `z * z + c` compiles to

In BUCHAR's optimised IR the iteration is three `fmul` and four `fadd`/`fsub` -
`zr * zi + zi * zr` becomes one product added to itself - then `abs2`'s two
`fmul` and an `fadd`, and one `fcmp`. No call, no NaN test, and the 50-step loop
is unrolled twice. Clang's C++ computes the same product and adds the guards
above. Neither has a vector type in its IR or a packed instruction in its
machine code: both keep `zr` and `zi` in scalar registers, so the probe's
question whether either compiler packs the complex arithmetic is answered no.

## What the gap is made of

The guards, and nothing else. The C++ lane built each way, `n = 4000`, smallest
of five, on the reference machine:

| Variant | seconds |
| --- | ---: |
| C++, as written | 1.58 |
| C++, `-fcx-limited-range` | 1.54 |
| C++, `std::norm` written out | 1.45 |
| C++, both (`C++ (unguarded)`) | 1.39 |
| BUCHAR | 1.38 |

The infinity tests in `std::norm` cost about three times what the multiply's
recovery does; why, the IR does not say - both are branches that never go the
other way. With neither, C++ and BUCHAR agree to within half a percent.

## Layout

| File | What it is |
| --- | --- |
| `mandelbrot.py` | the program, and the pure-Python lane |
| `mandelbrot.bu` | the BUCHAR lane |
| `mandelbrot.cpp` | the C++ lane, as written |
| `mandelbrot_unguarded.cpp` | the C++ lane without the two guards |
| `mandelbrot_reference.py` | the reference row, NumPy |
| `run.py` | builds, runs, checks and tabulates, on `../driver.py` |

## What this does not measure

- **A tuned Mandelbrot.** The published fast programs compute eight points at
  once in vector registers and run the rows on several threads; no lane here
  does either.
- **The bitmap.** No lane packs or writes the image.
- **Memory.** Time only.
