<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/3-2J - `@limit`, `@series`, and folding as a back-end obligation

**Commit:** `710fb9ee` (2026-08-02)

Objective (7). Planned as one small phase — repeated `differentiate` plus
`@substitute` at the point — and restructured into two stages on contact,
because the recorded first cut is not merely ugly at a numeric point but
**silently wrong** on the expressions series expansion exists for.

## The defect that reshaped the phase

Substituting `x = 0` into `sin(x)/x` yields `sin(0) * 0^-1`. `simplifyPow` falls
past its zero-base guard — which requires a *positive* exponent — into
`std::pow(0, -1)` = `+inf`; `simplifyMul` then reaches `coeff *= 0.0` and takes
its early `return makeNum(0.0)` before the infinity is ever multiplied. So
`@simplify(@substitute[x = 0.](sin(x)/x))` returns `0` where the answer is `1`,
and by the time anyone can inspect the result the evidence that the expression
was indeterminate is gone.

This is reachable through operators that already shipped, without either new
operator. A `@series` built on substitution would have inherited it at every
coefficient, and inherited it precisely on the removable singularities
(`sin(x)/x`, `(1-cos(x))/x^2`, `expm1(x)/x`) that are catastrophic-cancellation
sites — the same failure 3-2H's `cancellationRisk` model was built to rank. The
engine would have been wrong at the one place it is most needed. t534 pins both
halves: the old route still returning `0`, and `@limit` returning `1`.

## The governing principle, and what it removed

The Symbolic VM is not a CAS clone; it exists so a *numerical* model can be
derived without mistakes, and everything it produces is compiled to emit
numbers. Verified during the phase:
`src/compiler/backend/llvm/pipeline.cpp` maps `OptLevel` only to
`llvm::CodeGenOptLevel`, with no `PassBuilder` and no `ModulePassManager`, and
the math declarations carry no purity attributes. **Nothing between the Symbolic
VM and the machine code folds anything.** An unfolded `cos(0.)` in a
materialised expression is therefore a real `call double @cos(double 0.0)` on
every evaluation of the model — emitted code, not a display preference.

Three consequences, and the notable thing is that all three *removed* work:

- **No `method = numeric|symbolic` parameter**, though it was proposed and is
  superficially attractive. It is a no-op except where one answer is right: a
  symbolic point already folds nothing (`@series[x = p, order = 2](sin(x))`
  renders `sin(p) + cos(p) * (x - p) - sin(p) * (x - p)^2 / 2` with no
  parameter), so the switch could only change the result where the point is
  numeric — exactly where the unfolded form is the pessimised one. The symbolic
  reading also already has a spelling, and a safer one: `@substitute` returns
  `sin(0)` today and under `@text` yields a *string*, which cannot reach the back
  end at all. And `method = numeric` is already reserved at 3-2L for numerical
  quadrature, a genuinely different computation. Precedent: 3-2G implemented the
  weaker `@expand` reading as a flag, measured it unobservable, and removed it.
- **Folding went into shared `simplify()`**, not privately into `@limit`.
  `@simplify`'s own contract obliges it independently of `@series`, and the
  engine was inconsistent rather than conservative: `simplifyPow` already folded
  `Num^Num` through `std::pow`, so `2.^0.5` folded while `sqrt(2.)` did not.
- **`@numerator`/`@denominator` were split out** (3-2S, still in `todo.md`):
  L'Hôpital needs the split and `splitQuotient` already provides it, so exposing
  operators is an independent question that must not gate `@limit`.

## The one thing the plan under-scoped

`splitQuotient` reports no denominator for an `Add`, and **every derivative of a
quotient is a sum of quotients** — `d(sin(x)/x)` is `cos(x)/x - sin(x)/x^2`. So
L'Hôpital would have applied to a bare quotient and to nothing else, and
`@series` of any quotient would have failed at every order above the zeroth.
`asQuotient` (cross multiplication onto a common denominator) is therefore the
minimum for the stated scope rather than an extension of it. It takes the **LCM**
over distinct bases, not the product of the summands' denominators: L'Hôpital
needs one round per order of vanishing, so a denominator inflated from `x^5` to
`x^15` would need three times the rounds and hit the termination cap on an
ordinary expansion. Nothing is cancelled and nothing is factorised — rational
normal form stays out of scope.

The termination cap is 24, and is a runaway guard rather than a sanity limit:
the fourth derivative of `sin(x)/x` sits over `x^5` and legitimately needs five
applications, so a tight cap would reject ordinary work.

## What is refused, and why refusing is the feature

A guessed limit compiles into a numerical model and is never seen again, so each
case names what went wrong and, where there is one, the repair: a pole, a domain
error (naming the call), a call whose argument diverges (`sin(1/x)` at 0 — a
different fact from a domain error, and conflating them misdescribes both), a
`0 * infinity` product not written as a quotient, a point mentioning the limit
variable, and an unresolved L'Hôpital.

One-sided limits are deferred **entirely** rather than shipped inert: a
parameter that is validated but changes no answer reads as a bug. The recorded
surface `@limit[x = a..+]` was checked and **does not parse** — the range tail is
`'..' <expr>`, so a bare direction marker is not expressible; when a case
arrives, the spelling is a named enum slot (`from = above|below`), which is
`@text[mode = ...]`'s machinery and costs no grammar.

## `@series` is defined so that it never changes again

Each coefficient is the **limit** of the corresponding derivative at the point —
the textbook definition taken literally rather than an implementation detail.
Whatever `@limit` later learns, `@series` inherits with no edit. Terms ascend in
degree, `k!` stays an explicit divisor, and the sum is deliberately not
simplified as a whole (`sortCanonically` would shuffle a truncated series out of
degree order, and being read by eye is its job). Zero coefficients are dropped,
which is load-bearing rather than cosmetic — see t455 below.

Two rendering rules were found by inspection rather than by test: the shift is
**built** rather than simplified, because `simplify` sorts `x - p` into `-p + x`;
and a coefficient that is itself a `Mul` is **flattened** into the summand's
factor list, because `negativeSummand` only sees a leading numeric factor and a
nested product rendered the sum as `... + -sin(p) * ...`.

## Files changed

- **BUCHAR:** `symbolic_term.{hpp,cpp}` — `foldBuiltinCall` (with the `Fold`
  three-outcome enum), `Hazard`/`scanHazards`, `asQuotient`,
  `denominatorPower`, `limitAt`, `taylorSeries`, and the `Call` branch of
  `simplify`; `symbolic_ops.cpp` (the `@limit` row); `symbolic_pass.cpp`
  (`readCountLiteral` generalised out of `readColonCount`,
  `readPositionalParams`, `namedParamValue`, the shared `@limit`/`@series`
  evaluator branch).
- **Tests:** t533 `_limit_direct`, t534 `_limit_indeterminate`, t535
  `_limit_errors`, t536 `_series_taylor`, t537 `_series_errors` (all new).
  **One existing golden moved, as predicted:** t455 lost exactly its `@series`
  block and acquired nothing — which is the measurement that zero-coefficient
  dropping works, since t455 expands about an `x` that is declared nowhere and an
  undropped `0 * (x - p)` would have been reported as an unknown identifier.
- **Docs:** language contract (two operator-table rows, open-items entry), AI
  guide (the `@limit`/`@series` section replacing two "parse + shape-check only"
  blocks), `todo.md` → here.

## Generated files regenerated

**None, and none were required.** No new translation unit, so no `manifest.json`
record and no `cmake/buchar_init.cmake` change — `bucle gen`/`submit` were
therefore not run. No grammar, AST, lexer terminal, lowering op, BIR or runtime
change, so no token renumbering and the `id=NNNN` error goldens are untouched. No
new semantic pass, so neither the `buchar_control_panel.cpp` pass-plan hand-sync
nor the `json_hooks.hpp` hook-declaration hand-sync applied.

## Validated

Both release presets built clean (dev and stable), no warnings. BUCHAR compile
harness **518/518 in both modes** (`--strategy parity`), frontend 2/2; every new
golden written through `test.py update --case`, which gates on parity, so none
was accepted without dynamic/hardcoded agreement (P6). The documented AI-guide
examples were executed and produce exactly the output they claim.
`tests/docs/validate_agent_docs.py` green. PASCALLI and BUBAS were not run and
did not need to be: nothing outside `languages/buchar/` changed.

## Remaining risk

`simplifyMul`'s `0 * infinity` annihilation is **worked around, not fixed** —
`@limit` detects the form before `simplify` is ever called, but the shared
algebra still returns `0` for `@simplify(@substitute[x = 0.](sin(x)/x))`.
Recorded as 3-2T rather than widened into this phase: that annihilation is on the
hottest path in the engine and a guard there deserves its own measurement. t534
pins the current behaviour, so a future fix will show up as a golden change
rather than a surprise.

Coefficients are doubles, so `1/6` renders as `0.3333333333333333 * x^2 / 2`
whenever L'Hôpital produced it rather than an exact ±1 — correct, and uglier than
the `x^2 / 6` an exact-rational engine would print. Points involving `pi` or `e`
are declined rather than approximated, deliberately: folding them would make
`sin(pi)` into `1.2246467991473532e-16` and defeat every exact test downstream,
including the indeterminate detection itself.

`asQuotient` does not cancel, so an expression already written over a common
denominator is re-multiplied and may need more L'Hôpital rounds than the
mathematics requires; the cap of 24 is comfortable for the orders physical code
uses (`n <= 6`) but is not a proof for arbitrary input. Truncated power-series
arithmetic remains the recorded upgrade if a case ever needs it.
