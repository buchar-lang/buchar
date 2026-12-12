<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# OTHER/LICENCE-8 - the contributor agreements as completable forms

**Commit:** `96261901` (2026-10-07)

`OTHER/LICENCE-7` published the two contributor agreements as statements of
intent: the terms were visible and arguable, but no party could be identified
in them, the grants were described rather than made, and nothing recorded what
a given signature covered. This phase rewrites both as version 0.2 forms that
a lawyer can review clause by clause and a contributor can complete.

## What changed in the instrument

**The grant is now made, not described.** Each form concludes a licence
agreement under the Civil Code's licence provisions and the Copyright Act. It
names the manners of use (section 12(4)), states the four dimensions Czech law
expects a licence to fix - territory, duration, quantity and manner - says
expressly that the licence is free of charge, and gives the written consent to
sublicensing and to assignment that the Civil Code requires. The undertaking
that every contribution stays under an OSI-approved licence is redrafted as an
enforceable obligation, with a remedy: an uncured breach ends the consent to
commercial sublicensing for the future.

**Every party has fields.** The individual form identifies the contributor by
name, date of birth, residence, notice address and every commit identity; the
corporate form identifies the organisation by register entry and identification
number, the signatory by basis of authority, and a CLA Manager who may change
the list of Authorised Contributors by a one-page notice.

**The covered scope is chosen at signature.** Option A covers every
contribution; option B covers only the contributions named in Schedule 1, by
name, subject and at least one concrete identifier, and grows by a signed
Supplement. A separate box brings in earlier submissions. Clause 2.4 binds the
maintainer not to merge material outside the scope, which is why this does not
revive the size threshold `DG-LICENCE-H` rejected: coverage is fixed in writing
before review rather than judged during it, so the tree never holds an
uncovered contribution. The amendment is recorded in `docs/visions.md` under
`DG-LICENCE-H`.

**An employed individual has a route that does not need the corporate form.**
Schedule 3 of the individual form is an employer's statement that it exercises
no right in the contributions within the scope - the same instrument the
maintainer is obtaining for the project itself under `DG-LICENCE-A`'s fourth
rider.

**Open questions are marked where they arise.** Fifteen points in the
individual form ([R1]-[R15]) and six in the corporate form ([C1]-[C6]) are
flagged in the text and explained in a closing section that is not part of the
agreement: among them whether a licence may reach manners of use not yet known,
whether the statutory right to additional remuneration survives a free
licence, how clause 3.5's irrevocability meets the author's right to withdraw
for changed convictions, and whether the clause 6 undertaking and its remedy are
enforceable as drafted.

## Files changed

`docs/legal/cla-individual.md`, `docs/legal/cla-corporate.md` (rewritten),
`CONTRIBUTING.md` (the scope choice, one paragraph), `docs/visions.md` (the
`DG-LICENCE-H` amendment), this log. `docs/todo.md` carried the phase entry
during the work and is net unchanged.

## Generated files regenerated

`out/docs/phase_index.md`, which is untracked. No language product is affected.

## Validated

- `python tests/docs/validate_agent_docs.py`: OK.
- `python tests/docs/check_license_headers.py`: passes; both forms keep their
  SPDX tags.
- `git diff --check`: clean.
- No build or harness run: the change touches no source, build wiring or test
  case.

## Remaining risk

**The forms are still unreviewed drafts**, and say so in their banners; the
qualified legal review stays the maintainer's act listed in `docs/todo.md`.
The statute citations are deliberately limited to provisions the author was
sure of. Note [R1] asks the reviewer to add the Civil Code section numbers for
the sublicensing and assignment consents rather than have them guessed.

**The forms are English-only.** [R1] puts the bilingual question to the
reviewer; `OTHER/LICENCE-7` recorded the same gap.

**Option B adds administration.** Each extension needs a countersigned
Supplement before the contribution can be merged. The maintainer accepted that
cost in exchange for contributors - especially organisations - who will
license one feature but not a standing future.
