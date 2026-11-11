<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/3-25 - `@solve` solves a linear system block by block, bounded by work

**Commit:** `990e64b8` (2026-11-11)

**Kind:** feature-implementation

**Features:** buchar:symbolic-syntax.solve

`@solve` no longer refuses a linear system of seven or more unknowns. A
system is split into blocks that can be solved one after another, and each
block is solved by Cramer's rule. A work budget replaces the cap of six
unknowns. A resistor divider of 13 unknowns, a triangular system of 8 and a
tridiagonal ladder of 12 now solve exactly; a dense numeric system solves up to
13x13. Resolved gates: DG-3-25-A (B) and DG-3-25-B (A), both in
`docs/languages/buchar/decisions.md`.

## Why the cap went

`kMaxSystemSize = 6` guarded the cofactor determinant, whose term count is
`n!` for dense symbolic entries. Measured before the change: a dense numeric
6x6 took 0.26 s and a symbolic tridiagonal 6x6 0.42 s, while a dense symbolic
6x6 was refused after 6.6 s by verification, below the cap. The count blocked
cheap systems and did not stop the expensive one. No case pinned the cap or its
message.

## What changed

All in `languages/buchar/sem/src/symbolic_solve.cpp`:

- **Block-triangular order.** The coefficient matrix gives each equation's
  unknowns, ignoring coefficients that cancel to zero. Kuhn's augmenting paths
  match equations to unknowns, and Tarjan's components over that matching give
  the blocks in an order they can be solved in. A system with no perfect
  matching is structurally singular and is refused as singular.
- **Each block is solved in its own terms (DG-3-25-B).** Earlier blocks'
  unknowns stay free symbols in its right-hand side. Its answer is verified
  against its own equations as written, then the earlier answers are
  substituted in. A system that does not decompose is one block, solved and
  verified exactly as before.
- **The determinant** expands along the row or column with the most provably
  zero entries, rows first and earlier lines first on a tie, and memoises
  minors by the rows and columns they keep. On a dense matrix the first row
  wins, which is the expansion the function always performed.
- **The work budget** `kMaxSolveWork = 200000` is shared by one solve. Every
  minor evaluated pays the node count of its value, and so does every composed
  answer. Exceeding it is B0105 naming how many unknowns the refused block
  couples. A dense symbolic 5x5 spends about 18,000 and a numeric ladder of 60
  about 5,800; a dense numeric 14x14 and a dense symbolic 7x7 are refused.
- `satisfies()` leaves an unknown with no entry free, which is what lets a
  block be verified alone.

The `symbolic_solve.hpp` header states the new scope and refusal reasons.

## Cases

- `t1424_solve_block_triangular`: a 13-unknown resistor divider with numeric
  resistances, its 7-unknown symbolic form, a triangular system written out of
  order, chains of symbolic blocks of 4 and 10, a 2x2 core inside definitions,
  and a tridiagonal ladder of 12 that initialises a run-time array. The divider
  matches an independent exact elimination entry for entry.
- `t1425_solve_budget_and_singular`, `expect_error`: a dense symbolic 7x7
  overdrawing the budget, a structurally singular system, and a numerically
  singular block inside a system that decomposes.

The catalogue entry `buchar:symbolic-syntax.solve` cites both as evidence.

## Validation

All three languages were regenerated before the first Dev build. Dev and
Stable built without warnings. On Dev under `--strategy parity`: BUCHAR compile
1857 passed, 0 failed, the two new cases included; BUCHAR frontend 203. The 36
`@solve`, rational and complex-root cases also passed with `--deep`. No
existing golden moved. The new cases pass on Stable. `check_examples.py
--filter symbolic` passed all 8 examples with their recorded results
unchanged. `render_snippet_docs.py --check`, `validate_agent_docs.py` and
`check_doc_closure.py` passed.

The work figures and timings above come from `bucle run` on Dev, with a
temporary stderr readout of the budget that was removed before validation.
Each was one wall-clock run.

## Remaining risk

- **`simplify` is exponential in nesting depth**, so a long chain of symbolic
  blocks is slow to compose: twenty blocks take 24 s, doubling per block from
  about the fourteenth. The budget counts nodes and cannot catch it.
  `BUCHAR/3-27` fixes `simplify`.
- **Verification is still the limit for one large coupled symbolic block.** A
  symbolic ladder of 8 and a symbolic divider of 22 unknowns are refused: their
  answers are computed within the budget, but the substitution check cannot
  prove them, because the residual expands past the polynomial view's 512
  monomials. The refusal is the safe direction
  BUCHAR/3-13 states.
- **A dense numeric system** past 13x13 overdraws the budget, because a
  memoised cofactor expansion still evaluates `2^n` minors. Exact elimination
  on numeric pivots is the deferred `BUCHAR/3-26`.
- The user documentation still states the old scope; `DOCS/UPDATE-43` corrects
  it, and `DOCS/WEB-17` adds the published examples.
