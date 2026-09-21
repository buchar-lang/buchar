<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/3-2S - `@numerator`, `@denominator`, `@together`

**Commit:** `44572a4d` (2026-08-03)

Split out of 3-2J on 2026-08-02 as a pair of near-free operators, and **widened
at planning time to three**: `@together` was added on the developer's objection
that the pair alone answers the wrong question. Scoped S, delivered S/M.

## The objection that added the third operator

The pair partitions and never rewrites — `@numerator(e) / @denominator(e)` is
`e` for every `e` — which was recorded as a limitation to "ship honest":
`@denominator(1./x + 1./y)` is `1`, because a sum has no common denominator
until someone computes one. The observation that changed the phase is that this
is only defensible *if* the complementary answer is equally true, and it is:
`@numerator(1./x + 1./y)` is the entire sum. So the pair satisfies its law by
**doing nothing**, and shipping it alone would have read as broken rather than
as half of a pair. `@together` is who computes the common denominator, and the
composition it enables is the domain criterion the phase was justified on:

```buchar
@text(@denominator(@together(e)))   # the roots of this are the singularities
```

The law is therefore stated in the contract as the specification rather than
buried as a caveat. It is what makes `@denominator(sin(x))` = 1 and
`@denominator(1./x + 1./y)` = 1 the *same* rule instead of two special cases.

## The gate: read the written shape, or the simplified one (resolved: simplified)

`splitQuotient` partitions the factors of **one** product node. That is right
for `@text`, which recurses so each level splits itself again; an extraction
operator answers once. Since `makeMul` does not flatten and `a / b` is built as
`a * b^-1`, on the term *as written*:

```buchar
@denominator((a/b) * (c/d))   # would be 1 — a Mul of two Muls, no negative exponent
@denominator((a/b)^2.)        # would be 1 — a positive Pow at the top
```

Both are wrong answers, not honest limitations — the class of defect 3-2J was
restructured to eliminate. Reading `simplify(operand)` fixes both (`simplifyMul`
flattens, `simplifyPow` distributes an integer exponent over a product) and
costs one stated consequence instead: `simplifyPow` folds `2.^-1` to `0.5`,
which `simplifyMul` absorbs into the coefficient, so `@denominator(x / 2.)` is
`1` and `@numerator(x / 2.)` is `0.5 * x`. Recovering `2` from `0.5` is rational
reconstruction — out of scope by the phase's own terms, and it would not
round-trip for `1/3.` anyway.

This is the one place these operators depart from `@substitute`/`@replace`/
`@text`, whose no-implicit-simplify rule is about preserving a shape the
programmer can recognise. Here there is no shape to preserve: the quotient
structure being read *is* the normalised one.

## `@together`, and why LCM was not the expensive choice

Bottom-up over the term tree; at each `Add`, `splitQuotient` each summand,
decompose the denominator factors into base → exponent with `splitPower`, take
the **LCM** (max exponent per base), scale each numerator by what it lacks, and
rebuild. The naive product of denominators would give
`(y*z + x*y) / (x*y^2*z)` for `1./(x*y) + 1./(y*z)` where the LCM gives
`(x + z) / (x*y*z)` — correct and worse, for roughly ten fewer lines over a
decomposition `simplifyMul` already performs. The worse answer was not the
cheaper one.

Three properties fixed at implementation time:

- **A sum with nothing under a bar is returned unchanged**, not wrapped as
  `(x + y) / 1`, so `@together` is a no-op on ordinary polynomials.
- **`simplify` cannot undo it.** `simplifyMul` distributes nothing over a sum,
  so `N * D^-1` survives normalisation. `@expand` *does* redistribute it, and
  that is correct — `@expand` is the named inverse.
- **The LCM map is keyed by `canonicalKey` and iterated as a `std::map`**, never
  in visit order. Both modes must synthesise byte-identical trees (P6); this is
  the same requirement `sortCanonically` exists for, and it was the phase's only
  real trap.

Not a reduced rational form: `x/y + x^2./y` is `(x^2 + x) / y`, because
cancelling a factor common to a *sum* and the denominator needs polynomial GCD —
3-2K's territory.

## Findings worth carrying

- **A name collision inside one translation unit.** `symbolic_term.cpp` already
  had a file-local `productOf` in the L'Hôpital block, taking
  `const std::vector<TermPtr>&` and deliberately *not* simplifying. A second
  by-value overload in the same merged anonymous namespace made every
  pre-existing call site ambiguous, several hundred lines away from the edit.
  Renamed to `quotientSide`, with both comments now saying why the two differ.
  The general point: an anonymous namespace in a 1,100-line file is one scope,
  not one section's scope.
- **The pair's limitation text is not stable under its own companion.** Had
  3-2S shipped alone and `@together` followed, the contract paragraph would have
  been written once and rewritten once. Landing them together let the limitation
  and its remedy be one sentence.

**Files changed:** `languages/buchar/sem/include/bucle/langs/buchar/symbolic/
symbolic_term.hpp`, `languages/buchar/sem/src/symbolic_term.cpp`,
`languages/buchar/sem/src/symbolic_ops.cpp`,
`languages/buchar/sem/src/symbolic_pass.cpp`,
`docs/languages/buchar/language_contract.md`,
`docs/languages/buchar/overview/language_ai_guide.md`,
`tests/buchar/cases/compile/t538_symbolic_numerator_denominator/`,
`tests/buchar/cases/compile/t539_symbolic_together/`.

**Generated files regenerated:** none. Sem-only — three signature-table rows and
one evaluator branch, no lowering op, no BIR change, no new translation unit, so
no `gen` and no `submit`. P3/LA5 do not apply.

**Validated:** BUCHAR compile 520/520 both modes (518 before, +2 new cases), no
existing golden moved — the measurement 3-2I was judged on. Both release presets
rebuilt clean with no warnings. Goldens written through the parity-gated
`test.py update` path.

**Remaining risk:** the numeric-divisor fold is the one answer a user is likely
to be surprised by, and it is mitigated by documentation rather than by code. It
shares a root cause with 3-2T (`simplifyMul`'s eager annihilation), which
remains unscheduled.
