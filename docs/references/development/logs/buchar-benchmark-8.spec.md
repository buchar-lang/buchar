<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/BENCHMARK-8 - symbolic_jacobian

Specification of a closed phase. Log: `buchar-benchmark-8.md`.
Authoring rules: `docs/references/development/work_tracking_contract.md`.

The entry below is the campaign specification's, as it stood when the phase
was scheduled; the campaign's shared rules remain in
`docs/references/phases/buchar-benchmark.md`. The maintainer resolved its gate,
`DG-BENCHMARK-8-A`, as recommended: (a), the C++ lane as the oracle. The
reasoning is in `docs/languages/buchar/design_visions_and_plans.md`,
*Cross-language benchmarks*.

## `BUCHAR/BENCHMARK-8` - `symbolic_jacobian`: compile-time derivatives against hand-written ones

**Measures** a feature only BUCHAR has: whether a Jacobian that `@d` derives
while compiling runs as fast as the same Jacobian written by hand.

**The system.** Burden and Faires' standard example for Newton's method in
three unknowns:

    3x - cos(yz) - 1/2 = 0
    x^2 - 81 (y + 0.1)^2 + sin z + 1.06 = 0
    e^(-xy) + 20 z + (10 pi - 3) / 3 = 0

with the published root `(1/2, 0, -pi/6)`. A polynomial system was probed
first and rejected: its derivative is so simple that the two BUCHAR lanes
compile to identical IR by construction. This one has repeated transcendental
subexpressions - `sin(yz)` and `e^(-xy)` - that a hand-written Jacobian
computes once.

**The program.** Newton from every point of a cubic lattice of `side^3`
starting points in `[-2, 2]^3`, point `(i, j, l)` at
`-2 + 4 (q + 1/2) / side` per coordinate. Each step solves `J d = -F` by
hand-written Gaussian elimination with partial pivoting, the same in every
lane, and stops after 50 steps, when an iterate leaves `[-10, 10]^3` -
counted as diverged, and the rule that keeps `e^(-xy)` finite, since Python
raises where C returns infinity - or when `max |d| < 10^-12`, converged. A
trial is every starting point.

**The answer** is the number of converged starts, exactly, and the sum of
`x + y + z` over their roots as `int(s * 10^9)`.

| Lane | Source | Form |
| --- | --- | --- |
| BUCHAR | `jacobian_symbolic.bu` | `expr F(x, y, z) = {...}`, `expr J(x, y, z) = @d[wrt = V(x, y, z)](F(x, y, z))`, each entry `@part(@part(J(x, y, z), r), c)` in a `def` |
| BUCHAR (hand-written) | `jacobian_hand.bu` | `F` and `J` written out, `sin(yz)` and `e^(-xy)` computed once; drawn as a BUCHAR variant |
| C++ | `jacobian.cpp` | written out, as the hand lane |
| Python | `jacobian.py` | written out, as the hand lane |

A `PAIRS` figure draws `BUCHAR` against `BUCHAR (hand-written)`, as `heat2d`
draws its units lane: that pair answers the question.

**Check.** The count exactly, the sum to a relative 1e-9. The lanes call the
same C library's `sin`, `cos` and `exp`; if they still differ on a boundary
start - one more converged in one lane - the count becomes a tolerance and the
README says why.

**Sizes.** `side` of 22, 47 and 100 - 10 648, 103 823 and 10^6 starting
points; the pure-Python lane stops at 47.

**Probe, answered.**

- `@d` materialises as `float` arithmetic inside a `def`, through the listing
  and `@part`. Subscripting the listing, `J(x, y, z)[0][0]`, is refused
  ("cannot determine the type of symbolic expression 'J' from these
  arguments"); `@part(@part(J(x, y, z), 0), 0)` is accepted. One `expr` per
  entry, `@d[x](f1(x, y, z))`, also works. The original entry's warning that
  this might need `fdm_model` or compiler work does not hold.
- `@d`'s Jacobian is already in simplified form -
  `{{3, sin(y*z)*z, sin(y*z)*y}, {2*x, -162*(y + 0.1), cos(z)},
  {-exp(-x*y)*y, -exp(-x*y)*x, 20}}` - and `@simplify` leaves it unchanged, so
  the benchmark measures `@d`, not `@simplify`.
- In `-O 2` IR the symbolic and hand-written `jacobian` are the same: one call
  each to `sin`, `cos` and `exp` - LLVM merges the repeated calls - five
  `fmul` and one `fadd`. They differ only in negation: the symbolic route
  emits `fneg`, the hand-written `-x * y` a `fsub 0.0, x`, which is the
  `BUCLE/LOWER-3` defect. The prediction is that the two BUCHAR lanes run at
  the same speed.
- In Python, the lattice converges for 99.2-99.3% of the starts, always to one of
  two roots: the published `(0.5, 0, -0.523598776)` and
  `(0.498144685, -0.199605896, -0.528825978)`. At 10 648 and 103 823 starts:
  10 573 and 103 023 converged, 1.7 s and 12.4 s.
- `e` is a reserved constant: a hand-written lane names `e^(-xy)` something
  else.

**Gate (`DG-BENCHMARK-8-A`).** What checks the answer. (a) The C++ lane as
oracle, no reference row, as `DG-BENCHMARK-3-A` and `-5-A` decided for the
benchmarks with no tuned library; (b) SymPy's `lambdify` as a reference row -
a third-party library, not a tuned one, answering how Python's symbolic route
performs, which is a different question; (c) the hand-written Python Jacobian
as the oracle, which the original entry recommended before `DG-BENCHMARK-3-A`
existed. Recommended: (a).
