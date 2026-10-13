<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Symbolic Jacobian - one program, three languages, a derivative taken while compiling

Newton's method for a nonlinear system of three equations, started from every
point of a lattice, written as the same program in BUCHAR, C++ and Python. The
question is one only BUCHAR can be asked: whether a Jacobian that `@d` derives
while compiling runs as fast as the same Jacobian written by hand. Two BUCHAR
lanes answer it - one derives, one does not - and C++ and Python place them.

```powershell
python benchmarks/cross_language/symbolic_jacobian/run.py --build dev
python benchmarks/cross_language/symbolic_jacobian/run.py --build dev --sides 22,47
python benchmarks/cross_language/symbolic_jacobian/run.py --build dev --json r.json
```

The conventions every cross-language benchmark keeps - the clock inside each
program, the smallest of several trials, one LLVM for both compiled lanes,
every answer checked - are in [the directory's README](../README.md). This one
departs from them in one place, the oracle, below.

## The program

`jacobian.py` is the readable statement of it; the other lanes follow it line
for line.

- **The system** is Burden and Faires' example for Newton's method in three
  unknowns,
  `3x - cos(yz) - 1/2 = 0`, `x^2 - 81 (y + 0.1)^2 + sin z + 1.06 = 0`,
  `e^(-xy) + 20 z + (10 pi - 3) / 3 = 0`, whose published root is
  `(1/2, 0, -pi/6)`. It was chosen over a polynomial system because its
  Jacobian repeats `sin(yz)` and `e^(-xy)`, which a hand-written Jacobian
  computes once: a polynomial's derivative is so simple that the two BUCHAR
  lanes would compile to the same code by construction.
- **A Newton step** solves `J d = F` by Gaussian elimination with partial
  pivoting and back substitution, and moves to `x - d`. Newton stops after 50
  steps; when an iterate leaves `[-10, 10]^3`, diverged, which also keeps
  `e^(-xy)` finite where Python's `math.exp` would raise; when a pivot is
  exactly zero, diverged; or when every component of `d` is below `10^-12`,
  converged.
- **A trial** starts Newton from each of `side^3` points of a cubic lattice in
  `[-2, 2]^3`, coordinate `q` at `-2 + 4 (q + 1/2) / side`.
- **The answer** is the number of converged starts, the sum of `x + y + z`
  over their roots, and the root reached from Burden and Faires' own start
  `(0.1, 0.1, -0.1)`, each real as `int(value * 10^9)`. The last is computed
  once, outside the timed trials.

| Lane | The system and its Jacobian |
| --- | --- |
| `jacobian_symbolic.bu` | `expr F(x, y, z) = {...}`, `expr J(x, y, z) = @d[wrt = V(x, y, z)](F(x, y, z))`; `residual` and `jacobian` read each entry with `@part`, `@part(@part(J(x, y, z), r), c)` |
| `jacobian_hand.bu` | written out, `sin(yz)` and `e^(-xy)` computed once; drawn as a BUCHAR variant, `BUCHAR (hand-written)` |
| `jacobian.cpp` | written out, as `jacobian_hand.bu`, over `double[3][3]` |
| `jacobian.py` | written out, as `jacobian_hand.bu`, over lists |

Both BUCHAR lanes hold the matrix in an `array[float, 3, 3]` and the vectors in
`array[float, 3]`, passed by `ref`. The symbolic lane takes its residual from
`F` as well as its Jacobian from `J`, so the system is written once, as a
BUCHAR programmer using `@d` would write it. `@d` already returns the Jacobian
simplified -
`{{3, sin(y*z)*z, sin(y*z)*y}, {2*x, -162*(y + 0.1), cos(z)}, {-exp(-x*y)*y, -exp(-x*y)*x, 20}}` -
and `@simplify` leaves it unchanged, so the benchmark measures `@d`, not
`@simplify`. Subscripting the listing, `J(x, y, z)[0][0]`, is refused while
compiling; `@part` is the accessor. `e` is a reserved constant, so the
hand-written lanes name `e^(-xy)` `ex`.

## How it is checked - no reference row

No library has a tuned equivalent, so there is no reference row
(`DG-BENCHMARK-8-A`). SymPy's `lambdify` was considered and declined: it is a
third-party library, not a tuned one, and it answers how fast Python's own
symbolic route runs, which is a different question. The C++ lane is the oracle
instead, as for `nbody` and `interpreter`: it runs first at every size, and the
driver stops unless the root it reaches from `(0.1, 0.1, -0.1)` is the
published `(1/2, 0, -pi/6)` to `2 x 10^-9`. Every other lane must then agree
with C++: the count exactly, the sum to a relative 1e-9, and each component of
the textbook root to one printed unit, the most a truncation to `10^-9` can
move two roots that agree to `10^-12`.

All four lanes agree exactly at every size each runs. The hand-written lanes
perform the same operations, and call the same C library's `sin`, `cos` and
`exp`. The symbolic lane does not quite: `@d` and `F` give `81 * ((y + 0.1)^2)`
where the hand-written lanes multiply `(81 * (y + 0.1)) * (y + 0.1)`, so their
residuals can differ in the last bit. Newton corrects for it, and the counts,
the sums and the roots still agree exactly. Of the starts, 99.3% converge at
`side = 22`, 99.2% at 47 and 98.6% at 100, each to one of two roots: the
published one, and `(0.498144685, -0.199605896, -0.528825978)`.

The pure-Python lane stops at `--python-max-side` (47): 103 823 starts take it
about six seconds a trial.

## Results

The recorded results - the table, the figures and the record that produced them -
are on [the benchmark's page](../../../docs/languages/buchar/benchmarks/cross_language/symbolic_jacobian.md).
`run.py --record <machine>` writes the record, `results/<machine>.json`, and
`benchmarks/generate_content.py` draws the page's tables and figures from it.
This README keeps no copy, so each number has one source.

The two BUCHAR lanes move within 2-3% of each other from one run to the next,
and either may come out ahead: six further rounds at `side = 100` on the
reference machine put the derived lane at 0.98x to 1.02x the hand-written one,
with one round at 0.92x when the machine was busy. The record's 1.03x at
`side = 100` is the edge of that band.

## The derived Jacobian costs nothing

`@d` leaves nothing symbolic for the program to run: each entry of `J` becomes
`float` arithmetic in `jacobian`, and the two BUCHAR lanes' optimised IR is the
same function for function apart from two details.

- **Negation.** The derived entries `-exp(-x*y)*y` and `-exp(-x*y)*x` negate
  with `fneg`; the hand-written `-y * ex` and `-x * ex` subtract from zero,
  `fsub 0.0, y`, because BUCHAR's unary minus on a real is lowered that way
  (`BUCLE/LOWER-3`). Each lane spends one instruction per negation.
- **The square.** `(y + 0.1)^2` becomes one multiply in both, but in a
  different association with the 81, above.

Both compute `sin(yz)` once in `jacobian` - LLVM merges the derived Jacobian's
two `sin(y*z)` - and both call `sin`, `cos` and `exp` twice per Newton step,
once each in `residual` and once each in `jacobian`. C++ calls them as often:
a C library's `exp` may set `errno`, so no compiler may merge the residual's
`e^(-xy)` with the Jacobian's. `solve` and `lattice` compile to identical IR in
both lanes.

## What the gap to C++ is made of

Both BUCHAR lanes take 1.07-1.16x C++'s time. At `side = 100`, smallest of five
trials, three rounds each, on the reference machine:

| Variant | seconds |
| --- | ---: |
| C++, the lane | 0.58-0.61 |
| BUCHAR, the lane (either) | 0.65-0.66 |
| BUCHAR's own IR, codegen only by clang | 0.65-0.67 |
| BUCHAR's own IR, user functions `internal`, rebuilt by clang | 0.61-0.64 |
| BUCHAR, `--lto=full` | 0.61-0.64 |

**About half is linkage.** BUCLE gives a program's functions external linkage,
so LLVM does not inline `solve` into `newton`, and the matrix and vectors stay
in memory across the call; C++ inlines everything into `newton`. Marking the
program's functions `internal` in its own IR, or building with `--lto=full`,
recovers half the gap. This is the finding `dijkstra` measured, which
`BUCLE/OPT-6` is queued to fix; no new phase is needed.

**The other half, about 5%, is not attributed.** Codegen alone gives the lane's
time, so the backend is not it. Once inlined, BUCHAR's `solve` is unrolled
completely where clang keeps the elimination's outer loop. That shape is not
the cost either: the C++ lane with its `solve` loops forced to unroll runs
faster than the C++ lane, not slower.

## Layout

| File | What it is |
| --- | --- |
| `jacobian.py` | the program, and the pure-Python lane |
| `jacobian_symbolic.bu` | the BUCHAR lane, its Jacobian derived by `@d` |
| `jacobian_hand.bu` | the BUCHAR lane with its Jacobian written by hand |
| `jacobian.cpp` | the C++ lane, and the oracle |
| `run.py` | builds, runs, checks and tabulates, on `../driver.py` |

## What this does not measure

- **Compile time.** `@d` runs while compiling; only the program's run time is
  timed.
- **A large system.** Three unknowns; a derivative over hundreds of variables
  would ask how the symbolic VM scales, a different question.
- **Python's symbolic route.** SymPy and its `lambdify` are not a lane.
- **A tuned solver.** No lane uses a library's linear solver or a
  quasi-Newton update.
- **Memory.** Time only.
