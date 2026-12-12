<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/3-2G - Reading the expansion: `@expand`, `@collect`, `@coefficient`

**Commit:** `9f16ddee` (2026-07-30)

Three operators, no new algebra: each reads the 3-2F polynomial differently.
Sem-only, and this time **no generated product at all** — no new translation
unit, so no manifest edit, no `bucle gen`, no `submit`.

**`@expand` turned out to be `@canonical`, and the honest move was to say so.**
The phase started by giving `@expand` a weaker, defensible meaning — distribute
products over sums without normalising the insides of a call, so
`@expand((x+y)*sin(a+a))` would keep `sin(a + a)`. It was implemented as a
`PolyOptions::canonicalizeAtoms` flag threaded through the converter, and then
measured:

```
simplify sin(a+a)           = sin(2 * a)
expand   sin(a+a)           = sin(2 * a)     <- flag off, no effect
expand   sin(a+a)-sin(2a)   = 0
```

The flag was **unobservable**. `simplify()` has normalised call arguments since
3-1, and `fromPoly` ends with `simplify()`, so whatever the atom looked like on
the way in, it came out canonical. The whole `PolyOptions` machinery was removed
rather than shipped: a knob that does nothing is worse than a documented
coincidence. `expandedForm` is now one line delegating to `canonicalForm`, and
the header states why the two operators nevertheless stay separate — they will
diverge in their neighbours (`@canonical` is the equality test, `@expand` is the
named inverse of `@factor`, 3-2K), not in themselves.

**`@collect` does not go through `simplify()`, and that is the point.** The
first implementation assembled the groups and normalised the result, which
produced this:

```
@collect[x](a*x^2 + b*x + c)   ->   x^2 * a + b * x + c
```

— `x^2 * a` beside `b * x` in one answer, because `sortCanonically` orders a
product's factors by canonical key and `P(Sx,N2)` sorts before `Sa` while `Sb`
sorts before `Sx`. For an operator whose *output shape is its product*, letting a
general ordering rule decide is wrong. The assembly is now explicit: every group
reads `(coefficient) * x^n`, powers ascend, the constant group reads last, and a
coefficient that is itself a product is spliced rather than nested so the result
stays a flat `Mul`. Determinism is unaffected — the group order is the `Monomial`
order, which is content-determined (rule P6).

```
@collect[x](a*x + b*x + c)              ->  (a + b) * x + c
@collect[x](a*x^2 + b*x + c)            ->  b * x + a * x^2 + c
@collect[x, y](a*x*y + b*x*y + a*x + c) ->  a * x + (a + b) * x * y + c
```

The grouped coefficient stays a sum — it is never redistributed — which is what
makes this the precursor of Horner form for 3-2H.

**`@coefficient` needed no new parameter surface.** `[x:n]` is `@d`'s
`BinderRule::NoneOrColon`, so the row is a table entry. `readOrder` was
generalised into `readColonCount(p, at, C, op, what, out)` and `readOrder`
became a one-line caller — the `@d` message is byte-identical, so no golden
moved. A symbol absent from a monomial counts as exponent zero, which is what
makes `[x:0]` *select* the terms free of `x` rather than reject everything; an
absent power product yields `0` rather than an error.

**Two checks the generic validator cannot make**, shared by both name-taking
operators in one helper. A `repeatable` slot accepts a key twice by
construction, so the duplicate is caught here; and a name occurring only as a
callee is refused, which is the surviving half of `@substitute`'s rule (DG-3-E3)
— it asks about the name's *kind*, not its presence. A name occurring nowhere is
accepted and matches nothing, for the same reason `@substitute` settled on.

**Files changed** — `symbolic_poly.{hpp,cpp}` (`expandedForm`, `collectBySymbols`,
`coefficientOf`, plus `symbolAtom`/`exponentOf`/`powerFactors` helpers);
`symbolic_ops.cpp` (two new rows, `@expand` summary); `symbolic_pass.cpp`
(dispatch, `readColonCount` generalisation, `readSymbolNames`); tests t509-t512.
Docs: language contract §7 (operator table + new `@expand`/`@collect`/
`@coefficient` section), AI guide, `docs/todo.md`, `docs/done.md`.

**Generated files regenerated** — none, and none required: no new translation
unit, so `manifest.json` and `cmake/buchar_init.cmake` are untouched.

**Validated** — dev and stable presets build clean, no warnings; BUCHAR compile
harness green with no skips and **no pre-existing golden moved**; PASCALLI sem,
BUBAS frontend and BUBAS compile green; `validate_agent_docs.py` green.

**Remaining risk** — `@coefficient` accepts only a non-negative integer power,
matching `@d`. The polynomial stores `double` exponents, so `[x:-1]` (the
coefficient of `1/x`) and `[x:0.5]` are representable but not spellable; the
grammar reads a param value as an expression, so a negative literal is not a
`NumberLiteralASTNode` and would need constant folding this stage does not have.
Relaxing it is a one-line change if a case appears.
