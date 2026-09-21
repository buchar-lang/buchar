<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/3-2X - `@solve`: the equation solver

**Commit:** `e50e7dbc` (2026-08-06)

The operator that turns an assembled model into emitted code. With 3-2V(a)'s
Jacobian already available, `@solve` closes the loop: the tangent solve of a
Newton step, evaluated symbolically once at compile time, is a closed-form update
with no runtime linear solver, no pivoting and no allocation in the inner loop.
Absorbs 3-2V(b), whose listing half could not be specified without first deciding
what `@solve` returns and what it can solve.

**Scoped against a question that turned out to have a measured answer.** The
entry asked whether 3-2W (symbolic expressions as call arguments) was a
prerequisite. It is not, and this was checked rather than argued: every route by
which a system or an unknown-listing reaches the operator avoids the restriction
— the operand root is already `Position::Reference`, a named slot takes an
applied call, a literal, or a formal bound at instantiation, and the zero-formal
declaration that would have forced the question **does not parse**, since an
`expr` declaration requires at least one formal. The one case 3-2W would unblock
is the one t554 section 6 already records as *wrong on the merits*: a bare
reference leaves formals free under their declared names. t568 section 2 carries
the evidence as an executable case. 3-2W stays with 3-3 `derive`.

**DG-3-S, resolved at scoping.** (a) Tiers: linear systems, univariate degree 1
and 2, and isolation by inversion — degree 3 and 4 excluded on the purpose
criterion rather than on difficulty, since Cardano's form is numerically worse
than the iteration it would replace. (b) The result shape is DG-3-Q's law with
the solution branches where `@d` has its operand,
`shape(result) = shape(branches) (x) shape(wrt)`, both degeneracies dropping
their level; the rejected alternative — returning `x == value` rules — lost on
cost rather than on merit, because a rule needs a term kind and 3-2U records
what one costs. (c) The zero test is 3-2F's, consumed rather than rebuilt.
(d) Every answer is verified by substitution.

**Two recorded plans were wrong on contact, and both corrections generalise.**

*DG-3-K's precedent does not apply to the parameter half.* 3-2V(b) advised
weighing the move of the awkward parameter to operand position first, as
`@replace` and `@part` had to. That precedent is about **patterns and integers**,
which cannot be identifier terminals; a listing of unknowns is denoted by a NAME,
which is exactly what a parameter key already is. The real obstacle was `@d`'s —
two opposite evaluation times — so the row grew `named("wrt", ...)` beside its
positional slot and reused `isUnboundFormal` -> `Eval::Deferred` verbatim.
`@solve[V(x, y)](...)` was confirmed not to parse, so relaxing the positional
slot was never available anyway.

*Bareiss lost to Cramer's rule.* Fraction-free elimination keeps entries
polynomial only if the engine divides polynomials exactly, and `simplify()`
deliberately cannot — polynomial GCD is `@factor`'s territory, and 3-2S records
that even `@together` stops short of it. An uncancelled Bareiss quotient is a
**worse** expression than the cofactor sum it was meant to improve on. At the
size this operator exists for, n! is 2 to 24 terms. Structural pivoting became
moot with the algorithm that needed it.

**`==` never becomes a term, and that decision paid for itself twice.** An
equation is dissolved into `lhs - rhs` at the syntactic surface, the way
`readRewriteRule` reads `@replace`'s rules. It reaches one level into a written
listing literal and no further, which buys a stated boundary in both directions:
a system a `@table` **built** is necessarily residual-form, and an equation
cannot be **named**, because a declaration body is read as a term. The old
*"operator '==' has no symbolic meaning"* diagnostic was repointed for the same
reason — `==` now has a meaning somewhere, so a reader needs to be told where it
ends rather than that the operator is meaningless.

**One diagnostic diverges from precedent, deliberately.** `@substitute` and
`@collect` settled on "a name that binds nothing does nothing" (DG-3-E3). For
`@solve` that rule is a silent wrong answer: an unknown absent from the system
has no solution, so answering at all would be inventing one. It is a positioned
error, and it is also what catches `@solve[V](E)` written by someone who meant
the listing — the message names that repair.

**Three defects in shared algebra, all found by verification rather than by
reading.**

- **`canonicalForm` was not idempotent, and that was a WRONG answer rather than a
  conservative one.** An atom can *dissolve*: a monomial holding `sqrt(u)` at
  exponent 2 is opaque to the polynomial view, but `fromPoly` ends with
  `simplify()`, which folds it — so the term coming out contains a polynomial the
  map going in did not. Measured on the general quadratic, where `@canonical`
  returned a standing expression and answered `0` when fed its own output. Since
  the documented contract is that equal expressions share a `canonicalKey`, one
  pass had been silently breaking it for every expression containing a radical.
  Fixed by a bounded fixed point. **No golden moved.**
- **`simplify` now folds `sqrt(u)^(2k)` to `u^k`**, which is not a new domain
  assumption: `sqrt(u)` is `u^(1/2)` and `(b^p)^q -> b^(p*q)` was already
  licensed — it never fired because `sqrt` is spelled as a Call rather than a
  Pow. Restricted to even integer exponents so no shape a reader wrote on purpose
  can change.
- **The zero test needs a common denominator first.** Cramer's rule answers
  `(p*d - b*q) / D`, and the residual it is checked against carries a summand
  with no `D` in it; the polynomial view files `D^-1` as an opaque atom, so that
  summand can never meet the ones that do. `togetherForm`, then `numeratorOf`,
  then the zero test — all three already existed (3-2S).

**Slice 3: isolation, and the builtins it needed.** An unknown is isolated by
peeling invertible layers and handing what is uncovered back to the polynomial
path rather than solving it a second time, because recognising `a*u + b` in two
places would be two copies that drift. Peeling requires **exactly one**
occurrence, inverts only **injective** calls (`abs`, `floor`, `ceil`, `round` and
`trunc` are permanently absent: answering `abs(x) == 3.` with one of two
solutions is the invented answer this operator exists not to give), and inverts
**odd** powers only, since an even one belongs to the polynomial path that
answers it with both roots. Polynomial is tried first, and that order is
load-bearing: reversed, a quadratic would be peeled to one root and the second
silently lost. The limitation is **principal branch only**, recorded in the
contract rather than left to be discovered.

**The builtin cost estimate was wrong in both directions, and the miss is worth
carrying forward.** `json_hooks.cpp` needed no edit as predicted —
`mathFnsRequiringDimensionless` already listed `asin`, `acos`, `atan` and
`atan2`, so the dimension rule had anticipated a vocabulary that was never added.
But **three core sites** that neither the estimate nor the 3-2H record mentions
did: `src/compiler/sem/helpers.cpp` (string to `BuiltinKind`),
`src/compiler/sem/ops/sem_ops.cpp` (the reverse), and
`src/compiler/lowering/ops/lower_ops.cpp` (the emission arm). The two JSON tables
plus the enum are **not** sufficient, and the failure mode is quiet in the worst
way: the name parses, `resolvedCall` stays empty, and the compiler reports
*"'asin' is not callable"*, which reads like a scoping problem rather than an
incomplete table. **Anyone adding a builtin should grep an existing one (`Expm1`
is the cleanest probe) across `src/`, `include/` and `languages/` first, and use
the hit list as the checklist.**

**Two further shared-algebra changes, both forced by verification.** The
inverse-composition identities went in **one direction only** — `sin(asin(u))` is
`u` wherever `asin` is defined, while `asin(sin(u))` is `u` folded into the
principal interval and is therefore absent and stays absent — without which a
correct solution to `sin(2*x + 1) = c` failed its own check. And a **numeric**
residual is now judged against a scale-relative tolerance rather than exact zero:
`@solve[x](tan(x) - 1.)` answers `atan(1.)`, `simplify` folds it to a double, and
`tan(0.7853981633974483) - 1` is `-1.1e-16` — the correct answer failing its own
check, which no care in the solver can prevent, because a bit-exact round trip
through libm is not a property floating point has. A residual that is still
**symbolic** must be structurally zero exactly as before, which confines the
slack to the one case that cannot avoid it.

`VarPoly` and `asVarPoly` were promoted from `symbolic_integral`'s anonymous
namespace into `symbolic_poly` when `@solve` became their second customer.

**Files changed:** new `languages/buchar/sem/src/symbolic_solve.cpp` and
`languages/buchar/sem/include/bucle/langs/buchar/symbolic/symbolic_solve.hpp`;
`symbolic_pass.cpp`, `symbolic_ops.cpp`, `symbolic_term.cpp`,
`symbolic_poly.{hpp,cpp}`, `symbolic_integral.cpp`;
`include/bucle/compiler/sem/builtin.hpp`, `src/compiler/sem/helpers.cpp`,
`src/compiler/sem/ops/sem_ops.cpp`, `src/compiler/lowering/ops/lower_ops.cpp`;
`languages/buchar/manifest.json`, `languages/buchar/sem/buchar_sem.json`,
`languages/buchar/lowering/buchar_lower.json`;
`docs/languages/buchar/language_contract.md`,
`docs/languages/buchar/overview/language_ai_guide.md`,
`docs/languages/buchar/runtime/builtin_procedures_and_functions.md`,
`docs/todo.md`; tests t567-t572 new, t455 and t460 repointed at `@latex` (four
deferred rows remain: `@latex`, `@eval`, `@units`, `@dimension`).

**Generated files regenerated:** `cmake/buchar_init.cmake`,
`sem/src/package.cpp`, `lowering/src/package.cpp` and
`lowering/src/lowering_engine.cpp`, via `bucle gen --language buchar`,
`bucle submit --language buchar --what all` and a reconfigure of both presets.
The new translation unit needs three manifest records; the builtins move the
package and engine products.

**Validated:** BUCHAR compile 553/553 under `--strategy parity`, BUCHAR frontend
2/2, PASCALLI compile 91/91 and frontend 35/35, BUBAS compile 15/15 — the last
three re-run *after* the core `BuiltinKind` edits, since those files are shared.
`test.py idempotence --language buchar` OK with Dev/Stable equivalence across all
61 indexed files. Both release presets configure and build with no new warnings,
and the stable binary reproduces the dev binary's output. Every example added to
the contract and the AI guide was executed against both binaries.
`tests/docs/validate_agent_docs.py` OK.

**Remaining risk:** the numeric tolerance is the only floating-point slack in the
engine, and a wrong root whose residual falls under `1e-12 * scale` would pass
verification — implausible for a well-scaled equation, whose wrong roots leave an
O(1) residual, but a weaker guarantee than the exact test everywhere else.
Isolation returns the principal branch only, so a model whose parameter belongs
on another branch gets a silently wrong answer. `canonicalForm`'s fixed point is
bounded at four rounds; an expression needing more would be left less canonical
than it could be, which degrades the normalisation rather than the meaning — the
same failure mode `toPoly`'s budgets already have. The pre-existing non-ASCII
character in `@d`'s operator summary in `symbolic_ops.cpp` was left untouched.
Unrelated and not fixed: the AI guide's "Numeric and mathematical" block spells
nine declarations `let x = ...`, which does not parse, since BUCHAR requires
`let x: T =` or `let x :=`. The line added by this phase uses the correct form;
the other nine were left alone as out-of-scope prose cleanup.
