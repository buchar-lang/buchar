<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../../benchmarks/cross_language/heat2d.md","benchmark":"benchmarks/cross_language/heat2d"} -->
# Heat stencil - and the price of units

The 2-D heat equation on the unit square by an explicit five-point stencil,
written as the same program in BUCHAR, C++ and Python. Two questions: how fast
BUCHAR runs a floating-point loop over a 2-D array that C++ also runs, and
whether typing that loop's quantities - temperatures, lengths, times - costs
anything when it runs.

The rules every benchmark here keeps are on
[How the cross-language benchmarks are measured](method.md).

## The program

- **The problem.** `n x n` nodes, `dx = 1 / (n - 1)` m, diffusivity `1e-4`
  m^2/s and `dt = 0.2 dx^2 / alpha`, inside the explicit scheme's stability
  limit of 1/4. Every node starts at 300 K and the edge `i = 0` is held at
  400 K.
- **A step** writes every interior node of a second grid from the first and
  swaps them, with the operands in one order in every lane:
  `u + alpha * dt / (dx * dx) * (N + S + W + E - 4 u)`. A trial is the
  initialisation plus 100 steps.
- **The answer** is the mean temperature and four nodes near the heated edge.

| Lane | Grid |
| --- | --- |
| BUCHAR | `dynarray[float, 2]`, swapped by `swap(ref u, ref v)` |
| BUCHAR (units) | `dynarray[temperature, 2]`, with `alpha: diffusivity`, `dt: duration`, `dx: length` |
| C++ | one `std::vector<double>`, indexed `i * n + j` |
| Python | a list of lists |
| NumPy (reference) | each step as one NumPy expression over shifted slices |

The units lane is the BUCHAR lane with its quantities typed, so the stencil's
`alpha * dt / (dx * dx)` is checked to be dimensionless while compiling. It is
a lane of this benchmark rather than one of its own because its question - does
a dimension cost anything at run time - is a comparison with the plain BUCHAR
lane, not with C++.

## How it is checked

BUCHAR prints a `float` with six significant digits, so every program prints
each value as `int(kelvin * 10^9)`, and a lane must agree with the reference to
a relative 1e-9. Every node is computed by the same floating-point operations
in every lane, and agrees exactly; the tolerance is for the mean, which NumPy
sums pairwise and the lanes in order. The pure-Python lane stops at
`n = 300`.

## Results

<!-- benchmark-table {"file":"content/results.md"} -->

<!-- benchmark-figure {"file":"content/ratio.svg","caption":"Each lane's time relative to C++ at each grid size, on a logarithmic axis. The BUCHAR lanes sit close to C++; pure Python is several hundred times slower. NumPy, the reference row, is drawn apart."} -->

<!-- benchmark-figure {"file":"content/seconds.svg","caption":"Seconds against grid edge n, both axes logarithmic. The compiled lanes run close together; NumPy's line lies between them and pure Python's."} -->

NumPy is slower than every compiled lane because each of its operators writes
a whole temporary grid: a step is several passes over memory where a lane
makes one.

## Units cost nothing

<!-- benchmark-figure {"file":"content/units.svg","caption":"The units lane's time relative to the plain BUCHAR lane at each grid size. A bar near 1x means checking the dimensions cost nothing at run time."} -->

A dimension exists only while compiling. `step`, which runs the 100 steps that
dominate a trial, and `simulate`, which calls it, compile to the same optimised
code in both BUCHAR lanes, instruction for instruction. Where the two rows
differ, the difference is not in the code the dimensions produce.

## The BUCHAR lanes

The plain lane:

<!-- benchmark-source {"lane":"BUCHAR"} -->

The same program with its quantities typed:

<!-- benchmark-source {"lane":"BUCHAR (units)"} -->

## Recorded with

<!-- benchmark-provenance {} -->

## What this does not measure

- **A tuned stencil.** No lane blocks for cache, uses threads, or calls a
  library; NumPy is the only tuned code here, and it is not ranked.
- **Units anywhere but inside a loop of arithmetic.** Printing, converting and
  rebasing quantities are not exercised.
- **Memory.** Time only.
