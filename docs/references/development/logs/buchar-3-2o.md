<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/3-2O - `@dimcheck`: dimensional checking of a `derive` body

**Commit:** `e31fec6e` (2026-08-11)

A `derive` is now checked for dimensional consistency where it is *written*,
under a basis of its own formals — no unit system, no `using SYSTEM:`, no
concrete dimension. `@dimcheck[p = U/x](Legendre);` proves the recipe the
repository already ships in t603, and `p / x - U` instead of `p * x - U` is
rejected with the residual `1 / dim(x)^2`, which names how far off the two sides
are rather than merely announcing that they differ.

**The phase was re-scoped before implementation, and that is what made it
shippable.** It previously owned `@dimension`/`@units` and inherited their block
on generic `quantity`. Those two need a `ResultDomain::TypeExpression`
materialisation and therefore a type to materialise into; a *checker*
materialises nothing. Splitting them out to 3-2Y unblocked this half entirely,
and the generic-`quantity` phase was then withdrawn altogether — its motivating
case is this operator's, at a fraction of the cost.

**The inherited specification could not have shipped.** It gave every parameter a
fresh *independent* formal symbol and compared maps for equality, which rejects
t603's own recipe: `p * x - U` requires `dim(p) + dim(x) == dim(U)`, and among
three independent generators that does not hold. The missing ingredient is not a
bigger engine — it is that *the relations among a recipe's formals are
information its body does not contain*. They are physics the author knows. The
bracket is where they are stated, and everything else is collected
automatically: every formal and every body-bound `expr` name becomes a
generator, every binding a definition, every additive site a requirement.

**Representation.** A dimension is a vector of rational exponents over a basis of
names — the free abelian group those names generate, which is what every static
units system uses and what BUCHAR's own `DimVector` already was. Only the basis
differs: base-dimension names at a materialization site, a recipe's formals here.
Axioms present the group and checking is membership in the quotient: build the
rows, keep them in reduced row-echelon form over exact `Rational`, reduce each
requirement, test for zero. No unification — *inferring* a signature is abelian
group unification (Kennedy's F#), and being given the axioms means only the
checking direction is ever solved.

**Why not the CAS.** `Term::number` is `double` and dimension exponents must be
exact; `@simplify` ranks by evaluation cost rather than canonical form, so it is
not an equality oracle; and identity-by-rewriting is rewrite-set-dependent where
membership-by-elimination is decidable with a certificate. The *surface* stays
algebraic — the author writes `p = U/x` as an ordinary expression and the VM
parses it into a `Term` — and only the interpretation changes.

**Three measurements contradicted the specification and are recorded because each
was a claim about behaviour, not a guess.**

- *A post-hoc check over the produced terms is impossible.* Binding the formals
  to fresh symbols and reading dimensions off `runDerive`'s output collapses the
  motivating case: `differentiate`'s `onSym` returns 0 for every symbol but the
  variable, so `expr conj = @d[wrt = x](U);` folds to 0 at definition time. The
  check had to be an abstract interpretation over the body's AST.
- *The rewrite walk does not descend into a `derive` body.* `insideDeriveDecl`
  guards only bare-reference expansion; `bindsFormals` skips the `BODY` field
  outright, and must — inside a body the enclosing declaration is the `expr`
  binding, whose `FORMALS` is null, so `@d[wrt = x](U)` would not defer and would
  overwrite the recipe with `0` permanently. The in-body form is therefore run by
  a dedicated item-level pass that looks at top-level body items only and
  evaluates one only when the signature table calls it `Effect`-domain and
  `StatementOnly`.
- *The in-body form needs a grammar rule.* `<derive_body>` was a list of
  `<expr_decl> ';'`, so `@dimcheck(...)` there did not parse. `<derive_body_item>`
  now has two alternatives with disjoint `FIRST` sets (`{ 'expr' }`, `{ '@' }`),
  both disjoint from `FOLLOW = { '::' }`, so it stays LL(1) and both alternatives
  leave one node on the stack — `<derive_body>`'s action blocks did not move. No
  lexer terminal is added, so the `id=NNNN` error goldens are untouched.

A fourth defect was found by t615 and is the reason that case exists: call
arguments hang off `VALUE`, not `ITEM`, and reading the wrong field is silent —
it yields no arguments, the callee's formals stay unbound, and a nested recipe is
then checked against its own formal names, which surfaces as a dimensional error
in the callee that the caller cannot explain.

`@select` is checked on **every** branch and on no condition: at definition time
the selector formal has no value, and proving all branches is strictly stronger
than what any one call site would show. An operator with no dimension rule
declines rather than passing, because silence in a checker is a false OK.

With no bracket the operator reports instead of rejecting. That is not leniency:
a body's implied relations are a homogeneous system, which always admits the zero
solution, so nothing there could honestly be called a failure. What it can do is
name the relations the body requires, in the spelling the author pastes back.

## Files changed

- `languages/buchar/sem/include/bucle/langs/buchar/symbolic/symbolic_dim.hpp`,
  `languages/buchar/sem/src/symbolic_dim.cpp` (new): the dimension algebra and
  `DimRelations`, extracted from `json_hooks.cpp` so the concrete and formal
  bases share one implementation, plus the dimensionless-argument builtin set.
- `languages/buchar/sem/src/json_hooks.cpp`: uses the extracted helpers.
- `languages/buchar/sem/src/symbolic_ops.cpp`: the `dimcheck` row.
- `languages/buchar/sem/src/symbolic_pass.cpp`: the dimension interpreter
  (`dimOfAst`/`dimOfSymbolic`/`dimOfBody`), `evaluateDimCheck`, the dispatch arm,
  `runDeriveBodyEffects`, and `runDerive`'s defensive skip of an effect item.
- `languages/buchar/grammar/modules/buchar_declarations.bgsyn`:
  `<derive_body_item>`.
- `languages/buchar/manifest.json`: three records for the new translation unit.
- `tests/buchar/cases/compile/t609`–`t615`.
- `docs/references/phases/buchar-3-2.md`, `docs/references/phases/buchar-3-3.md`,
  `docs/visions.md`, `docs/todo.md`.

## Generated files regenerated

- `bucle gen --language buchar` + `bucle submit --language buchar --what all`
  (66 files): the parser rules for the new grammar alternative and
  `languages/buchar/cmake/buchar_init.cmake` for the new translation unit.
- `docs/references/development/phase_index.md`.
- `out/generated/languages/pascalli/` was regenerated in this worktree — it
  predated the PASCALLI/L12 merge and was failing 7 cases before any change here.
  Not submitted; no PASCALLI source is touched.

## Validated

- `cmake --preset "clang-cl-release (buchar/dev)"` + build: clean.
- BUCHAR compile **parity** (dynamic == hardcoded): **596 passed, 0 failed**.
- BUCHAR frontend 2/2, PASCALLI frontend 36/36, PASCALLI compile 99/99,
  BUBAS frontend 15/15, BUBAS compile 15/15 — all hardcoded.
- `test.py idempotence --language buchar`: idempotent, and Dev/Stable equivalent
  across all 66 indexed files.

## Remaining risk

- **Operator coverage is a subset.** `@numerator`/`@denominator`, `@product`,
  `@table`, `@series`, `@limit`, `@together` inside a checked body and the
  persistence operators have no dimension rule and decline the check with a
  positioned message. That is the designed failure mode, not a silent pass, but a
  body using one cannot be checked yet.
- **A nested requirement is reported in the callee's body**, at the line where it
  arises, even when the cause is the *caller's* axiom set. Correct and
  positioned, but it does not yet name the inlining chain that led there.
- **`@part` and subscripting into a listing** are answered only when every
  element agrees dimensionally; otherwise the check declines. A gradient with
  mixed dimensions is therefore not checkable through an index.
- The concrete-basis mode (`@dimcheck[x = length]`) is out of scope by
  construction: `collect_decls` runs after `symbolic-eliminate`, so
  `sem.dimVectors` is empty at this stage.
