<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/7-13 - evolutionary problems by discretisation in time

**Commit:** `882a2a32` (2026-09-18)

`pde.fdm` steps through time. Rektorys' method of discretisation in time -
Rothe's method - replaces the time derivative by a difference quotient and
leaves a boundary-value problem at each level, which is the problem the module
already solved. Nothing in the existing surface changed to support it: the
Lagrange-basis stencils, the chain-rule assembly, `fdm_model` and
`fdm_step_system` are untouched, because the unknown of a step is `u` at the new
level and the levels behind it are data, as fixed within the step as `x`. The
phase is therefore a scheme layer and a bookkeeping layer over an unchanged
assembler, plus four examples.

## What was added

Six compile-time recipes and eight run-time functions, in one `Evolution in
time` section of `languages/buchar/stdlib/pde/fdm.bu`.

`fdm_theta_terms` is the theta family for `mass u_t = S`, and
`fdm_newmark_terms` the Newmark family for `m2 u_tt + m1 u_t = S`, weighting the
space side `(BETA, 1 - 2 BETA, BETA)` across three levels with the damping term
centred. `fdm_outgoing_terms` is `u_t + c u' = 0`, an outgoing boundary written
as an ordinary residual. Each wraps a `*_residual` recipe in `fdm_model`, so the
Jacobian of a step comes from the same differentiation a steady problem uses.

`fdm_history` holds two levels and the clock, with `fdm_history_make`,
`fdm_start_older`, `fdm_history_prime` and `fdm_advance` around it.
`fdm_wave_energy` is the discrete energy of `m2 u_tt = (c2 u')'`.
`fdm_residual_rms` and `fdm_step_converged` are the two convergence tests the
evolutionary demos in `local/wolfram/demos/freefem_link/` run together, and
`fdm_control` gained `step_relative` and `step_absolute` with `fdm_report`
gaining `step_test` to carry the second one. Both tolerances default to zero,
which leaves `fdm_step_converged` on the mean-relative test an existing caller
already had; the 18 existing `t107x`/`t108x`/`t109x` cases and examples 01-04
are unchanged by the addition.

## Three decisions worth recording

**The space side is stored as a residual, not as derivative arrays.** A Newmark
step reads `S` at two past levels. Caching `S` when a level was new costs one
vector per level and removes both the recomputation and any need to keep old
`u'` and `u''` around. This is `7-11`'s *residual as a solved variable* in its
evolutionary form; the steady demos 11-16 that phase also covers were not
touched.

**`SNEW` is passed symbolically and the stored levels as numbers.** That
asymmetry is the whole mechanism. `fdm_model` differentiates through `SNEW`, so
the Jacobian carries `dS/du''` and the step is implicit; an old level
contributes nothing to a derivative because it is not a function of the unknown.

**The space side as a number comes out of column 0 of the same recipe.**
`fdm_advance` needs `S` as a value and the row recipe needs it as an expression.
Writing the model twice would be the obvious route and would drift. Column 0 of
`fdm_model(S)` is `S` itself, so one `expr space(...)` serves both and there is
no value-level copy. This idiom is what the four examples are built on and it is
documented as such.

## The finding that set the scheme

The reference simulation the hyperbolic work is modelled on -
`local/wolfram/demos/freefem_link/2022-04-04 - Undamped WE Random ps-Pulse
Driven` - solves for the increment `deltap` and applies Crank-Nicolson weighting
to the INCREMENT. Reducing its generated `vA`/`vb` forms to strong form gives

    (p^i - 2p^(i-1) + p^(i-2))/dt^2 = c2 (0.5 p^i + 1.0 p^(i-1) - 0.5 p^(i-2))''

The three weights sum to 1, so the scheme is consistent. They are not symmetric
about the middle level, and that costs an order and the amplitude. Measured on
`u_tt = -w^2 u` against the exact `cos(w t)`: max error over four periods falls
at rate 0.54, 0.74, 0.86, 0.93 across four halvings of `dt` - first order, not
second - and the amplitude after four periods is 0.206 at `dt = T/50` and 0.674
at `dt = T/200`, where Newmark `beta = 1/4` gives 0.9995 and 1.000000. A mode
decays by `exp(-w^2 dt T / 2)` over a run of length `T`, verified against the
measured amplitudes to four digits. The scheme is also only conditionally
stable, blowing up at `(w dt)^2 > 4`, so the dissipation buys nothing.

The consequence for a study named *Undamped WE*: applying that formula to the
parameters in the `.edp` itself - `dt = 4.17e-14 s`, `T = 8e-11 s`, `c` from the
Ti bulk modulus and density - a 20 nm component retains under 2 percent of its
amplitude by the end of the run, numerically. Refining the grid raises the
highest `w` it carries and makes this worse.

DG-FDM-G was opened on the strength of that and resolved by the maintainer:
Newmark family with `beta = 1/4` as the default; second-order form with two
history levels rather than a first-order reduction; all four examples. The
unsymmetric weighting was NOT added as a named member - it is outside the family
and reproducing it was declined - so the finding lives in the module's comments,
in this log, and in the reference page rather than in code.

## Examples

`05_fdm_parabolic_evolution` is the heat equation with a manufactured solution,
and separates the error in time from the error in space: implicit Euler halves
with `dt` and Crank-Nicolson stops improving once it is below what a 321-point
grid can resolve. `06_fdm_wave_energy` is the standing wave with the energy
column, the second-order start-up value, and the explicit scheme on both sides
of its CFL limit. `07_fdm_nonlinear_wave` is `u_tt = c2 u_xx - g u^3` with
Newton inside the time loop; it measures the period from two interpolated zero
crossings and reports 2.00004, 1.9831, 1.41013 and 0.95154 as the amplitude goes
0 to 2, against a linear period of exactly 2. `08_fdm_absorbing_layers` drives a
pulse into a layered medium and lets it out through both ends: 1.3e-6 of the
peak energy is left against 7.1e-1 with one end closed.

Each is the one before it with a single thing added, which is the corpus's
existing 01-to-02 relationship continued: 05 is 01 with a time loop, 06 is 05
with two history levels, 07 is 06 with 02's Newton loop back inside it.

## Two reporting defects found in the examples' own first drafts

Both were caught by running the configs rather than by reading the code, and
both are the failure mode this phase's subject makes easy.

A run whose linear solve failed left `u` at the initial condition and then
printed its error against the exact solution AT `t = 0`, which is zero - a
perfect score for a solve that never happened. The error line is now suppressed
unless the run finished.

A damped config printed an error against `sin(pi x) cos(pi c t)`, which solves
the undamped equation only. Example 06 now reports the error only when `m1` is
zero and says why otherwise.

## Language limits met on the way

`@d` and the symbolic layer carried everything this phase asked of them, but
three things shaped how the examples are written and are worth the next author's
time.

An `expr` whose body mixes arithmetic on its formals with a call to another
`expr` containing a transcendental cannot be materialised to a `float` - *its
body uses an operation with no compile-time type rule*. The same expression
inside `fdm_model` materialises fine as a listing, which is why `space_at`
returns `vector[float, 4]` and reads `[0]` rather than returning a `float`. That
is not a workaround for the idiom above, it is the same thing: the idiom exists
because this limit does.

A bare formal as a builtin call's only argument - `sin(cc)`, and `sin(1.*cc)`
after folding - hits the BUCHAR/3-14 leak and is refused with *has a type that
cannot be given program-lifetime storage*. `sin(pi*cc)` is fine. Example 08's
drive is ordinary value code in `config.bu` for this reason, which is the honest
shape anyway: it depends on `x` and `t` alone and nothing differentiates it.

BUCHAR/3-14 also reaches record construction: `fdm_history(dt=...)` fails when
the caller's file has an `expr` formal named `dt`. Member access does not, so
the module ships `fdm_history_make` and callers keep the natural names. And
BUCHAR/1-34 is confirmed shipped - a record carrying a `vector` field crosses a
module boundary by `ref` and mutates correctly, which is what let the history be
one record instead of seven parallel `ref` parameters.

## Validated

- Regenerated all three languages and rebuilt `llvm-mingw-release-dev` from the
  branch baseline before any diagnosis, per the stale-`out/generated` rule.
- `tests/harness/test.py run buchar compile --strategy campaign --build dev`
  with the 18 `fdm` cases named as parity cases: 1161 passed, 0 failed.
- `tests/harness/test.py run buchar compile --strategy parity --build dev`:
  see the run recorded with this phase.
- `tests/examples/check_examples.py --build dev --filter pde`: all eight PDE
  examples compile and run, and examples 01-04 produce byte-identical tracked
  results.
- Four scheme claims measured rather than asserted, each by a shipped config:
  the first-order/second-order split in example 05, second order in time in
  example 06, energy flatness across the Newmark family, and the absorbing
  boundary against a reflecting control in example 08.

## Remaining risk

`fdm_wave_energy` is conserved to the order of the spatial discretisation rather
than algebraically, because its gradients come from the same stencils as the
solution. On a 161-point grid it oscillates by about 4e-5 within a period and
returns; the flatness is the signal and the value is not. An algebraically exact
invariant would have to be built from the assembled operator, which the module
does not expose.

The layered example joins its materials with a smooth arctangent ramp so that
`kappa'` exists and the conservative form `kappa u'' + kappa' u'` is correct. A
genuinely discontinuous interface is example 04's matching-condition mechanism
and the two are not combined here.

No step-size control and no error estimator: a run's `dt` is the caller's and is
checked by refining it.
