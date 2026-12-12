<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/3-2L - `@integrate`, and the definite integral over a variable region

**Commit:** `57502c16` (2026-08-03)

Landed as scoped. Three gate questions were resolved before any edit, and a
fourth arrived from the developer mid-roadmap and changed the specification.

**DG-3-H — the numeric fallback. Resolved: refuse, opt in later.** The recorded
objection needed repair before it could be accepted. It said a fallback "would
mean emitting a runtime quadrature call", and for the case it looks like it
covers that is false: `@integrate[x = 0..1](exp(-x^2.))` has numeric bounds and
no free symbols, so compile-time quadrature would fold to a literal double and
emit no runtime call at all. The gate is narrower than it was written — may an
operator silently change the *kind* of answer it returns, from exact to
approximate-with-unstated-error? — and the refusal stands on that reason
instead: `@text` would show a number where the reader expects a formula, and the
approximation error would be invisible at the call site. `method = numeric,
points = n` remains a later, separately gated phase.

**Ownership: a new `symbolic_integral.{cpp,hpp}`.** Integration is a search over
a rule table that can come back empty; `differentiate`, `limitAt` and
`taylorSeries` are structural recursions that always answer. One unit per
question, as `poly` decides / `rewrite` spells / `match` recognises. This made
3-2L the only phase in 3-2 that touches a generated product — `buchar_init.cmake`
is generated from `manifest.json`, so three manifest records, `gen`, `submit`
and a reconfigure were required despite the phase being otherwise pure semantics.

**The matcher was not the second customer, and that prediction is now 0-for-2.**
`todo.md` justified the phase ordering with "the rule table is the matcher's
second customer". It is not. `matchTerm` binds a pattern variable to any subterm
and supports **no side conditions**, so `exp(A*x + B)` cannot express its own
precondition (`A`, `B` free of `x`), and `Add`/`Mul` matching is first-fit with
no backtracking. Reading the coefficients out of `toPoly()` answers the question
exactly. This is 3-2I's finding repeating verbatim — two problems that look
alike and are not — and the prediction that the matcher would be built once and
used twice has now failed for both of its predicted customers.

**The bounds surface was challenged and survived, with a corrected rationale.**
Asked mid-roadmap whether bounds should move from `..` to `from =`/`to =`,
because a multidimensional bound can be a function of the integrand's variables.
Settled with a parse probe rather than by argument. `..` already takes arbitrary
expressions on both sides, so `from`/`to` buys nothing, and it loses twice:
added as *named* slots, `named()` hardcodes `repeatable = false`, so there is one
`from` and one `to` per call and multidimensional integration becomes
unexpressible with no syntax left to say which variable a bound belongs to; and
*not* added as named slots, `from` and `to` fall to the positional slot, which
accepts any key and (via `NoneOrEq`) the `=` binder — so
`@integrate[x, from = 1., to = 2.](e)` parses, passes shape validation, and is
read as **three integration variables**. A silent misreading is the worse of the
two failures.

**The same question withdrew a restriction the roadmap had recorded.** A bound
that is a function of another integration variable was written up as out of
scope, on the reasoning that bounds are read in the site's `env` where the other
variable is a captured constant. That reasoning was wrong: `termFromAst` falls
through to `makeSym(name)` for any unresolved identifier, so `x` inside `y`'s
bound becomes the *same free Sym* the integrand carries, and the term algebra
needs no help. `@integrate[y = 0. .. x, x = 0. .. 1.](x + y)` is `0.5`, the
integral over the triangle, and it cost a rule rather than a mechanism: a bound
may mention a variable integrated **later**, never one integrated **earlier**,
because the variables are applied left to right (innermost first) and an earlier
one is already gone. t544 pins both orderings, and they give different answers —
which is the check that the convention is honoured rather than coincidentally
agreed with.

**Every answer is verified by differentiation.** The antiderivative is
differentiated and compared against the integrand in canonical form, the
discipline `factorForm` already applies when it verifies by re-multiplication.
Nearly free, and it converts a rule-table slip into a decline rather than a
wrong formula compiled into a numerical model. The stated price is false
*negatives* where `canonicalForm` cannot prove a correct antiderivative equal;
none were observed in the accepted cases, but a decline therefore does not
always mean "unsupported".

**Definite = indefinite + `limitAt`, never `substituteSymbols`.** 3-2J's lesson
applied rather than relearned, and it paid immediately: the definite integral of
`1/x` over `0..1` declines with "`ln` is evaluated outside its domain there",
inherited whole from `@limit` with nothing here knowing about it. It also costs
nothing in the ordinary case, because `limitAt` returns `simplify(substituted)`
outright when nothing hazardous is present.

**Four findings worth carrying.**

- **Which arm answers is observable, and harmlessly so.** `(2*x + 1)^3` is taken
  by the polynomial arm, not the linear-base power arm, because the polynomial
  view can expand the base — so it returns `2x^4 + 4x^3 + 3x^2 + x` rather than
  `(2x+1)^4/8`, which differs by the constant `1/8`. Both are antiderivatives.
  The operator returns *an* antiderivative, not a distinguished one, and the
  verification net checks the only property that is actually true of it.
- **`simplify` leaves `(-1) * (a + b)` standing, and by-parts produces exactly
  that.** The raw chain rendered `-(-2 * cos(x) - 2 * sin(x) * x)`. Integration
  by parts *produces* an alternating sum, so the unit distributes the negation
  itself — an operator whose output shape is its product imposes that shape,
  the rule `@collect` and `@series` already follow.
- **The signature table cannot express "a range, or nothing at all".**
  `RangeRule::Allowed` with `BinderRule::NoneOrEq` also admits
  `@integrate[x = a]`, which names a bound without saying which end it is. The
  evaluator is the only place left to refuse it, and t545 pins it.
- **A definite integral landing on a whole number materialises as an `int`.**
  The integral of `2*x` over `0..3` is `9` and will not initialise a `float`.
  This is the engine's general numeric-materialisation rule (`@simplify(2.*3.)`
  behaves identically), not anything integration does, and t544 pins both forms
  rather than dodging it.

**Files changed** — new `languages/buchar/sem/src/symbolic_integral.cpp` and
`sem/include/bucle/langs/buchar/symbolic/symbolic_integral.hpp`;
`languages/buchar/manifest.json` (3 records); `sem/src/symbolic_pass.cpp`
(evaluator arm, `ParamBinding` grows `isRange`/`upper`);
`sem/src/symbolic_ops.cpp` (row summary); tests t543/t544/t545 new, t455 and
t460 repaired; `language_contract.md` §7 + open items, `language_ai_guide.md`,
`todo.md`, `done.md`.

**Generated files regenerated** — `bucle gen --language buchar` +
`submit --what all` (59 files), for `buchar_init.cmake` alone; no other product
changed. Idempotence and Dev/Stable equivalence verified.

**Validated** — BUCHAR compile 526/526 both modes; BUCHAR frontend, BUBAS
compile and PASCALLI compile green; both release presets rebuilt clean with no
warnings; regeneration idempotent (2 cycles) and Dev/Stable equivalent.

**Remaining risk** — the verification net can decline a correct antiderivative
whose derivative `canonicalForm` cannot prove equal to the integrand; the safe
direction, but it means a decline is not proof of unsupportedness. Integration
by parts is guarded by a depth counter derived from the polynomial degree, which
is belt-and-braces rather than load-bearing today and would become load-bearing
if a future rule broke the degree argument. `ln(u)` carries no absolute value,
so an antiderivative crossing a zero of `u` is valid only on one side.
