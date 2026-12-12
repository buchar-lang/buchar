<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/7-12 - globalization for the hard nonlinear models

**Commit:** `f790d6df` (2026-09-18)

Two strategies for a Newton iteration that will not start. Both are implemented,
tested and documented; the more useful result of the phase is that the model
family it named does not need either, and that finding is recorded rather than
worked around.

## What was added

`fdm_report` gained `oscillation`, a checkerboard detector computed in the pass
that already applies the update - the same trade 7-11 made for `residual_rms`,
so it costs one subtraction per unknown and is correct over `k` fields rather
than over the first one.

`fdm_stabilizer` and `fdm_stabilize` carry the continuation schedule, and
`fdm_stabilized_converged` is the convergence test a caller holding one uses.
`fm_steepest` joins `fdm_method` and `_fdm_steepest` implements it: one
steepest-descent step on `||A x - b||^2` from zero, four lines and no iteration.

`examples/buchar/pde/09_fdm_globalization` ships the mechanisms over four models
- two fGen families crossed with a `u` and a `u'` placement - selected by a
compile-time `@select` on an `expr` constant.

## The two gates, and the one that measurement reversed

DG-7-12-A put the `mu` policy in the module rather than leaving each caller to
write it. The line it was accused of crossing had already been drawn on the
other side: `fdm_history` plus `fdm_advance` is the same shape - module-owned
state, caller-driven loop - and `fdm_control` is already pure iteration policy.

DG-7-12-B made the detector a normalised ratio instead of the phase's bare
alternating sum. That sum carries the units of `u` and grows with the point
count, so a threshold on it is a tuning constant every refinement invalidates.
The ratio is exactly 1 on a pure checkerboard and 0 on a smooth step, so `0.5`
means the same thing everywhere.

**The schedule's ordering was got wrong first.** The initial version raised `mu`
on the detector and lowered it on the residual, each arm reading its own
observation, so that neither could ring against the other. A real trace killed
it: a converging run reports `oscillation` of 0.92 on steps whose residual is
falling by an order of magnitude each time, because a step near convergence is
at rounding level and its shape is noise. The residual now decides first and the
detector only qualifies a raise. Both orderings read well on paper.

## A defect the phase uncovered

`step_norm` is the *mean relative* step, so it divides by the iterate and skips
a point whose magnitude is not above zero - a guard against dividing by an exact
zero, which a NaN fails too. A wholly non-finite iterate therefore skipped every
point and reported a mean relative step of **exactly zero**, which every step
test calls converged. Measured: `residual_rms` came back `inf`, `step_norm` came
back `0`, and the run reported "converged in 3 Newton iterations" on an answer in
which every point was NaN.

The blended test already refused it (`NaN < 0.` is false) and so did the
residual test (`inf` against a tolerance), so only the **default** test was
blind. `fdm_step_system` now reports `ns_breakdown` on a non-finite step, which
the status check every caller already performs is what catches.

The fix is deliberately narrow and does **not** police `math.sparse`: a
`linsolve_*` can still return `ns_success` with an answer that is not a number.
That is thirteen functions in another module and is left open.

## What it was worth, measured - and this is the part to read

**The strategies work and the models do not need them.** The detector fires: on
the rational nonlinearity in `u'` at `a = 0.001`, started from a sawtooth,
`oscillation` reaches exactly 1 - a pure grid-frequency mode. Newton converges
through it anyway, to `1.0e-10` in eleven steps, from a zero start and a
sawtooth start alike. A checkerboard STEP and a stalled ITERATION are two
different things, and on this family the first never becomes the second.

Where Newton did fail here it failed *arithmetically*: `exp(b u')` overflows
once a step overshoots and the next Jacobian stops being numbers. No strategy
that still evaluates the model can rescue that; damping can, which example 02
already teaches. **A problem that stalls in the way these strategies are for is
not yet in this corpus**, and example 09 says so in its own header instead of
implying a rescue it does not demonstrate.

What the example does show is that the term is not free in either direction,
which is worth as much. One settings row apart:

| Config | Start | Stabilization | Result |
| --- | --- | --- | --- |
| `config_001` | zero | off | converged, 11 steps, error `1.01e-10` |
| `config_002` | sawtooth | off | converged, 11 steps, error `1.00e-10`, **oscillation exactly 1** |
| `config_003` | zero | off, 50 descent steps | converged, 60 steps, error `1.90e-9` |
| `config_004` | zero | on | **stalled at the cap**, error `1.05e-3` |
| `config_005` | sawtooth | on | converged, 13 steps, error `1.99e-13` |

`config_004` against `config_001` is stabilization arming against a run that was
already working and costing it three orders of magnitude. `config_005` against
`config_002` is the same term where the steps really were checkerboards, buying
three orders for two extra iterations. Nothing in the module can decide which
side a problem falls on.

## Things worth the next author's time

**A record's field defaults come from its constructor, not from its type.**
`var s: fdm_stabilizer;` zeroes the storage; `fdm_stabilizer()` applies the
declared defaults. For this record the difference is not a milder version of the
same thing - a zeroed `raise_factor` multiplies `mu` by nothing and a zeroed
`oscillation_limit` calls every step a checkerboard - so the schedule runs,
reports nothing wrong, and does nothing at all. Measured, not assumed, and it is
now stated in the record's own comment and in the reference.

**`@select` on a compile-time `expr` constant resolves to one arm**, which is
what lets four models share one build with no arithmetic hazard. Blending them
with run-time weights would have been the obvious alternative and is wrong:
`w*exp(b*du)` with `w = 0` still evaluates the exponential, which overflows to
infinity, and `0 * inf` is NaN rather than zero. A weight does not switch a term
off.

**Which sign stabilizes depends on how the residual is written.** For
`a u'' + ... = 0` with `a > 0` the diagonal contribution is `-2a/h^2`, so the
stabilizing terms are `-mu u` and `+mu u''` - the opposite of the `+mu u`,
`-mu u''` the phase specification names, which belongs to the `-a u'' - ... = 0`
convention. Taking the wrong one does not fail: it weakens the diagonal, the
checkerboard worsens, and the schedule raises `mu` against itself.

## Validated

- Regenerated all three languages and rebuilt `llvm-mingw-release-dev` from the
  branch baseline before any diagnosis, per the stale-`out/generated` rule.
- `tests/harness/test.py run buchar compile --strategy parity --filter fdm
  --build dev`: 23 passed, 0 failed (19 pre-existing plus the four new cases).
- `tests/examples/check_examples.py --build dev --filter 09`: compiles and runs,
  5 configs.
- `tests/docs/validate_agent_docs.py`: OK.
- `t1102_fdm_nonfinite_step_refused` was proved non-vacuous: removing the guard
  flips three of its assertions - the step is not refused, it reports success,
  and the caller's iterate IS poisoned - and `fdm.bu` was restored byte-identical
  afterwards, confirmed by hash.
- `t1100` initially asserted that a descent step and GMRES agree bit for bit on
  `A = I` and the golden came back `false`. The claim was wrong, not the code:
  the descent step is exact and GMRES is right only to rounding, its Givens
  rotations having done arithmetic the four lines do not. The case now compares
  against the closed-form answer and pins that difference explicitly.

## Remaining risk

`math.sparse` is untouched, so a `linsolve_*` can still report `ns_success` with
a non-finite answer. `fdm_step_system` no longer believes one; nothing else in
the standard library checks.

The continuation schedule's defaults - `mu_start` of `1.e-2`, factors of 4 and
0.25, an `oscillation_limit` of 0.5 - are calibrated against the detector's `0`
to `1` range and against one model family. `config_004` is a measured case where
they make a solvable problem unsolvable within its cap.

The corpus still lacks a problem that stalls the way these strategies are for,
so neither strategy is demonstrated rescuing a run. Whether to keep example 09
as a mechanism demonstration, build such a problem, or drop it is a corpus
decision left to the maintainer.
