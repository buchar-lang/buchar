<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../../examples/pde/05_fdm_parabolic_evolution.md","example":"examples/buchar/pde/05_fdm_parabolic_evolution"} -->
# The heat equation, stepped through time

The heat equation on the unit interval is advanced in time step by step, and each
step is solved as the steady boundary-value problem the finite-difference
library already solves. The forcing is chosen so that the exact solution is
known, which makes the printed error the discretisation error and nothing else -
and lets four runs separate the error made in time from the error made in space.

## What it demonstrates

- Rothe's method - discretisation in time first - which replaces `u_t` by
  `(u^i - u^(i-1)) / dt` and leaves a two-point boundary-value problem in `x` at
  each time level.
- `fdm_theta_terms`, `fdm_history` and `fdm_advance` from `pde.fdm`: the
  weighting between time levels, the stored previous level, and the roll forward.
- A model written once in a module and differentiated by the library, with no
  Jacobian written by hand.
- The manufactured-solution check.
- A run drawn as a film, a figure of its levels, and a figure of its error over
  time.

## The problem

```text
u_t = a u_xx + f(x, t)    on 0 < x < 1,  t > 0
u(0, t) = u(1, t) = 0
u(x, 0) = sin(pi x)

exact solution   u = exp(-t) sin(pi x)
forcing          f = exp(-t) sin(pi x) (-1 + a pi^2)
```

The exact solution satisfies both boundary conditions and the initial
condition, and putting it into the equation gives the forcing. `theta` weights
the space side between the new level and the old one: 0.5 is Crank-Nicolson,
second order in `dt`; 1.0 is implicit Euler, first order and heavily damping.
Both are unconditionally stable, so neither explodes at a large step; they differ
in what the answer is worth.

## The program

The model lives in a module, `config.bu`, which the program imports. Its space
side is one line, and replacing that line and the exact solution solves a
different parabolic problem without changing `main.bu`:

<!-- example-source {"file":"config.bu"} -->

The main program assembles and solves one time level per step, exactly as the
steady examples assemble and solve once, and rolls the history forward:

<!-- example-source {} -->

## Running it

Copy the example folder somewhere you can write to, and run it from there:

```powershell
buchar run main.bu -- configs/config_001_crank_nicolson.txt results/config_001_crank_nicolson.solution.txt results/config_001_crank_nicolson
```

The settings file holds the grid points, the diffusivity, the time step, the
number of steps, `theta`, and the linear solver's relative tolerance. The second
argument names the solution table to write and the third the prefix the figures
are named from. Crank-Nicolson at `dt = 0.05` on 321 points prints:

<!-- example-console {"file":"results/config_001_crank_nicolson.console.txt"} -->

## Results

<!-- example-figure {"file":"results/config_001_crank_nicolson.levels.svg","caption":"Computed levels at t = 0, 0.05, 0.1, 0.15 and 0.2 against the exact solution, Crank-Nicolson with dt = 0.05."} -->

<!-- example-figure {"file":"results/config_001_crank_nicolson.error.svg","caption":"The largest error over the grid at each time level."} -->

<!-- example-figure {"file":"results/config_001_crank_nicolson.film.html","caption":"The whole run as a film, one frame per time level."} -->

## The error in time and the error in space

Four runs on the same 321-point grid, at two time steps for each scheme, give the
largest error at `t = 0.2`:

| `dt` | Implicit Euler | Crank-Nicolson |
| --- | --- | --- |
| 0.05 | 1.78e-3 | 9.97e-6 |
| 0.0125 | 4.76e-4 | 5.08e-6 |

The implicit Euler error falls by about four when the step is quartered, which
is what first order in time means, measured rather than asserted. The
Crank-Nicolson error starts 180 times smaller and then hardly improves: its time
error has already dropped below the error the grid makes, about 6e-6 at 321
points, and refining the step cannot fix a discretisation in `x`. Refine the grid
and that floor drops with `h^2`.

<!-- example-figure {"file":"results/config_003_implicit_euler.error.svg","caption":"The largest error over time for implicit Euler at dt = 0.05: two orders of magnitude above Crank-Nicolson at the same step."} -->

## A tolerance the solver cannot reach

The tolerance is a relative residual, and the smallest one an iterative solver
can reach is about the norm of the matrix times the machine epsilon. A `1/h^2`
discretisation raises that norm as the grid refines, so a tolerance that works on
a coarse grid becomes unreachable on a fine one: the solve does not become
inaccurate, it stops claiming success. The fifth settings file asks for `1e-12`
on 321 points, and the program stops at the first step and says why:

<!-- example-console {"file":"results/config_005_tolerance_too_tight.console.txt"} -->

The figures on this page are the example program's own results, licensed
CC-BY-4.0; each file states its terms.
