<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../../benchmarks/cross_language/symbolic_jacobian.md","benchmark":"benchmarks/cross_language/symbolic_jacobian"} -->
# Symbolic Jacobian - a derivative taken while compiling

Newton's method for a system of three nonlinear equations, started from every
point of a lattice, written as the same program in BUCHAR, C++ and Python. The
question is one only BUCHAR can be asked: whether a Jacobian that `@d` derives
while compiling runs as fast as the same Jacobian written by hand. Two BUCHAR
programs answer it - one derives its Jacobian, the other writes it out - and
C++ and Python place them.

The rules every benchmark here keeps are on
[How the cross-language benchmarks are measured](method.md).

## The program

- **The system** is a textbook example for Newton's method in three unknowns
  (Burden and Faires, *Numerical Analysis*):

  ```text
  3x - cos(yz) - 1/2 = 0
  x^2 - 81 (y + 0.1)^2 + sin z + 1.06 = 0
  e^(-xy) + 20 z + (10 pi - 3) / 3 = 0
  ```

  with the published root `(1/2, 0, -pi/6)`. Its Jacobian repeats `sin(yz)`
  and `e^(-xy)`, which a Jacobian written by hand computes once each.
- **A Newton step** solves `J d = F` by Gaussian elimination with partial
  pivoting and moves to `x - d`. Newton stops after 50 steps; when an iterate
  leaves `[-10, 10]^3` or a pivot is exactly zero, counted as diverged; or when
  every component of `d` is below `10^-12`, converged.
- **A trial** starts Newton from each of `side^3` points of a cubic lattice in
  `[-2, 2]^3`.
- **The answer** is the number of converged starts, the sum of `x + y + z`
  over their roots, and the root reached from the textbook's own start
  `(0.1, 0.1, -0.1)`.

| Lane | The system and its Jacobian |
| --- | --- |
| BUCHAR | written once as `expr F(x, y, z) = {...}`; the Jacobian is `@d[wrt = V(x, y, z)](F(x, y, z))`, read entry by entry with `@part` |
| BUCHAR (hand-written) | both written out, `sin(yz)` and `e^(-xy)` computed once |
| C++ | written out, as the hand-written BUCHAR lane |
| Python | written out, as the hand-written BUCHAR lane |

`@d` derives the Jacobian already simplified:

```text
{{3, sin(y*z)*z, sin(y*z)*y},
 {2*x, -162*(y + 0.1), cos(z)},
 {-exp(-x*y)*y, -exp(-x*y)*x, 20}}
```

## How it is checked

No library has a tuned equivalent, so there is no reference row. The C++ lane
is the oracle instead: it runs first at every size, and the root it reaches
from the textbook's start must be the published one to within `2 x 10^-9`.
Every other lane must then agree with C++: the number of converged starts
exactly, the sum of the roots to a relative 1e-9, and the textbook root to
`10^-9`. BUCHAR prints a `float` with six significant digits, so every program
prints each real as `int(value * 10^9)`.

All four lanes agree exactly at every size. About 99% of the starts converge,
each to one of two roots: the published one and
`(0.498144685, -0.199605896, -0.528825978)`. The pure-Python lane stops at
`side = 47`.

## Results

<!-- benchmark-table {"file":"content/results.md"} -->

<!-- benchmark-figure {"file":"content/ratio.svg","caption":"Each lane's time relative to C++ at each lattice side, on a logarithmic axis. The BUCHAR lane whose Jacobian @d derives takes about nine tenths of C++'s time, the hand-written one a twentieth less; pure Python takes 40 to 45 times."} -->

<!-- benchmark-figure {"file":"content/seconds.svg","caption":"Seconds against lattice side, both axes logarithmic. Every line rises with the side^3 starting points; the hand-written BUCHAR line lies just below the other two compiled lanes."} -->

## The derived Jacobian adds no work

<!-- benchmark-figure {"file":"content/symbolic.svg","caption":"The BUCHAR lane whose Jacobian @d derives, relative to the BUCHAR lane that writes it by hand, at each lattice side. A bar near 1x would mean the two run at one speed."} -->

`@d` runs while compiling and leaves nothing symbolic behind: each entry of the
Jacobian becomes ordinary `float` arithmetic, and the optimiser merges the two
`sin(y*z)` of the derived form as it would in hand-written code. The two BUCHAR
programs do the same arithmetic and call the same functions as often. They
differ in the order of one multiplication in the residual,
`81 * ((y + 0.1)^2)` against `(81 * (y + 0.1)) * (y + 0.1)`.

That one difference is enough to steer the optimiser. With the whole Newton
step in one function, it packs two of the derived lane's subtractions into one
vector instruction and keeps a vector across the loop, and leaves the
hand-written lane scalar, which runs about a twentieth faster. The derivation adds
no arithmetic; the gap is in how the same arithmetic is scheduled.

## Where the time goes

The derived lane takes about nine tenths of C++'s time and the hand-written lane
a twentieth less.
A program's functions are private to it, so, as in C++, the residual, the
Jacobian and the linear solve are inlined into the Newton loop rather than
called from it.

Every lane calls `sin`, `cos` and `exp` twice per Newton step, once for the
residual and once for the Jacobian. A C library's `exp` may set `errno`, so no
compiler merges the residual's `e^(-xy)` with the Jacobian's, in C++ or in
BUCHAR.

## The BUCHAR lanes

With the Jacobian derived by `@d`:

<!-- benchmark-source {"lane":"BUCHAR"} -->

With the Jacobian written by hand:

<!-- benchmark-source {"lane":"BUCHAR (hand-written)"} -->

## Recorded with

<!-- benchmark-provenance {} -->

## What this does not measure

- **Compile time.** `@d` runs while compiling; only the program's run time is
  timed.
- **A large system.** Three unknowns; a derivative over hundreds of variables
  would ask a different question.
- **Python's symbolic route.** SymPy's generated functions are not a lane.
- **A tuned solver.** No lane uses a library's linear solver or a
  quasi-Newton update.
- **Memory.** Time only.
