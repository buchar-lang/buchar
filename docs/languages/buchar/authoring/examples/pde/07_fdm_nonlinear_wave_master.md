<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../../examples/pde/07_fdm_nonlinear_wave.md","example":"examples/buchar/pde/07_fdm_nonlinear_wave"} -->
# A nonlinear wave: Newton inside every time step

A cubic restoring term makes the wave equation nonlinear, and each time step
becomes a nonlinear steady problem solved by Newton iteration. The result is
physics a linear equation cannot show: the period depends on the amplitude, and
a bigger wave runs faster. The energy column says the shortening belongs to the
equation and not to the integrator.

## What it demonstrates

- `fdm_newmark_terms` on a nonlinear model.
- The two-part Newton test, `fdm_step_converged` and `fdm_residual_rms`.
- A conserved energy to which the model contributes its own term, the quartic
  potential.
- The period measured from two interpolated zero crossings of the centre point,
  not read off a plot.
- Figures of the levels, the midpoint motion, the energy, and the Newton
  convergence inside three time steps, and a film of the run.

## How little is new

| Example | Adds | Problem |
| --- | --- | --- |
| [01](01_fdm_linear_static_solver.md) | fill and solve | steady, linear |
| [02](02_fdm_nonlinear_static_solver.md) | a Newton loop | steady, nonlinear |
| [05](05_fdm_parabolic_evolution.md) | a time loop instead | evolutionary, linear |
| [06](06_fdm_wave_energy.md) | two history levels, Newmark, energy | hyperbolic, linear |
| 07 | 06 with 02's Newton loop back inside it | hyperbolic, nonlinear |

There is no nonlinear time-stepping machinery, because a time step is a steady
problem and a nonlinear steady problem is what the second example already
solved.

## The problem

```text
u_tt = c2 u_xx - g u^3   on 0 < x < 1,   u(0) = u(1) = 0
u(x, 0) = A sin(pi x),   u_t(x, 0) = 0

energy density   e = (u_t^2 + c2 u_x^2) / 2 + g u^4 / 4
```

At `c2 = 1` the linear period of the first mode is exactly 2 whatever the
amplitude. The cubic term stiffens the medium where the amplitude is large.

## Two convergence tests

The step test asks whether the iteration has stopped moving, judging a point
near zero against an absolute tolerance and a large one against its own size - a
wave passes through zero twice a period at every point, exactly where a purely
relative test says nothing. The equation test asks whether the equation is
satisfied, by the root-mean-square of the assembled residual. A damped iteration
creeping towards the wrong answer passes the first and fails the second;
requiring both is cheap.

## The model and the program

<!-- example-source {"file":"config.bu"} -->

<!-- example-source {} -->

## Running it

Copy the example folder somewhere you can write to, and run it from there:

```powershell
buchar run main.bu -- configs/config_001_baseline.txt results/config_001_baseline.solution.txt results/config_001_baseline
```

The settings file holds, one per row: the grid points, `c2`, the time step, the
number of steps, `beta`, the cubic stiffness `g`, the initial amplitude `A`, the
Newton step tolerance (absolute, in squared units), the Newton iteration cap,
and the linear solver's relative tolerance. The second argument names the
solution table, the third the prefix the film and figures are named from. The
baseline, `g = 20` at amplitude 1, prints:

<!-- example-console {"file":"results/config_001_baseline.console.txt"} -->

Within a step the Newton update falls by roughly its own square each iteration:
quadratic convergence, the signature of an exact Jacobian. Nobody wrote it; the
compiler produced `-3 g u^2` from `space` in `config.bu`. An approximate one would
show as five, then eight, then the cap, as the amplitude rose.

## Results

<!-- example-figure {"file":"results/config_001_baseline.midpoint.svg","caption":"u(0.5, t) against the linear motion of the same amplitude: the nonlinear wave completes a period in 1.41 rather than 2."} -->

<!-- example-figure {"file":"results/config_001_baseline.energy.svg","caption":"The relative energy drift, at the 1e-4 level and returning, while the period changes by a third."} -->

<!-- example-figure {"file":"results/config_001_baseline.newton.svg","caption":"The Newton update inside three time steps on a decade axis: quadratic convergence in each."} -->

<!-- example-figure {"file":"results/config_001_baseline.film.html","caption":"The nonlinear wave as a film, 81 frames."} -->

## The period is the nonlinearity

| Run | A | Measured period | Energy drift | Newton per step |
| --- | --- | --- | --- | --- |
| linear limit, `g = 0` | 1.0 | 2.00004 | -9.7e-7 | 2 |
| weakly nonlinear | 0.125 | 1.9831 | -7.0e-7 | 2 or 3 |
| baseline | 1.0 | 1.41013 | +9.0e-6 | 3 |
| strongly nonlinear | 2.0 | 0.95154 | +3.1e-4 | 3 |

A linear medium's period does not depend on how hard it is struck, and every row
but the first is a period that does - a factor of two across the four runs. The
energy stays small while the period changes, and the largest drift is in the row
where the time step resolves the shortest period least well. The linear run
takes two Newton iterations a step: one to land on the answer and one to confirm
it, with an update of exactly zero.

<!-- example-figure {"file":"results/config_003_strongly_nonlinear.midpoint.svg","caption":"The midpoint at amplitude 2: the period falls to 0.95."} -->

Capping Newton at one iteration makes every step report the cap, and the answer
still lands: `u(0.5, 2)` is -0.887316 against the baseline's -0.887356, and the
period agrees to four digits. One Newton step from a converged previous level is
already nearly exact; hitting the cap says the tests were not passed, not that
the result is wrong.

The figures on this page are the example program's own results, licensed
CC-BY-4.0; each file states its terms.
