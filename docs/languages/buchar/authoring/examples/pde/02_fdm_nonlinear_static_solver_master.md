<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../../examples/pde/02_fdm_nonlinear_static_solver.md","example":"examples/buchar/pde/02_fdm_nonlinear_static_solver"} -->
# A nonlinear boundary-value problem by Newton's method

Add a cubic term to the equation of
[the linear example](01_fdm_linear_static_solver.md) and one solve is no longer
enough: the same assembly has to run inside a Newton loop until the step stops
moving and the equation is satisfied. The compiler supplies the Jacobian nobody
wrote, and quadratic convergence in the printed table is the evidence that it is
exact.

## What it demonstrates

- `pde.fdm` on a nonlinear model, with `fdm_model` producing the Jacobian.
- A Newton loop a reader can see and change: the linear example with a `for`
  around it and a convergence test at the bottom.
- `fdm_step`, which reports the residual it assembled, and
  `fdm_step_converged`, which asks two questions at once.
- Iteration controls - damping, an iteration cap, a step threshold and a
  residual tolerance - carried by a run-time settings file.
- Every iterate drawn as a figure and as a film.

## The problem

```text
a u'' + u + b u^3 - 1 + f(x) = 0   on 0 < x < 1,   u(0) = u(1) = 0
exact u(x) = x/2 - x^2/2
```

The step solves `J du = -R`, where `J` is the derivative of the residual with
respect to every neighbouring value. `fdm_model` differentiates the residual
with respect to `u`, `u'` and `u''`, and `fdm_step` combines those with the
stencil weights by the chain rule. For this model the diagonal works out as
`-2a/h^2 + 3 b u^2 + 1`, and the `3 b u^2` in it is the entire content of
"linearise the equation".

## Two tests, not one

A small step is not a small residual. Damping shortens every step on purpose, so
a damped run can stop moving a long way from the answer.
`fdm_step_converged` therefore asks both whether the iteration has stopped
moving and whether the equation is satisfied where it stopped; setting the
residual tolerance to 0 disables the second question.

## The model and the program

<!-- example-source {"file":"config.bu"} -->

<!-- example-source {} -->

## Running it

Copy the example folder somewhere you can write to, and run it from there:

```powershell
buchar run main.bu -- configs/config_001_baseline.txt results/config_001_baseline.solution.txt results/config_001_baseline
```

The settings file holds, one per row: the grid points, the parameters `a` and
`b`, the damping, the iteration cap, the threshold on the mean relative step,
and the residual tolerance. The second argument names the solution table, the
third the prefix the figures and the film are named from. With no arguments the
program reads `fdm_run.txt`, writing it with the defaults first if it is not
there. The baseline run prints:

<!-- example-console {"file":"results/config_001_baseline.console.txt"} -->

Read the order column. Each distance to the converged answer is roughly the
square of the one before, so `p` sits near 2: quadratic convergence, the
observable signature of an exact Jacobian. An approximate one converges
linearly, with `p` near 1.

## Results

<!-- example-figure {"file":"results/config_001_baseline.iterations.svg","caption":"Every Newton iterate against the exact solution, baseline run."} -->

<!-- example-figure {"file":"results/config_001_baseline.convergence.svg","caption":"The step norm, the residual and the error against the iteration on a decade axis."} -->

<!-- example-figure {"file":"results/config_001_baseline.rate.svg","caption":"Each distance to the converged answer against the one before on decade axes: a slope-2 line, quadratic convergence."} -->

<!-- example-figure {"file":"results/config_001_baseline.film.html","caption":"The iteration as a film, one frame per iterate."} -->

## Stiffer problems, damping, and stopping early

With the cubic a hundred times stronger, `b = 200`, Newton still converges, in
eight steps rather than four. Far from the solution each step gains only a factor
of three or four, and convergence turns quadratic only over the last three:
quadratic convergence is a statement about the neighbourhood of the answer, not
about the whole iteration.

<!-- example-figure {"file":"results/config_002_stiff_undamped.convergence.svg","caption":"b = 200 without damping: a slow approach, then the quadratic plunge."} -->

At `b = 1000` a full step overshoots and the iteration wanders without settling.
Cut every step to three tenths and it converges again, in eighty iterations and
at order 1: a damped step is a fixed fraction of the Newton step, so it can gain
no more than a constant factor per iteration.

<!-- example-figure {"file":"results/config_003_stiff_damped.rate.svg","caption":"b = 1000 with damping 0.3: the points lie along a slope-1 line, linear convergence."} -->

A cap of two iterations stops the solver short, and it says so; the solution
file then holds a half-converged field.

The last pair of settings files differ only in the residual tolerance. Damped to
a tenth with a loose step threshold and the residual test disabled, the run
reports convergence after 37 iterations with a largest error of 8.99e-3 - three
digits of a solution the other runs reach to rounding. Arm the residual test and
the same run continues to 174 iterations and an error of 6.70e-9, six orders of
magnitude better. Nothing in the first run is wrong except the question being
asked.

<!-- example-figure {"file":"results/config_006_step_test_alone.iterations.svg","caption":"Heavily damped with the step test alone: the iteration stops moving well short of the exact solution."} -->

The figures on this page are the example program's own results, licensed
CC-BY-4.0; each file states its terms.
