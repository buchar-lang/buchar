<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/7-11 - the residual as a steady-loop convergence test

**Commit:** `42bdfad3` (2026-09-18)

A Newton iteration can stop moving at a point where its equation is not
satisfied. The step tests `pde.fdm` already had answer the first question only,
so this phase adds the second and requires both together. The phase was
respecified before it was implemented, because its original goal - *carry the
residual as a solved variable* - turned out to describe the Wolfram original's
workaround rather than a technique worth porting. DG-FDM-H records that;
`design_visions_and_plans.md` owns it.

## What was added

`fdm_control` gained `max_residual` and `fdm_report` gained `residual_rms`, both
zero by default, so a caller written before them sees the plain mean-relative
step test it always had. `fdm_step_converged` applies whichever tests are armed
and requires the residual test AND a step test when `max_residual` is above
zero.

`fdm_step_system` fills `residual_rms` in the loop that already writes
`rhs = -res`, which is what makes the quantity cheap: one multiply-add per row
and no second pass over anything.

## The decision that shaped the change, and the defect it closed

**The residual is a number already.** Demo notebooks 11-16 obtain it by adding
`res` to the unknown list - `{du}` becomes `{du, res}` with a row defining it -
and read its norm out of the solution vector. Their numeric residual existed
nowhere except inside the generated `bvecFunc` and `AmatFunc`, so solving for it
was the only door. BUCHAR's residual *is* the `res` input to `fdm_step_system`,
and BUCHAR/7-13 established column 0 of `fdm_model` as the same expression as a
number. Reproducing the original would have grown a coupled system from `2n` to
`4n` to recover a value already in hand.

**Which is also why the norm belongs in the report rather than in a second free
function.** `fdm_residual_rms` reads `terms[i, 0]`, the residual column of a
one-field four-column table. Handed a `k`-field `res` matrix, whose columns are
each a *different equation*, it answers for the first field alone and says
nothing about it - and `examples/buchar/pde/03_fdm_coupled_fields` converged on
`step_norm` for exactly that reason. Computing the norm where the matrix already
is fixes the coupled case for every `k` at no cost, and leaves
`fdm_residual_rms` with its one-field contract now stated in its own comment.

## What it is worth, measured

Nine pre-existing example configs reach the same verdict with the residual test
armed at `1.e-10` as without it, so the addition changes no tracked answer. That
also means the corpus did not yet demonstrate the test doing anything, so
`02_fdm_nonlinear_static_solver` gained the pair that does. `config_006` and
`config_007` differ in one row - the residual tolerance - and in nothing else:
the step test alone reports convergence after 37 iterations with a largest error
of `8.99e-3`, and both tests together run to 174 and reach `6.70e-9`. Heavy
damping is what separates them, and it separates them by six orders of
magnitude.

## Two things worth the next author's time

**A settings file decides its own vector's length.** `loadtxt` into
`vector[float, 7]` from a six-row file returns `io_success` and leaves a
six-element vector, so reading row 6 traps. Measured, not assumed. Examples 02
and 03 therefore guard the new row and keep their default when it is absent;
every tracked config carries it. Any later phase adding a settings row meets
this.

**A failed step reports a zero residual.** `fdm_step_system` returns early on a
bad solve with `residual_rms` and `step_norm` both zero, which
`fdm_step_converged` would otherwise call converged. The status check callers
already do is what stands between those, and the module comment now says so.

## Validated

- Regenerated all three languages and rebuilt `llvm-mingw-release-dev` from the
  branch baseline before any diagnosis, per the stale-`out/generated` rule.
- `tests/harness/test.py run buchar compile --strategy parity --build dev`:
  1162 passed, 0 failed.
- `tests/harness/test.py run buchar compile --strategy parity --filter fdm`:
  19 passed, 0 failed, re-run against the final source.
- `tests/examples/check_examples.py --build dev --filter pde`: all 8 PDE
  examples compile and run.
- `tests/harness/test.py idempotence --language buchar --build dev`: idempotent,
  66 indexed files match the stable tree.
- `tests/runtime/check_vocabulary_agreement.py --build dev` and
  `tests/docs/validate_agent_docs.py`: both OK.
- `t1093_fdm_residual_pairing` was proved non-vacuous: restricting the
  accumulation back to column 0 flips both `k`-field assertions to `false`, and
  the source was restored byte-identical afterwards. Its first draft asserted
  the pairing with a control whose *step* test did the refusing; the case now
  isolates the residual arm behind a step threshold of `1.e30`.

## Remaining risk

`fdm_residual_rms` still cannot refuse a `k`-field matrix. The two shapes are a
four-column terms table and an `n` by `k` residual matrix, which are
indistinguishable at `k = 4`, and the function has no status channel to fail
into. Its contract is stated in its comment and in the reference; it is not
enforced.

The examples' guard covers the new row only. Rows 0 to 5 were always required
and a shorter file still traps on them, which is the behaviour those examples
have always had.
