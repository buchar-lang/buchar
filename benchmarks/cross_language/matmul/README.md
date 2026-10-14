<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Matrix product - one program, three languages, and BUCHAR's own `a * b`

The dense product `C = A B` of two `n x n` matrices as a hand-written triple
loop, the same program in BUCHAR, C++ and Python, and a second BUCHAR lane that
writes `a * b` instead. Two questions: what the loop over `matrix[float, n, n]`
compiles to against C++'s over a flat `std::vector<double>`, and whether a
BUCHAR programmer should write the loop at all.

```powershell
python benchmarks/cross_language/matmul/run.py --build dev
python benchmarks/cross_language/matmul/run.py --build dev --sizes 100,300
python benchmarks/cross_language/matmul/run.py --build dev --json r.json
```

The conventions every cross-language benchmark keeps - the clock inside each
program, the smallest of several trials, one LLVM for both compiled lanes,
every answer checked - are in [the directory's README](../README.md). `lu/`
shares this benchmark's fill, checksum and reference library.

## The program

`matmul.py` is the readable statement of it; the other lanes follow it line
for line.

- **The matrices** are `A = fill(n, 1)` and `B = fill(n, 4)`, where
  `fill(n, seed)[i, j] = float((7 i + 3 j + seed) % 10 + 1)`: the values 1 to
  10, never zero. The runtime's product skips the row update for a zero
  `a[i, p]`, which the loops do not, so a fill with zeros would hand the
  operator lane less work.
- **The product** is one call that allocates `C`, zeroed, and fills it in
  `i-k-j` order: `aip = a[i, p]` once, then `c[i, j] += aip * b[p, j]` over a
  row. The runtime's product allocates its result in the call, so every loop
  lane allocates `C` in the call too.
- **The answer** is one integer, `sum over i, j of C[i, j] * ((i + 2j) % 5 + 1)`
  in index order, computed after the timed trials and printed with `int`.

| Lane | The matrices | The product |
| --- | --- | --- |
| `matmul.bu` | `matrix[float, n, n]` | the loop, `var c: matrix[float, n, n]` declared in the call |
| `matmul_operator.bu` | `matrix[float, n, n]` | `return a * b;` |
| `matmul.cpp` | a flat `std::vector<double>`, indexed `i * n + j` | the loop, `matrix c(n * n, 0.0)` in the call |
| `matmul.py` | lists of lists | the loop |
| `matmul_reference.py` | the reference row: NumPy arrays | `a @ b`, OpenBLAS |

## How it is checked

The checksum exactly, against NumPy's. Every entry of `C` is an integer no
larger than `100 n`, and the checksum is below 2^53 at `n = 1000`, so no
rounding happens anywhere: a BLAS adds the products in an order of its own and
still computes the same bits. The pure-Python lane stops at
`--python-max-size` (300).

**NumPy is required**, as the reference row and the oracle at every size.
Its `a @ b` runs on every core OpenBLAS finds - eight threads on the
i5-8350U - because that is what a NumPy user gets; there, with
`OPENBLAS_NUM_THREADS=1`, it took 59 µs, 1.2 ms and 45 ms at the three sizes,
against 0.14 ms, 0.61 ms and 18 ms threaded.

## Results

The recorded results - the table, the figures and the record that produced them -
are on [the benchmark's page](../../../docs/languages/buchar/benchmarks/cross_language/matmul.md).
`run.py --record <machine>` writes the record, `results/<machine>.json`, and
`benchmarks/generate_content.py` draws the page's tables and figures from it.
This README keeps no copy, so each number has one source.

## What the loop compiles to

The same thing in all three compiled forms. BUCHAR's `multiply`, the runtime's
`buchar_linalg_matmul_f64` (a C fragment, `buchar_linalg_rt.c`) and clang's
loop each turn the innermost loop into four `<4 x double>` multiplies and four
adds, 16 elements an iteration, behind one runtime check that `C` and `B` do
not overlap, with a 4-wide epilogue; nothing is fused. In BUCHAR every access is
hoisted (6-3) and the bounds checks are split off the main loop (6-8). The
machine code of the three inner loops is the same instruction for instruction.
So the gaps below are not code generation.

## What the gap is made of

The probe that specified this benchmark saw the loop's ranking against C++
invert between `n = 300` and `n = 1000`. Smallest of 50 trials at 300 and of
8 at 1000, on the i5-8350U and before `BUCHAR/6-11`:

| Variant | `n = 300` | `n = 1000` |
| --- | ---: | ---: |
| C++, data 32-byte aligned | 4.25-4.32 ms | 0.43-0.48 s |
| C++, data 16 bytes past a 32-byte boundary | 4.95-5.05 ms | 0.43-0.47 s |
| C++, as written | 4.63-4.79 ms | 0.44-0.46 s |
| BUCHAR (operator) | 4.94-5.01 ms | 0.43-0.44 s |
| BUCHAR, as built | 5.35-5.43 ms | 0.43-0.48 s |
| BUCHAR, the same machine code 16 bytes later | 5.05-5.27 ms | - |

- **At `n = 1000` there is no gap.** `B` is 8 MB, larger than the 6 MB L3
  cache, and is streamed once per row of `C`; memory decides, and every variant
  falls within the same band of run-to-run noise. Which lane wins there is that
  noise.
- **At `n = 300` the data's alignment cost about 15%, until `BUCHAR/6-11`.**
  A `matrix` stores its elements inside the same allocation as its
  descriptor. They used to start 80 bytes past the `calloc` address, and the
  heap returns blocks this large on a 32-byte boundary, so a rank-2 array's
  first element was always 16 bytes past one and every second 32-byte load or
  store spanned two cache lines. `std::vector`'s data was 32-byte aligned
  here; C++ with its data moved 16 bytes ran at the operator lane's speed.
  The store now starts at the first 32-byte boundary past the descriptor,
  whatever the heap returns. On the i7-10700, smallest of 20 trials, the loop
  lane went from 4.43-4.46 ms to 3.70-3.80 ms against C++'s 3.94-4.06 ms, and
  the operator lane from 4.22-4.37 ms to 3.69-3.98 ms.
- **The remaining 8% of the loop lane was code placement,** on the
  i5-8350U. The recorded binary's inner loop ends in a compare-and-branch that straddles a 32-byte
  boundary, which the microcode mitigating Intel's jump-conditional-code
  erratum makes slower on this CPU. Linked by clang from the same optimised IR,
  `multiply` was byte-for-byte the same 16 bytes later and lost the 8% at
  `n = 300` and 25% at `n = 100`. C++ is exposed the same way and was not hit.
  It is luck, as `heat2d`'s units lane was, not code generation.
- **At `n = 100`** the recorded C++ lane is the one that lost to placement.
  On the i7-10700 its binary, built as `run.py` builds it, takes 128-129 µs;
  the same source built with `-mbranches-within-32B-boundaries`, which pads
  branches off the erratum's boundary, takes 97 µs, beside the BUCHAR lanes'
  99-104 µs. The recorded 0.73-0.79x there is C++'s misfortune, not a BUCHAR
  gain, and a rebuild from another path can move it either way.

**Should a BUCHAR programmer write the loop?** No: `a * b` is the same loop,
compiled by clang, and ran as fast at every size, within run-to-run noise. It also escaped
the placement the loop lane lost on.

## Layout

| File | What it is |
| --- | --- |
| `matmul.py` | the program, and the pure-Python lane |
| `matmul.bu` | the BUCHAR lane, the loop |
| `matmul_operator.bu` | the BUCHAR (operator) lane, `a * b` |
| `matmul.cpp` | the C++ lane |
| `matmul_reference.py` | the reference row, NumPy |
| `run.py` | builds, runs, checks and tabulates, on `../driver.py` |

## What this does not measure

- **A tuned product.** A BLAS blocks the matrices for the caches, packs them
  and runs on every core; no lane does any of that, which is why NumPy is 20
  to 25 times faster than the compiled lanes at `n = 1000`.
- **Allocation.** Every lane allocates `C` inside the timed call, so the
  figure includes it - about 20 page faults a trial at `n = 100` in every
  lane - but nothing compares allocators.
- **Memory.** Time only.
