<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Heat stencil - one program, three languages, and the price of units

The 2-D heat equation on the unit square by an explicit five-point stencil,
written as the same program in BUCHAR, C++ and Python. Two questions: how fast
BUCHAR runs a floating-point loop over a 2-D array that C++ also runs, and
whether typing that loop's quantities - temperatures, lengths, times - costs
anything when it runs.

```powershell
python benchmarks/cross_language/heat2d/run.py --build dev
python benchmarks/cross_language/heat2d/run.py --build dev --sizes 100,300
python benchmarks/cross_language/heat2d/run.py --build dev --json r.json
```

The conventions every cross-language benchmark keeps - the clock inside each
program, the smallest of several trials, one LLVM for both compiled lanes,
every answer checked - are in [the directory's README](../README.md).

## The program

`heat.py` is the readable statement of it; the other lanes follow it line for
line.

- **The problem.** `n x n` nodes, `dx = 1 / (n - 1)` m, diffusivity `1e-4`
  m^2/s, `dt = 0.2 dx^2 / alpha` - inside the explicit scheme's stability
  limit of 1/4. Every node starts at 300 K and the edge `i = 0` is held at
  400 K.
- **A step** writes every interior node of a second grid from the first and
  swaps them, with the operands in one order in every lane:
  `u + alpha * dt / (dx * dx) * (N + S + W + E - 4 u)`. A trial is the
  initialisation plus 100 steps.
- **The answer** is the mean temperature and the nodes `(1, n/2)`, `(5, n/2)`,
  `(20, n/2)` and `(1, 1)`. Heat travels one node a step, so the nodes are
  chosen to be reached; `n` must be at least 22.

| Lane | Grid |
| --- | --- |
| `heat.bu` | `dynarray[float, 2]`, swapped by `swap(ref u, ref v)` |
| `heat_units.bu` | `dynarray[temperature, 2]`, with `alpha: diffusivity`, `dt: duration`, `dx: length` |
| `heat.cpp` | one `std::vector<double>`, indexed `i * n + j` |
| `heat.py` | a list of lists |
| `heat_reference.py` | the reference row: each step as one NumPy expression over shifted slices |

`heat_units.bu` is `heat.bu` with its quantities typed, so the stencil's
`alpha * dt / (dx * dx)` is checked to be dimensionless while compiling. It is
a lane of this benchmark rather than one of its own because the question it
answers - does a dimension cost anything at run time - is a comparison with
`heat.bu`, not with C++.

There is no whole-array BUCHAR lane. NumPy's form needs arithmetic on shifted
views, and a BUCHAR `view` has no `+`, `-` or scalar `*`; the only whole-array
form left would copy each shifted grid first, which nobody would write.

## How it is checked

BUCHAR prints a `float` with six significant digits and has no format with
more, so every program prints each value as `int(kelvin * 10^9)`, and the
driver accepts a relative difference up to 1e-9. Every node is computed by the
same floating-point operations in every lane - which is why the C++ lane is
built with `-ffp-contract=off` - and agrees exactly; the tolerance is for the
mean, which NumPy sums pairwise and the lanes in order.

**NumPy is required.** It is the reference row and the oracle at every size,
including the sizes the pure-Python lane is too slow to run, and Python's
standard library has no tuned array kernel to replace it. Without NumPy the
driver stops before building anything. The pure-Python lane stops at
`--python-max-size` (300).

## First results

Dev tree at `6cbca80d`, one Windows 10 machine, smallest of three trials,
every lane agreeing with the reference:

| n | BUCHAR | BUCHAR (units) | C++ | Python lane | NumPy (reference) |
| ---: | ---: | ---: | ---: | ---: | ---: |
| 100 | 2.39 ms (5.2x) | 1.76 ms (3.8x) | 0.46 ms | 270 ms (587x) | 7.1 ms |
| 300 | 23.3 ms (3.1x) | 18.5 ms (2.4x) | 7.5 ms | 2.69 s (356x) | 465 ms |
| 1000 | 415 ms (2.0x) | 306 ms (1.4x) | 211 ms | skipped | 3.28 s |

The ratio is to C++. The C++ figure moves by up to 70% between runs at
`n = 300` on this machine; the BUCHAR figures by less. NumPy is slower than
every compiled lane because each of its operators writes a whole temporary
grid: a step is about eight passes over memory where a lane makes one.

## Units cost nothing

`step`, `simulate` and `initialise` compile to the same optimised LLVM IR in
both BUCHAR lanes, instruction for instruction: a dimension exists only while
compiling. The two lanes differ only in their top-level code - `heat.bu`'s
program-level `u`, `best` and `total` are module globals, `heat_units.bu`'s
are inside `using` and so are locals - which runs outside the timed bracket.

The units lane is nevertheless 15-30% faster, run after run. It is code
placement: the same machine code for `step` sits 0x70 bytes lower in
`heat_units.exe`, and its inner loop starts on a 64-byte boundary where
`heat.exe`'s starts 48 bytes into one. Read the gap between the two BUCHAR rows
as the size of an alignment effect, not as a property of units.

## What the gap is made of

C++ runs the inner loop four doubles wide; BUCHAR runs it one at a time, with a
branch to `buchar_dynarray_oob` beside every access. The loop bound is
`u.dimensions(0)`, but each access is checked against `u`'s second extent and
both of `v`'s, which nothing in `step` relates to that bound, so no check can
be dropped and a loop with an exit in every iteration cannot be vectorised.

Two C++ variants, built the same way, separate the cost of checking from the
cost of these checks. Smallest of five trials; the first two rows are one
interleaved run and the last two another:

| Variant | n = 300 | n = 1000 | vector instructions |
| --- | ---: | ---: | ---: |
| C++, plain | 4.6 ms | 192 ms | 12 |
| C++, libc++ hardening (`_LIBCPP_HARDENING_MODE_FAST`) | 4.2 ms | 194 ms | 12 |
| C++, each axis checked against extents the compiler cannot relate to the bound | 22.0 ms | 300 ms | 0 |
| BUCHAR | 21.4 ms | 294 ms | 0 |

Checked C++ keeps C++'s speed; C++ checked the way BUCHAR checks runs at
BUCHAR's. The gap narrows as `n` grows because two 1000 x 1000 grids are 16 MB
and the loop becomes bound by memory rather than by arithmetic. The defect is
`BUCHAR/6-8`, and the variants were throwaway sources whose log records how to
rebuild them. `6-8` split the loop into a check-free main loop and checked
loops around it, and `BUCLE/OPT-2` gave the `-O 2` middle end the target that
vectorizes the main loop. With both, smallest of five, identical output:

| n | C++ | BUCHAR before `OPT-2` | BUCHAR |
| ---: | ---: | ---: | ---: |
| 300 | 3.4 ms | 8.5 ms | 3.6 ms (1.04x) |
| 1000 | 70 ms | 139 ms | 80 ms (1.14x) |

## Layout

| File | What it is |
| --- | --- |
| `heat.py` | the program, and the pure-Python lane |
| `heat.bu` | the BUCHAR lane |
| `heat_units.bu` | the BUCHAR lane with its quantities typed |
| `heat.cpp` | the C++ lane |
| `heat_reference.py` | the reference row, NumPy |
| `run.py` | builds, runs, checks and tabulates, on `../driver.py` |

## What this does not measure

- **A tuned stencil.** No lane blocks for cache, uses threads, or calls a
  library; NumPy is the only tuned code here, and it is not ranked.
- **Units anywhere but inside a loop of arithmetic.** Printing, converting
  and `rebase` are not exercised.
- **Memory.** Time only.
