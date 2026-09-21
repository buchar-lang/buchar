<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/3-13 - `@solve` verifies a residual that is only rounding

**Commit:** `04fb333c` (2026-09-21)

`@solve` now accepts a correct answer whose substitution leaves only
floating-point rounding behind a free symbol. `satisfies()` in
`languages/buchar/sem/src/symbolic_solve.cpp` judges a still-symbolic residual
coefficient by coefficient, using the existing scaled tolerance
`negligible(c, numericScale(substituted))`. Before, that tolerance applied only
when the residual reduced to a bare number.

**The phase diagnosis was wrong, and the gate options followed it.** The entry
said a 4x4 swelled past what the polynomial view could settle ("expression size,
not a symbol"). Instrumenting `satisfies()` on the BUCHAR/7-9 stencil system
showed the real residual: `1.1102230246251565e-16 * h`. `simplify` folds the
Cramer quotient `-1/3` to a `double`, and a row carrying `h^3` substitutes it
back as one ULP on a coefficient that still multiplies `h`. The evidence against
size:

- fully symbolic 4x4 systems (16 free coefficients) and tridiagonal 4x4 systems
  solved before the fix;
- in sweeps of generated systems, 9 of 141 with at most three unknowns failed,
  and 43 of 112 with four or five;
- the same stencil system passed or failed depending only on how its equations
  were spelled.

**DG-3-13-A = A**, per-coefficient tolerance. The two rejected size-premised
options (a lower limit, fraction-free elimination) fix nothing: a 3x3 fails,
and elimination still folds `1/3`. Numerical verification at fixed points was
rejected because it swaps proof for sampling. Exact rational constants,
which remove the cause, are a new number representation across the VM; at the
maintainer's direction they are queued as `BUCHAR/3-15`. The rationale is in
`docs/languages/buchar/design_visions_and_plans.md` under DG-3-13-A.

The univariate path goes through the same `satisfies()` and so gains the same
acceptance. Divergence is still tested first, so a cleared denominator still
cannot introduce a spurious root.

## Files changed

- `languages/buchar/sem/src/symbolic_solve.cpp` - `satisfies()` per-coefficient
  check.
- `tests/buchar/cases/compile/t1103_solve_rounded_residual/` (new) - the 7-9
  stencil system in both spellings plus a 3x3; all three were refused by the
  pre-fix Stable binary.
- `tests/buchar/cases/compile/t1104_solve_unverified_refused/` (new,
  expected-error) - wrong candidates still refused: one numeric residual and two
  symbolic ones (`sqrt(x) + a`, `asin(x) - a`). No case covered this refusal
  before.
- `docs/todo.md` - 3-13 removed; `3-15` added.
- `docs/languages/buchar/design_visions_and_plans.md` - DG-3-13-A.

## Generated files regenerated

All three languages were regenerated before the first Dev build, as policy
requires. No canonical input changed, so there is no generated product and
nothing to submit. The two new goldens were written by the harness under parity
and normalized from CRLF to LF.

## Validated

- Dev: BUCHAR compile `--strategy parity` 1177/1177.
- Stable: BUCHAR compile `--strategy hardcoded` 1177/1177.
- `check_examples.py` 52/52 on Dev and on Stable.
- Playground sweeps: all 253 generated systems now solve, except three that are
  genuinely singular and correctly refused.

## Remaining risk

- The scale is `numericScale(substituted)`, measured after `simplify` has
  already collapsed the residual, so in practice it is at least 1. With
  constants near 1e6, legitimate rounding can exceed `1e-12` and the answer is
  still declined. That is the safe direction, and it is shared with the old
  bare-number rule.
- Coefficients are judged without knowing the magnitude of the atoms they
  multiply. `1e-13 * h` is accepted even where `h` is large. This is the same
  caveat as the existing tolerance and is removed only by `3-15`.
- PASCALLI and BUBAS were not run; the change is confined to BUCHAR semantic
  source.
