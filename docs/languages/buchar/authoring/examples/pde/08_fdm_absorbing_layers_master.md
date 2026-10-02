<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../../examples/pde/08_fdm_absorbing_layers.md","example":"examples/buchar/pde/08_fdm_absorbing_layers"} -->
# A driven pulse leaving through open ends

A pulse is driven into a layered medium, crosses a boundary where the wave speed
doubles, and leaves through both ends of the domain. The ends are absorbing
boundaries written as ordinary residuals, and the energy budget measures how
much of the pulse actually left - against a control run with one end closed,
without which the result would prove nothing.

## What it demonstrates

- `fdm_outgoing_terms`, an absorbing boundary condition written as an ordinary
  residual.
- A layered coefficient in conservative form, `(kappa u')'`, whose derivative
  the compiler works out from the shape of `kappa`.
- An energy budget that has to rise and then fall, rather than stay flat.
- GMRES with a full restart, because one-sided boundary rows make the system
  nonsymmetric.
- A film of the run, its time levels, and its energy on a decade axis.

## The problem

```text
u_tt = (kappa(x) u')' + f(x, t)   on 0 < x < 4,  at rest at t = 0

kappa(x) = kl + (kr - kl) (0.5 + atan((x - x0) / w) / pi)
f(x, t)  = amp exp(-x / depth) exp(-((t - t0) / dur)^2)
x = 0:  u_t - c u' = 0          x = 4:  u_t + c u' = 0,   c = sqrt(kappa)
```

Only the numbers in `kappa` come from the settings file; its shape is compiled,
because `kappa'` is derived from it - the program prints the derivative the
compiler produced. In the drive, the brackets around `((t - t0) / dur)^2` are
not decoration: a unary minus binds tighter than `^`, so `-z^2` would mean
`(-z)^2`, a Gaussian turned into a blow-up.

## A boundary condition is an equation at one point

Nothing in the finite-difference library treats a boundary as a special kind of
object. `fdm_outgoing_terms` builds

```text
(3u^i - 4u^(i-1) + u^(i-2)) / (2 dt) + c u' = 0
```

from the same history the bulk rows read and the same one-sided stencil the
library produces at the endpoint, so `u'` there is accurate to the scheme's
order and the boundary is not the weak link in a second-order run. The sign of
the speed is the outward direction: `+c` at the right end, `-c` at the left.
Getting it wrong does not fail - it doubles the reflection.

## The model and the program

<!-- example-source {"file":"config.bu"} -->

<!-- example-source {} -->

## Running it

Copy the example folder somewhere you can write to, and run it from there:

```powershell
buchar run main.bu -- configs/config_001_outgoing_both_ends.txt results/config_001_outgoing_both_ends.solution.txt results/config_001_outgoing_both_ends
```

The settings file holds fourteen rows: the grid points; `kappa` on the left and
on the right, the interface position and the transition width; the time step,
the number of steps and `beta`; the drive's amplitude, decay depth, centre time
and duration; the right boundary, 0 outgoing or 1 reflecting; and the linear
solver's tolerance. The second argument names the solution table, the third the
prefix the film and figures are named from. The baseline, `kappa` from 1 to 4
with both ends open, prints:

<!-- example-console {"file":"results/config_001_outgoing_both_ends.console.txt"} -->

Follow the energy column as a story. It rises while the drive is on, peaking at
`t = 0.68`; sits nearly flat while the pulse crosses the domain; then falls off a
cliff between `t = 3` and `t = 3.5` as the front reaches the right end and
leaves. The last rows are the small reflection from the layer coming back and
leaving through the left. The pulse travels at `sqrt(kappa)`, 1 and then 2, and
the timing is the reader's to check against the table.

`u` settles onto 0.0264 everywhere at the end, and that is not a leak. A constant
has no `u_t` and no `u'`, so it satisfies the equation and both outgoing
conditions exactly while carrying no energy. It is the net displacement the
drive deposited, which open ends do not hold in place. The program reports it
separately from the wave genuinely still inside, 2.8e-5.

## Results

<!-- example-figure {"file":"results/config_001_outgoing_both_ends.energy.svg","caption":"The energy inside the domain against time on a decade axis: up while the drive is on, a cliff more than three decades high as the front leaves, and a slow tail as the reflected part goes out through the left."} -->

<!-- example-figure {"file":"results/config_001_outgoing_both_ends.levels.svg","caption":"u at six times: the drive is a pulse in velocity, so the displacement is a front with a plateau behind it, stretched to twice its length past the layer where the speed doubles."} -->

<!-- example-figure {"file":"results/config_001_outgoing_both_ends.film.html","caption":"The run as a film, one frame every 20 steps."} -->

## The control and the floor

| Run | Energy left / peak | Wave left inside |
| --- | --- | --- |
| outgoing, `kappa` 1 to 4 | 1.3e-6 | 2.8e-5 |
| right end reflecting | 7.1e-1 | 2.6e-2 |
| uniform, `kappa` 1 | 2.3e-7 | 6.4e-6 |
| outgoing, `kappa` 1 to 16 | 3.6e-8 | 5.8e-6 |

Closing the right end is the control. A run whose energy has fallen to a
millionth could be a working absorbing boundary, or a run too short for anything
to reach the end. The same pulse over the same time with one end closed keeps 71%
of its energy inside; that factor of half a million is what the outgoing
condition is worth.

<!-- example-figure {"file":"results/config_002_reflecting_right_end.energy.svg","caption":"The same run with the right end closed: most of the energy is still inside at the end."} -->

The uniform medium is the floor. With nothing inside to reflect, the 2.3e-7 left
is what the condition itself fails to absorb on this grid. The baseline leaves
about six times more, and the difference is physics: the step in `kappa` is an
impedance change, with an amplitude reflection coefficient of (2 - 1)/(2 + 1) =
1/3, so about a ninth of the incident energy turns around at the layer and
leaves later through the left end.

The figures on this page are the example program's own results, licensed
CC-BY-4.0; each file states its terms.
