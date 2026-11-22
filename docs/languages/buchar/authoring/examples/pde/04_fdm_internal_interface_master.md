<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../../examples/pde/04_fdm_internal_interface.md","example":"examples/buchar/pde/04_fdm_internal_interface"} -->
# An internal interface between two layers

Two layers of different conductivity meet in the middle of the domain. At the
join the flux jumps by an amount the interface itself sets, so the condition
there needs the derivative from the left and the derivative from the right at
the same node. A second field exists in the left layer only. Both are solved by
the same finite-difference library as the earlier examples, with one new idea:
each row says which window its derivatives refer to.

## What it demonstrates

- The two derivative channels of `fdm_step_system`, and a node whose equation
  reads `u'(x-)` and `u'(x+)` at once.
- `fdm_absent` for a field that does not live in a region, with the trivial
  equation `w = 0` keeping the system square.
- A boundary condition written in the one-sided expansion - a prescribed flux at
  `x = 0` - rather than assumed from the point's position.
- GMRES from the linear-solver interface, chosen for a property of the matrix.

## The windows

Every grid point has windows to choose from: the centred one it slides inside
the grid, the fully backward one that ends at it, the fully forward one that
starts at it, and the two near ones that end one point past it or start one
point before it. A row names the window each of its derivative sensitivities
refers to, and the assembler reads the named one. A bulk row names one channel;
the interface node names two. At an outer boundary the distinction vanishes - the
slid window at the first point is the fully forward one - so the same one-sided
form serves boundaries and interior interfaces alike.

The window matters away from the interface too. A bulk window that straddles the
join fits a polynomial across a kink and loses the order of accuracy the scheme
promises, so a bulk node whose centred window would cross takes the near
window on its own side instead: the one that ends on, or starts at, the
interface node. The fully one-sided window there would be as accurate for this
static problem, but it leaves the interface node out, and a wave equation
assembled with it grows without bound.

## The problem

```text
u on [0, 1], w on [0, xm] only;  each row is {u equation, w equation} = 0

bulk       {u'', w''}                                  both fields harmonic
x = 0      {kl u' - j0, w}                             flux in; w = 0
x = 1      {u - 1, w}                                  u = 1; w absent
x = xm     {kl u'(xm-) - kr u'(xm+) - c1 u - c2 w,  w - wm}
```

The exact solution is linear in each layer and kinked at `xm`.

Mixing one-sided rows into an otherwise near-symmetric discretisation makes the
system genuinely nonsymmetric. BiCGStab breaks down on it at every tolerance
rather than converging slowly, while GMRES with a restart of the full system
size solves it.

## The model and the program

<!-- example-source {"file":"config.bu"} -->

<!-- example-source {} -->

## Running it

Copy the example folder somewhere you can write to, and run it from there:

```powershell
buchar run main.bu -- configs/config_001_baseline.txt results/config_001_baseline.solution.txt results/config_001_baseline
```

The settings file holds, one per row: the grid points - odd, so that a node
lands on the interface - the left and right conductivities, the flux at
`x = 0`, the two interface coefficients, and the value `w` takes where its layer
ends. The second argument names the solution table, the third the prefix the
figures are named from. With no arguments the program reads `fdm_run.txt`,
writing it with the defaults first if it is not there. The baseline run prints:

<!-- example-console {"file":"results/config_001_baseline.console.txt"} -->

Read the flux table. 2 goes in from the left, 1.30909 leaves to the right, and
the difference 0.690909 is exactly `c1 u(xm) + c2 wm`. The computed column is
measured from the solved field through the two one-sided windows, so the
matching condition holds in the discrete solution itself. The error, about
1e-13, is the linear solve's: a piecewise-linear solution is reproduced exactly
by the stencil, and the solve stops at a relative residual of 1e-10 on a matrix
with entries of order `1/h^2`.

## Results

<!-- example-figure {"file":"results/config_001_baseline.solution.svg","caption":"u across both layers, kinked at the interface, and w on the left layer only, against the exact solution."} -->

<!-- example-figure {"file":"results/config_001_baseline.error.svg","caption":"The pointwise errors of u and w, at the linear solve's level."} -->

## The other runs

Equal conductivities and no interface source reduce the matching condition to
`u'(x-) = u'(x+)`, and the solution is a single straight line: the kink in the
baseline is the physics, not the discretisation.

<!-- example-figure {"file":"results/config_002_matched_materials.solution.svg","caption":"Matched materials and no interface source: one straight line across the join."} -->

A twenty-to-one contrast drops the slope by exactly that factor across the join,
and it is still reproduced to the linear solve's level. With the conductivity
step removed and the state quantity turned up instead, the whole jump in flux
comes from `c2 w(xm)` - the term that makes the condition more than a flux
match, the one a ferroelectric or flexoelectric interface needs. Twice the grid
does not lower the error; it drifts up to 8.3e-13, because it was never the
stencil's error.

To see why the window choice matters, delete the two lines in the fill loop that
choose the near window beside the join, so every bulk node uses its centred
window. At fourth order the error jumps to 0.18: a five-point window straddling
the join fits a polynomial across the kink, and no refinement repairs it.

The figures on this page are the example program's own results, licensed
CC-BY-4.0; each file states its terms.
