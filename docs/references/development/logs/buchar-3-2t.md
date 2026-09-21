<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/3-2T - `simplify` must not fabricate a non-finite value

**Commit:** `85b37b64` (2026-08-03)

Recorded on 2026-08-02 as a deferred half of 3-2J and scheduled a day later. The
entry described it as an annihilation guard; measuring before scheduling turned
it into something larger and sharper, and the phase is best stated as one rule
with several enforcement points rather than as a fix to two lines.

**The rule.** `simplify` may not produce a value that is not a number. This was
never a new idea: `foldBuiltinCall` has always refused to fold `sqrt(-1.)` so a
domain error stays visible instead of becoming a `nan` inside a numerical model.
`simplifyPow` simply never got the same discipline, and the cost was a *wrong
answer* rather than an ugly one.

## Four findings

**1. The severe consequence had nothing to do with `@limit`.** `makeNumberNode`
writes a literal's `text` with `numText`, and that field decides int-versus-real
downstream. `numText(inf)` is `"inf"` — no `'.'` — so a fabricated infinity
materialised as an **integer** literal: `let bad := @simplify(1./0.)` compiled
silently and printed `-9223372036854775808`, and annotating it `: float` failed
with `cannot initialize 'float' from 'int'`. Reachable without `@limit` anywhere
in the program, and not recorded anywhere before this phase.

**2. Fixing `simplifyPow` alone converts a decline into a silent wrong answer.**
`limitAt`'s `infOverInf` test consumed the very fold that was wrong. Stop
folding `0^-1` and `(1/x)/(1/x^2)` stops classifying as `inf/inf`, does not
classify as a pole either, and falls through to `simplify(makeDiv(nv, dv))` —
answering `1` where the answer is `0`, having previously declined honestly. The
`limitAt` update was therefore mandatory and same-phase.

The predicate needed widening twice, and the second time was only visible from a
run. `divergesAt` answers *is this term an infinity*, which is right for
`simplifyMul` (its factors are separately simplified) and for `scanHazards`, but
**wrong inside `limitAt`'s loop**: after one round of L'Hôpital a half is a
*product* containing a divergence (`-1 * 0^-2`), never a bare one. That needed
the companion `containsDivergence`. Both are now shared in the header, because
three layers must agree on what an infinity is and encoding it three times is
how they drift.

**3. There was a fourth site, and it was in the polynomial view.** Not predicted
by the roadmap and found by re-running the probe after the fix looked complete:
`@simplify(0. * (1./0.))` still returned `0`. The polynomial representation has
its **own** copy of both mistakes, reached through `@simplify`'s expansion
candidate rather than through `simplifyMul` — zero is the empty polynomial, so
it absorbs every other factor, and `0^-1` enters as an ordinary opaque atom, so
an identical one *cancels* against it. That second one made `(1/0)/(1/0)` reduce
to `1`, which is worse than the `nan` it replaced for looking right.

Repaired by refusing the view wholesale at the single public entry `toPoly`
rather than factor-by-factor inside the recursion: an empty term set cannot
represent an infinity, so there is no repair, only a refusal — and one linear
scan per entry keeps it off a path `@expand` and `@canonical` share.

**4. Declining changed the shape of the infinity, and the shape mattered.**
`@simplify(1./0.)` now returns a standing `1 / 0`, which materialised with
integer lexemes and became an integer trap — while the language's own
`let z := 1./0.` correctly gives `inf`. Materialising may not change the value
it materialises, so a declined division now emits real literals. This was a
regression introduced by the phase and caught by the probe, not by the suite.

## DG-3-M and DG-3-N

**DG-3-M — a declined annihilation leaves the product standing** (rather than an
absorbing `TermKind::Undefined`, or an error channel on `simplify` itself).
Fixpoint is stable because re-simplifying takes the same declining path, so
idempotence needed no special case. The absorbing kind is the better end state
and is carried as **3-2U**; it wants evidence about which declining shapes
actually occur, which only this phase could produce.

**DG-3-N — materialisation refuses a non-finite `Num`,** as a positioned program
error. Deliberately narrowed during implementation: the first attempt also
refused the standing `1/0` shape and **broke the inspection path**, because
materialisation is the intermediate representation *between* nested operators —
the walk materialises innermost-first — so `@text(@simplify(1./0.))` became an
error instead of the rendering of one. The line that survives: the guard catches
a value the VM *fabricated*, which the programmer cannot see in their own
source; a division the programmer wrote is a language question, not this pass's.

## Deliberately out of scope

`@limit`'s `0 * infinity` *product* form still declines with "write it as a
quotient" — `t535` did not move. And 3-2S's `@denominator(x / 2.)` residual is
**not** a shared root cause despite sharing the `Num^Num` fold site: that is a
correct *finite* fold with a presentational consequence, and repairing it means
declining to fold numeric reciprocals, a normalisation-policy change that would
move goldens across the suite.

## The hot-path objection

It dissolved structurally rather than by measurement: the scan runs only under
`coeff == 0.0`, already the terminal and rare branch, so the ordinary path
executes the instructions it did before. Measured anyway, on a symbolic-heavy
compile (five nested expansions plus `@canonical`/`@collect`, seven runs each,
stash-and-rebuild for the baseline) because the entry demanded it: **before
265–434 ms (median 343), after 304–366 ms (median 317)** — no measurable change,
run-to-run variance dominates. Recorded with the caveat that `test.py diagnose`
**cannot** see an effect this size, since suite timing is dominated by compiler
process startup (HARN-3's own finding); the suite was the wrong instrument and
the playground compile was the right one.

## Files, validation, risk

`symbolic_term.{hpp,cpp}`, `symbolic_poly.cpp`, `symbolic_pass.cpp`. No new
translation unit, so no manifest entry, no `gen`, no `submit`. Sem-only; nothing
reaches BIR. Core, PASCALLI and BUBAS untouched.

BUCHAR compile **521/521 in both modes**. Exactly one existing golden moved —
`t534`, on the line that had been kept as a golden *specifically* to pin the
wrong answer, from `0` to `0 / 0`; its prose was rewritten, since it documented
the defect as unfixed. New `t540_symbolic_nonfinite_folds` pins all four sites,
the ordinary-annihilation cases that must **not** change, and the
materialisation consistency between `1./0.` and `@simplify(1./0.)`.

Residual risk: `addInto`'s `+=` in the polynomial view is still unguarded
against overflow, on the argument that DG-3-N is the backstop for anything that
leaks from a path `simplify` does not own; that backstop is now proven by
construction but not by a test, since no input was found that reaches it.
