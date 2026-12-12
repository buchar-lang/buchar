<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/3-2I - the pattern matcher, `@replace`, and the functional identities

**Commit:** `530bdaa8` (2026-08-02)

Objective (5), and the half of objective (1) that 3-2F left standing. Two
deliverables that the plan expected to share one mechanism and, on contact, did
not — which turned out to be the phase's main finding.

## The recorded surface did not parse, and the correction is the design

The refinement proposed `@replace[sin(A) = A, search = A](expr)` and called the
grammar cost zero, on the ground that `ParamSlot` already carries repeatable
`RequireEq` slots. It does — but a parameter *key* is a single identifier
terminal (`<sym_param> = $ : { … SETA key_name $ … }`, whose own comment says
"the key is always a plain name, so it is captured as a scalar string rather
than an `IdentifierASTNode`"). `sin(A)` is an identifier followed by `(`, so
there is no production for it. What the repeatable `RequireEq` slot actually
expresses is a pattern *keyed by a symbol*, which is precisely `@substitute` and
precisely what a pattern is not. The conclusion survived; the spelling did not.

## DG-3-K — resolved as option A, rules as operands

`@replace[A, B](expr, sin(A) == A, cos(A + B) == 1. - (A + B)^2.)`. Three facts
already in the tree make this free: `==` is the lowest-precedence expression
operator, so a whole rule is one `<expr>`; `<expr_sequence>` already accepts the
comma-separated operand list; and `@solve[x, y](e1, e2)` already establishes
"unknowns in the brackets, equations in the operands", down to the `1..64`
operand range. The slot is `positional(RequireNone, required = false,
repeatable = true)` — `@solve`'s slot verbatim — so **`named()` was never
touched**, and the one mechanical change the refinement predicted turned out to
be unnecessary rather than merely deferred. Rejected: repeated named `rule =`
parameters (needs the `named()` relaxation and repeats the key at every call
site), and a `.bgsyn` edit for expression-valued keys (the cost the `a_` sigil
was rejected to avoid).

The price is one documented irregularity: `@replace` is the only operator whose
operand list is not uniform — operand 1 is the subject, operands 2..n are rules.

## DG-3-L — resolved as option B, the identity lives in the decision layer

`sin(u)^2 + cos(u)^2 → 1` is applied by `canonicalForm`, so `@canonical` and
`@expand` inherit it along with `@simplify`'s expanded and Horner candidates.
The argument is that `@canonical` is documented as the equality test, and an
equality test that cannot decide this identity is *wrong* about a class of
expressions rather than conservative about them. Measured golden churn before
committing to it: none — no active case contained `sin^2 + cos^2`, the only
trigonometric square in the suite being `(sin(t) + 2)^2` in t498.

Implemented against symbolic_poly's monomial map: erase `R*sin(u)^2` and
`R*cos(u)^2` when they share a remainder *and* a coefficient, add `R`. Applied
at the `toPoly` public entry rather than inside the recursion, so every consumer
of the polynomial view — `canonicalForm`, `@collect`, `@coefficient`, the 3-2H
Horner candidate — gives the same answer, while the internal product and power
paths do not pay for it at every step. Each reduction removes two monomials and
adds at most one, so the map strictly shrinks and the fixed-point loop
terminates; that is also why `@simplify` stays idempotent, which t513 pins.

## The finding: "built once, used twice" was wrong, and wrong in a useful way

The refinement justified the matcher by saying `@replace` and the identity table
would share it. They do not, and the same paragraph explains why without noticing
it: recognising `sin(u)^2` and `cos(u)^2` among the summands of a larger sum is
AC-matching, which that paragraph rules out of scope. So the matcher *could not*
have implemented the identity — `a*sin(x)^2 + a*cos(x)^2 + b` has three summands
and reduces here only because the map form never has to find siblings. The
matcher has exactly one customer in this phase; the second arrives at 3-2L, as
the sequence table already said. Two problems that look alike and are not.

## What the matcher refuses, and why it is a limit rather than a first cut

`Add` and `Mul` are n-ary and unordered, so matching them in general is
AC-matching, whose failure mode is a compile that does not finish. Instead:
a single first-fit pass, pattern arguments tried **most-constrained-first**
(those containing no pattern variable, then the rest, each group in
canonical-key order), each claiming the first still-unclaimed subject argument it
matches, with exact arity and no backtracking. The ordering heuristic is what
makes a single greedy pass succeed at all — it lets the ground `sin(x)` in
`sin(A) + sin(x)` claim its match before the variable can absorb it.

The limit is observable and is pinned by t531 rather than only described:

```buchar
expr sum3(x, y, z) = x + sin(y) + z;
@replace[A](sum3(x, y, z), sin(A) + z == A)   # unchanged
@replace[A](sum3(x, y, z), x + sin(A) == A)   # y + z
```

Both `sin(y)` and `z` are summands and the rule still declines, because as
written the term is `(x + sin(y)) + z` and the two are not siblings. That is the
same fact from the other side: **matching is syntactic, over the term as
written**, which is what makes `@replace` compose *over* `@simplify` instead of
inside it. A related consequence worth stating once — a flattened n-ary `Add`
never actually reaches `@replace`, because every operand crossing an operator
boundary is materialised back into AST and `astFromTerm` rebuilds binary nodes.

Matching is single-pass and non-repeating (`ReplaceAll`, not `ReplaceRepeated`,
DG-3-E2): rules are tried in written order, the first match wins, and the
instantiated replacement is never descended into. Termination is structural, so
`sin(A) == sin(sin(A))` terminates and no two rules can oscillate however they
are written. Replacements are instantiated with `substituteSymbols`, which is
already simultaneous, rather than with a second substitution mechanism.

## Five diagnostics, on the `readSymbolNames` precedent

The signature table can say "one repeatable bare parameter, one to sixty-four
operands" and no more; everything else is a property of what the operands
contain. An operand after the first that is not a `pattern == replacement` rule;
no rule at all; a **bare pattern variable** as a pattern (it matches the whole
expression at the first node tried, and `@substitute` is the operator for binding
a symbol); a pattern variable in a replacement but in no pattern (nothing would
bind it); a variable named twice (a repeatable slot accepts it by construction).
A rule that merely **matches nothing** is accepted and does nothing — the
DG-3-E3 rule, that whether a shape occurs is a computed property of the operand
rather than a statement of intent.

## Files changed

- **New:** `languages/buchar/sem/include/bucle/langs/buchar/symbolic/symbolic_match.hpp`,
  `languages/buchar/sem/src/symbolic_match.cpp` — `Rule`, `matchTerm`,
  `applyRules`. Policy-free and AST-independent, exactly as `substituteSymbols`
  is: no diagnostics and no operator rules, so the algorithm can be reasoned
  about on its own.
- **BUCHAR:** `symbolic_ops.cpp` (the `@replace` row), `symbolic_pass.cpp`
  (`readPatternVariables`, `readRewriteRule`, the evaluator branch),
  `symbolic_poly.{hpp,cpp}` (`reduceFunctionalIdentities`, applied by `toPoly`),
  `manifest.json` (three records for the new translation unit).
- **Tests:** t529 `_replace_pattern`, t530 `_replace_errors`, t531
  `_replace_no_ac_match`, t532 `_simplify_trig_identity` (all new). **No
  existing golden moved**, which is the measurement DG-3-L was decided on.
- **Docs:** language contract §7 (two operator-table rows, the `@replace`
  section, and the "functional identities are out of reach" paragraph rewritten
  — it named this expression and cited this phase), AI guide (`@replace`
  section, the identity block under `@simplify`), `todo.md` → here.

## Generated files regenerated

`bucle gen --language buchar` + `bucle submit --language buchar --what all`
(59 files promoted): only `cmake/buchar_init.cmake` actually changed, for the new
translation unit. No grammar, AST, lexer terminal, lowering op, BIR change or
runtime change, so no token renumbering and the `id=NNNN` error goldens are
untouched. No new semantic pass, so neither the `buchar_control_panel.cpp`
pass-plan hand-sync nor the `json_hooks.hpp` hook-declaration hand-sync applied.

## Validated

Both release presets reconfigured and rebuilt clean (dev and stable), no
warnings. BUCHAR compile harness **513/513 in both modes** (`--strategy parity`);
all four new goldens written through `test.py update --case`, which gates on
parity, so no golden was accepted without dynamic/hardcoded agreement (P6).
`test.py idempotence --language buchar` green over two cycles with Dev/Stable
equivalence; `tests/docs/validate_agent_docs.py` green. PASCALLI and BUBAS were
not run and did not need to be: nothing outside `languages/buchar/` changed.

## Remaining risk

The no-backtracking first-fit rule for `Add`/`Mul` is permanent, not a first
cut, and it is the piece most likely to be met as a surprise by someone who
expects a CAS; t531 is the mitigation and the documentation says so in both the
contract and the AI guide. `@expand` now inherits a reduction its name does not
advertise — defensible, since the contract already states that `@expand` *is*
the canonical form in this engine, but it is a widening of what `@expand`
returns. Only an exponent of exactly `2` participates in the identity:
`sin(u)^4 + cos(u)^4` is untouched by design, and a future half-angle or
fourth-power rule would have to earn its own place rather than being folded into
this one.
