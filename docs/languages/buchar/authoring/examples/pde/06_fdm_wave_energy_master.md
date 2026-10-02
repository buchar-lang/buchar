<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../../examples/pde/06_fdm_wave_energy.md","example":"examples/buchar/pde/06_fdm_wave_energy"} -->
# The wave equation, watched by its own energy

The wave equation is stepped through time with the Newmark scheme, and every
printed row carries the total energy. A hyperbolic problem is not a parabolic one
with a second time derivative: a scheme that loses a little amplitude per step
loses all of it over a long run, silently, because the answer stays smooth and
plausible the whole way down. An undamped wave has a conserved energy, and
printing it is the cheapest guard there is against that failure.

## What it demonstrates

- `fdm_newmark_terms`, the Newmark weighting of the space side across three time
  levels.
- `fdm_start_older`, the second-order start-up value a three-level scheme needs.
- `fdm_wave_energy`, the one printed column that tells a reader whether the
  integration is honest.
- A run that becomes unstable, detected and stopped, with its growth drawn.
- A film of each run, its time levels and its energy over time.

## The problem and the scheme

```text
m2 u_tt + m1 u_t - c2 u_xx = 0   on 0 < x < 1,   u(0) = u(1) = 0
u(x, 0) = sin(pi x),   u_t(x, 0) = 0

exact u = sin(pi x) cos(pi c t)   when m1 = 0
```

Written as a recurrence over three levels, a scheme weights the space side by
`w0, w1, w2`. Weights summing to 1 make it consistent, and consistency is the
check usually performed. It is not enough: unless the weights are also
symmetric, `w0 = w2`, every mode decays at a rate nobody chose. On a single mode,
a consistent but unsymmetric `(0.5, 1, -0.5)` weighting keeps 0.674 of its
amplitude after four periods at `dt = T/200`, where Newmark's
`(0.25, 0.5, 0.25)` keeps 0.999998. Refining the grid raises the highest
frequency it carries and makes that decay worse, not better.

`fdm_newmark_terms` is symmetric for every `beta`, so the whole family is
lossless:

| `beta` | Scheme | Stability |
| --- | --- | --- |
| 0.25 | average acceleration, the default | unconditional |
| 0 | explicit central differences | only while `c dt / h <= 1` |

Both are second order and both conserve energy; the difference is the step you
are allowed to take, which is why the printed CFL number sits beside the energy.

## The start-up value is not a detail

A three-level scheme needs two starting levels and the problem gives one.
`fdm_start_older` supplies `u(-dt)` from the Taylor expansion, taking the second
derivative from the equation itself:

```text
u(-dt) = u0 - dt v0 + (dt^2 / 2) S(u0) / m2
```

Dropping the quadratic term is the usual shortcut, and it silently costs a global
order: the scheme stays second order and the run converges at first. The program
measures the observed order rather than trusting either.

## The model and the program

<!-- example-source {"file":"config.bu"} -->

<!-- example-source {} -->

## Running it

Copy the example folder somewhere you can write to, and run it from there:

```powershell
buchar run main.bu -- configs/config_001_newmark_default.txt results/config_001_newmark_default.solution.txt results/config_001_newmark_default
```

The settings file holds, one per row: the grid points, the squared wave speed
`c2`, the time step, the number of steps, `beta`, the damping `m1`, and the
linear solver's relative tolerance. The second argument names the solution
table, the third the prefix the film and the figures are named from. Newmark at
`dt = 0.0025` on 161 points, over one period, prints:

<!-- example-console {"file":"results/config_001_newmark_default.console.txt"} -->

Read the drift column as a shape, not as a value. It rises to 9e-5 and returns to
-1e-6, twice, and `t = 2` is exactly one period of this mode. The wobble is not
loss: the energy is computed from the same stencils as the solution, so it is
exact only to the order of the spatial discretisation and breathes over a
period. What matters is the value at the end of each period, and it does not
walk.

## Results

<!-- example-figure {"file":"results/config_001_newmark_default.energy.svg","caption":"The relative energy drift over one period: it breathes and returns, with no trend."} -->

<!-- example-figure {"file":"results/config_001_newmark_default.levels.svg","caption":"Six time levels of the standing wave over one period."} -->

<!-- example-figure {"file":"results/config_001_newmark_default.film.html","caption":"The run as a film, one frame per ten steps."} -->

## The other runs

| Run | Energy drift | Error |
| --- | --- | --- |
| Newmark, one period, `dt = 0.0025` | -9.7e-7 | 1.5e-8 |
| Newmark, `dt = 0.02` | -9.5e-6 | 5.5e-4 |
| Newmark, `dt = 0.005` | +5.0e-6 | 3.4e-5 |
| explicit, CFL 0.8 | -3.9e-6 | 6.6e-10 |
| explicit, CFL 1.28 | stopped at step 28, unstable | |
| damped, `m1 = 0.5` | -0.633 | not applicable |

The two Newmark runs at `dt = 0.02` and `dt = 0.005` differ by four in the step
and by sixteen in the error, at an end time where the exact solution crosses
zero so that the phase error shows directly. That factor is the observable proof
that the start-up value is right: a first-order start would give a factor of four,
and would look perfectly reasonable on its own.

The explicit scheme past its stability limit grows without bound, and the program
stops it once the solution passes a limit and says why:

<!-- example-console {"file":"results/config_005_explicit_unstable.console.txt"} -->

<!-- example-figure {"file":"results/config_005_explicit_unstable.energy.svg","caption":"The explicit scheme at CFL 1.28: the energy grows by orders of magnitude within a few steps, on a log scale."} -->

The damped run is the control. Its drift is -0.63 because the equation is
genuinely damped, and the difference between the two kinds of loss is visible in
one column:

<!-- example-figure {"file":"results/config_006_damped.energy.svg","caption":"The energy with damping m1 = 0.5: a physical loss, falling steadily."} -->

The figures on this page are the example program's own results, licensed
CC-BY-4.0; each file states its terms.
