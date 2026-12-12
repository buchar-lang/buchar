<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/3-2K - `@factor`, scoped

**Commit:** `d0573d8e` (2026-08-03)

Landed as specified. Two contract questions the roadmap left open were taken to
a decision gate before any edit, and both answers shaped the implementation
rather than decorating it.

**DG-3-N (a) — what a declined `@factor` does. Resolved: a positioned error,
with a provably-finished carve-out.** `sem::Context` has exactly one diagnostic
channel and no severity field, and every declining operator in the VM already
uses it (`@d`, `@limit`, `@series`), so "state it in a diagnostic" and "error"
are the same sentence here; a note channel would have been a core contract
change for one operator. The carve-out is what keeps the rule honest rather than
merely uniform: a *decline* means the engine could not decide, and that is a
different fact from an operand that is finished. Over any ring a polynomial of
total degree at most one has no non-trivial factorisation and a single monomial
is already a product, so `@factor(x + y)` and `@factor(3.*x)` succeed and return
themselves, while `@factor(x^2. + 1.)` is an error. `factorForm` therefore
returns a three-valued `FactorOutcome` rather than a term, because the operator
and the `@simplify` ranking need to distinguish the same three cases and neither
can recover them from the returned term — a declined and an already-factored
operand come back identical.

**DG-3-N (b) — does the factored form join `@simplify`'s ranking? Resolved:
yes, now.** It enters as a fourth candidate beside structural, expanded and
Horner, not as a rewrite applied on sight, because factoring is not an
improvement by itself. The ranking is what makes that visible: pulling `3` out
of `6.*x + 9.*y` costs an operation and is declined, pulling `x` out of
`a*x + b*x` saves one and is taken, and `(x - 1) * (x + 1)` is one operation
dearer than `x^2. - 1.` while carrying half the cancellation risk — so `accuracy`
takes it and `speed` does not. That last pair is the case `symbolic_ops.cpp` has
described in a comment since 3-2H and could not previously produce.

## Three findings

**1. Zero existing goldens moved.** The prediction when (b) was chosen was that
a fourth candidate would move `@simplify` output across the suite and each move
would have to be judged. It moved nothing: 521 cases passed unchanged before the
two new ones were added. The reason is the cost model, not luck — the candidate
only wins where factoring both saves an operation and lowers the risk, and no
existing case sat on that boundary. Worth recording because the opposite was the
stated risk of the gate.

**2. "Did I find anything" cannot be inferred from the factor count.** The first
implementation reported a factorisation by testing whether two or more factors
came back. `x^2. + 2.*x + 1.` factors as the single term `(x + 1)^2` — repeats
are grouped into a power — so counting read that as *nothing found* and declined
a textbook case; `(x^2 + 1)^2` failed the same way. The pipeline now returns the
answer instead of leaving the caller to reconstruct it.

**3. The square-free split did not need Yun's algorithm.** The scope named
square-free decomposition, which normally means Yun over a polynomial GCD. What
the operator actually needs is weaker and much smaller: `gcd(p, p')` is a proper
divisor exactly when `p` has a repeated factor, so splitting into `g` and `p/g`
and recursing reaches the same factorisation — `(x^2 + 1)^2`, which no rational
root can see — with one gcd and no multiplicity bookkeeping. Both branches
strictly lower the degree, so termination is structural.

## Implementation notes worth keeping

Everything exact is exact. The univariate path converts to a `long long`
coefficient vector, guards every multiplication, tests a candidate root by
synthetic division rather than by evaluation, and **verifies the whole
factorisation by re-multiplication** before returning it — cheaper than proving
that `makePrimitive` preserved the content at every step, and it is what lets
the primitive Euclidean chain be written without fear. Nothing is evaluated in
floating point, which is precisely why `x^2. - 2.` declines rather than growing
two irrational factors that do not re-expand to it.

The second reason full multivariate factorisation is out of scope is worth
recording beside the first: a `Poly`'s coefficients *and exponents* are `double`,
so there is no exact integer domain for Hensel lifting to lift in. The in-scope
list is not a budget — it is what survives floating-point coefficients.

The two-term special forms are patterns rather than searches, which is how they
coexist with the multivariate refusal: `E^2. - p^2.*c^2.` is recognised by the
shape of two monomials and never factors a polynomial in two variables. The
perfect-power test is exact double arithmetic (the root multiplied back must
reproduce the coefficient bit for bit), so `0.25*x^2.` is a square and
`2.*x^2.` is not.

The result is assembled by hand and deliberately not passed through `simplify()`,
for `collectBySymbols`' reason: `simplify()` orders a product's factors by
canonical key, and the reading order — numeric content, then the common
monomial, then the polynomial factors — is what the operator is for. Every
ordering is content-determined, so both compilation modes synthesise identical
trees (rule P6).

**Files changed:** `languages/buchar/sem/include/bucle/langs/buchar/symbolic/symbolic_poly.hpp`,
`languages/buchar/sem/src/symbolic_poly.cpp`,
`languages/buchar/sem/src/symbolic_rewrite.cpp`,
`languages/buchar/sem/src/symbolic_pass.cpp`,
`languages/buchar/sem/src/symbolic_ops.cpp`,
`docs/languages/buchar/language_contract.md`,
`docs/languages/buchar/overview/language_ai_guide.md`,
plus `tests/buchar/cases/compile/t541_symbolic_factor_common` and
`t542_symbolic_factor_declined`.

**Generated files regenerated:** none. Sem-only, no new translation unit, no
grammar/AST/lowering change, so no `gen` and no `submit`.

**Validated:** BUCHAR compile 523/523 under `--strategy parity` (hardcoded and
dynamic), including the two new cases; both `buchar/dev` and `buchar/stable`
release presets rebuilt clean; no existing golden moved.

**Remaining risk.** The declined set is a floor, not a characterisation: the
engine says it found nothing, never that a factorisation does not exist, and
degree-2 and degree-3 operands with no rational root are in fact irreducible over
the rationals without the operator claiming so. `@factor` is top-level only — it
factors the operand's polynomial view and does not walk into call arguments — so
`@factor(sin(2.*x + 2.*y))` is unchanged. And the `long long` guards abandon a
search rather than reporting one, so a factorisation lost to a coefficient
overflow is indistinguishable at the surface from one that does not exist.
