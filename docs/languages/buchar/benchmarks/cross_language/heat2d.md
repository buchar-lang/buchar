<!-- Generated file. Do not edit directly. -->
<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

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

| n | BUCHAR | BUCHAR (units) | C++ | Python | NumPy (reference) |
| ---: | ---: | ---: | ---: | ---: | ---: |
| 100 | 584 µs (1.3x) | 474 µs (1.0x) | 465 µs | 236 ms (507x) | 7.12 ms |
| 300 | 4.76 ms (1.0x) | 4.85 ms (1.1x) | 4.59 ms | 2.64 s (575x) | 331 ms |
| 1 000 | 219 ms (1.2x) | 187 ms (1.0x) | 183 ms | skipped | 3.87 s |

Smallest of 3 trials. The ratio in brackets is to C++. NumPy is the reference row: a tuned library, shown for where tuned code stands, and not ranked with the lanes.

![Each lane's time relative to C++ at each grid size, on a logarithmic axis. The BUCHAR lanes sit close to C++; pure Python is several hundred times slower. NumPy, the reference row, is drawn apart.](../../../../../benchmarks/cross_language/heat2d/content/ratio.svg)

*Figure 1.* Each lane's time relative to C++ at each grid size, on a logarithmic axis. The BUCHAR lanes sit close to C++; pure Python is several hundred times slower. NumPy, the reference row, is drawn apart.

![Seconds against grid edge n, both axes logarithmic. The compiled lanes run close together; NumPy's line lies between them and pure Python's.](../../../../../benchmarks/cross_language/heat2d/content/seconds.svg)

*Figure 2.* Seconds against grid edge n, both axes logarithmic. The compiled lanes run close together; NumPy's line lies between them and pure Python's.

NumPy is slower than every compiled lane because each of its operators writes
a whole temporary grid: a step is several passes over memory where a lane
makes one.

## Units cost nothing

![The units lane's time relative to the plain BUCHAR lane at each grid size. A bar near 1x means checking the dimensions cost nothing at run time.](../../../../../benchmarks/cross_language/heat2d/content/units.svg)

*Figure 3.* The units lane's time relative to the plain BUCHAR lane at each grid size. A bar near 1x means checking the dimensions cost nothing at run time.

A dimension exists only while compiling. `step`, which runs the 100 steps that
dominate a trial, and `simulate`, which calls it, compile to the same optimised
code in both BUCHAR lanes, instruction for instruction. Where the two rows
differ, the difference is not in the code the dimensions produce.

## The BUCHAR lanes

The plain lane:

```buchar
# heat.bu - the 2-D heat equation by an explicit stencil, the BUCHAR lane.
#
# ONE PROGRAM, SEVERAL LANGUAGES. heat.cpp, heat.py and this file are the same
# algorithm, loop for loop; heat.py's docstring describes it. heat_units.bu is
# this file again with temperatures, lengths and times as quantities.
#
# Usage: heat.exe <n> <trials>
# Prints `seconds <smallest trial>`, then the mean temperature and the nodes
# (1, n/2), (5, n/2), (20, n/2) and (1, 1), each as int(kelvin * 10^9), because
# a printed float carries six digits. n must be at least 22.

let STEPS: int = 100;

def initialise(ref u: dynarray[float, 1, 1]) -> void:
    let n: int = u.dimensions(0);
    for i in range(n):
        for j in range(n):
            u[i, j] = 300.;
        ::
    ::
    for j in range(n):
        u[0, j] = 400.;
    ::
::

def step(u: dynarray[float, 1, 1], ref v: dynarray[float, 1, 1],
         alpha: float, dt: float, dx: float) -> void:
    let n: int = u.dimensions(0);
    for i in range(1, n - 1):
        for j in range(1, n - 1):
            v[i, j] = u[i, j] + alpha * dt / (dx * dx)
                * (u[i - 1, j] + u[i + 1, j] + u[i, j - 1] + u[i, j + 1]
                   - 4. * u[i, j]);
        ::
    ::
::

def simulate(n: int) -> dynarray[float, 1, 1]:
    let alpha: float = 1.0e-4;
    let dx: float = 1. / float(n - 1);
    let dt: float = 0.2 * dx * dx / alpha;
    var u: dynarray[float, n, n];
    initialise(ref u);
    var v: dynarray[float, n, n] = u;
    for s in range(STEPS):
        step(u, ref v, alpha, dt, dx);
        swap(ref u, ref v);
    ::
    return u;
::

let n: int = int(argv(1));
let trials: int = int(argv(2));
var best: float = 1.0e300;
var u: dynarray[float, n, n];
for trial in range(trials):
    let started: float = now();
    u = simulate(n);
    best = min(best, now() - started);
::
print("seconds", best);
var total: float = 0.;
for x in u:
    total += x;
::
print(int(total / float(n * n) * 1.0e9));
print(int(u[1, n // 2] * 1.0e9));
print(int(u[5, n // 2] * 1.0e9));
print(int(u[20, n // 2] * 1.0e9));
print(int(u[1, 1] * 1.0e9));
```

The same program with its quantities typed:

```buchar
# heat_units.bu - heat.bu with its physical quantities typed, the units lane.
#
# The same program as heat.bu, line for line, except that a temperature is a
# `temperature`, a length a `length`, a time a `duration` and the diffusivity a
# `diffusivity`, so the stencil's `alpha * dt / (dx * dx)` is checked to be
# dimensionless while compiling. Dimensions exist only in the compiler, so this
# lane should run exactly as fast as heat.bu; the benchmark is what says
# whether it does.
#
# Usage: heat_units.exe <n> <trials>
# Prints what heat.exe prints.

basedim SI = meter kilogram second kelvin;
dim temperature = kelvin;
dim length = meter;
dim duration = second;
dim diffusivity = meter^2 / second;

let STEPS: int = 100;

def initialise(ref u: dynarray[temperature, 1, 1]) -> void:
    let n: int = u.dimensions(0);
    using SI:
        for i in range(n):
            for j in range(n):
                u[i, j] = 300.;
            ::
        ::
        for j in range(n):
            u[0, j] = 400.;
        ::
    ::
::

def step(u: dynarray[temperature, 1, 1], ref v: dynarray[temperature, 1, 1],
         alpha: diffusivity, dt: duration, dx: length) -> void:
    let n: int = u.dimensions(0);
    using SI:
        for i in range(1, n - 1):
            for j in range(1, n - 1):
                v[i, j] = u[i, j] + alpha * dt / (dx * dx)
                    * (u[i - 1, j] + u[i + 1, j] + u[i, j - 1] + u[i, j + 1]
                       - 4. * u[i, j]);
            ::
        ::
    ::
::

def simulate(n: int) -> dynarray[temperature, 1, 1]:
    using SI:
        let alpha: diffusivity = 1.0e-4;
        let dx: length = 1. / float(n - 1);
        let dt: duration = 0.2 * dx * dx / alpha;
        var u: dynarray[temperature, n, n];
        initialise(ref u);
        var v: dynarray[temperature, n, n] = u;
        for s in range(STEPS):
            step(u, ref v, alpha, dt, dx);
            swap(ref u, ref v);
        ::
        return u;
    ::
::

let n: int = int(argv(1));
let trials: int = int(argv(2));
using SI:
    var best: float = 1.0e300;
    var u: dynarray[temperature, n, n];
    for trial in range(trials):
        let started: float = now();
        u = simulate(n);
        best = min(best, now() - started);
    ::
    print("seconds", best);
    var total: temperature = 0.;
    for x in u:
        total += x;
    ::
    print(int((total / float(n * n)).mag[kelvin] * 1.0e9));
    print(int(u[1, n // 2].mag[kelvin] * 1.0e9));
    print(int(u[5, n // 2].mag[kelvin] * 1.0e9));
    print(int(u[20, n // 2].mag[kelvin] * 1.0e9));
    print(int(u[1, 1].mag[kelvin] * 1.0e9));
::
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
| Sizes | n = 100, 300, 1 000 |

## What this does not measure

- **A tuned stencil.** No lane blocks for cache, uses threads, or calls a
  library; NumPy is the only tuned code here, and it is not ranked.
- **Units anywhere but inside a loop of arithmetic.** Printing, converting and
  rebasing quantities are not exercised.
- **Memory.** Time only.
