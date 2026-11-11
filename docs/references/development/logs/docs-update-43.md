<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# DOCS/UPDATE-43 - the `@solve` documentation states what the solver does

**Commit:** `34e91167` (2026-11-11)

**Kind:** other-maintenance

**Features:** buchar:symbolic.solve-beyond-quadratic

The user documentation, the AI guide, the AI index, the feature catalogue and
two FDM decision records still described `@solve` as it was before
`BUCHAR/3-13` and `BUCHAR/3-25`. They now match the solver: a square linear
system solved block by block within a work budget, one-variable equations of
degree 1 and 2, and isolation through invertible calls on the principal branch.

## What changed

- **`docs/languages/buchar/user/current_limits.md`, *Symbolic solving*.** It
  said `@solve` handles only one-variable forms. It now lists the three forms
  and states the size limit as the budget measures it: a dense numeric system
  up to 13 unknowns, a dense symbolic one up to 5, and dozens when the system
  splits into small blocks. It lists what is declined: a non-square, singular
  or nonlinear multi-unknown system, a budget overrun, degree 3 or more, an
  unknown inside a non-invertible call, and an answer that cannot be verified.
  It also says there is no numeric fallback.
- **The guide master's `@solve` section.** The scope bullet now requires a
  square system, a new bullet states the budget, and another names the refused
  systems. "Injective calls" became "invertible calls", because `sin`, `cos`
  and `tan` are not injective; the bullet on isolation now names them as the
  principal-branch case. Following AG9, the nonlinear system a reader would
  write is shown as region `rejected_5` of `ai216_solve`.
- **`docs/authoring/for-ai/buchar_ai_index.md`.** `fsolve` mapped to
  `@solve`, which refuses numeric root finding. The row now maps exact solving
  and `sympy.solve`; a new row maps `fsolve`, numeric root finding and
  nonlinear systems to *not built in*, pointing to *Symbolic solving* and to
  `@d`. The phrase "root finding" stays out of the reference, so the index's
  opening claim that a search for it finds nothing still holds.
- **The catalogue entry `symbolic.solve-beyond-quadratic`.** Its title called
  multivariate systems absent; it now reads *Solving cubic and non-invertible
  equations and nonlinear systems*. The id is unchanged (FC6), since the entry
  still means what lies beyond the solver.
- **DG-FDM-C and DG-FDM-E in `docs/languages/buchar/decisions.md`.** Both
  decisions are still in force: `fdm.bu` derives stencils from the Lagrange
  basis and keeps no cache. Only the `@solve` facts they cite are stale. They
  are bold paragraphs, not indexed headings, so a **Status** field would
  attach to the whole section. At the maintainer's choice each record gained a
  dated *Premise superseded* note citing DG-3-13-A, DG-3-25-A and `t1103`, in
  the form of DG-3-25-A's *Amended* line. Neither record's reasoning was
  rewritten.

The limits were measured on Dev with `bucle run`: a dense numeric 13x13
solves and a 14x14 exceeds the budget; a dense symbolic 5x5 solves and a 6x6
is refused at verification; non-square, singular and nonlinear two-unknown
systems each give their own B0105.

## Validation

`ai216_solve` gained one expected diagnostic, written by `test.py update`
under parity and converted back to LF. It passes parity on Dev and on Stable.
The 35 BUCHAR compile cases matching `solve` pass parity on Dev.
`render_snippet_docs.py --check`, `validate_agent_docs.py`,
`check_doc_closure.py` and `render_html_docs.py --check --product buchar`
pass; the last resolves both new `§` targets of the index.

## Remaining risk

- **The budget figures are from one random dense matrix of each kind.** A
  system's cost depends on its entries, so a different dense 13x13 can overrun
  the budget. The pages give the figures as the scale of the limit, and the
  diagnostic states the budget itself.
- **The *Premise superseded* note is outside DR6's letter**, which admits only
  a Status edit. The maintainer chose it over a Status that would have marked
  standing decisions as overturned.
