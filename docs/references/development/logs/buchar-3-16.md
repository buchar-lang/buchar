<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/3-16 - one meaning for `^` and `sqrt`, inside and outside `expr`

**Commit:** `8089a105` (2026-10-02)

Specification: [buchar-3-16.spec.md](buchar-3-16.spec.md). Semantics, the
Symbolic VM and two lowering sites each decided what an exponent or a `/`
meant. Two of the seven defects gave a right dimension on a wrong number, and
both modes agreed on all of them, so parity could not see any.

## Resolved gates (maintainer, 2026-10-02)

- **DG-3-16-A to D: option A each.** The exponent goes in a `sem::Context`
  field; `/` in an `expr` body is exact; an `expr` body may call the math
  builtins that have a dimension rule; an `int` base under a fractional
  exponent is `float`.
- **DG-3-15-B reopened.** D6 could not be fixed by materialisation alone:
  `simplifyPow` rounded every exponent to a double, by design, so `x^(1/2)` and
  `x^0.5` were one term after `simplify`. VM exponents are exact now, in
  `simplify` and in `Poly` alike. Rejected: moving D6 to a phase of its own,
  and recovering `p/q` from the double.

The rationale for both is in `design_visions_and_plans.md` (DG-3-16,
DG-3-15-B).

## What was built

- **One authority (D1, D2).** `sem::Context::powerExponent` holds an exact
  `Rational` per power node. The new `hook_buchar_power_exponent` writes it,
  after the integer hooks in `binary_operator_type`, and is now the only caller
  of `tryExtractRational`. The quantity algebra, `inferSymbolicBodyType`, core
  `^` lowering and `lower_symbolic_body_with_subst` read the field first. Core
  keeps its old `p/q`-or-folded-integer reading for any language that records
  no exponent.
- **Mixed operands (D3, D7).** Core `^` converts each operand by its own type,
  not by whether the result is real. The hook types `int ^ (p/q)` as `float`.
- **Quotients (D5).** A formal-free subtree whose `/` is typed `int` is
  expanded structurally, so it divides as reals. The scan follows operator
  operands and admitted-call arguments only.
- **Calls (D4).** `buchar_symbolic_body_builtin` gives the admitted set. Body
  inference types such a call with `buchar_symbolic_builtin_type`, which uses
  the two shared dimension predicates. A broken rule is reported at the `expr`
  call site, with the concrete message. The `norm` and `abs2`/complex hooks
  defer on an `expr_var` argument. The expansion emits the call in f64 under
  the language's Tier-B names, which `impl_buchar_lower_call` now passes in.
- **Materialisation (D6).** `astFromTerm` writes a numeric exponent with integer
  lexemes. `@d`'s power rule, `splitQuotient` and both common-denominator
  routines use exact `Real` exponent arithmetic, and so does `Poly`: a
  `Monomial` maps to `Real`, ordered and compared by value.
- **Runtime.** The expansion calls `bucle_math_pow`, not bare libm `pow`.
- **Parity (P1/P2).** `powerExponent` and `resolvedCall` now survive both
  dynamic hand-offs of the bridge's module facts: `execution.cpp` and the
  interpreter reset. Without them, an imported `expr` could not be inferred
  in dynamic mode for `x^2` on a quantity (a regression this phase would have
  introduced) or for `sqrt`.
- **Cases.** `t1163` to `t1170` cover one defect each, in six contexts, with
  exact goldens. `t1171` and `t1172` have `--deep` goldens. `t1173` covers the
  same exponent across a module. `ai268` and `ai269` back a new snippet in the
  guide's *Dimensions in mathematical functions* section.
- **Goldens moved, as stated.** In `t1107` and `t572`, one line each: an
  exponent `0.3333333333333333` now renders `(1 / 3)`. `t1107`'s comment states
  the new rule.
- **Documents.** In `todo.md`, the formal-in-a-call constraint was rewritten to
  what remains: user `def`s and other builtins. The phase entry left BUCHAR-3,
  and a standing rule on `powerExponent` replaces it. A `min`/`max` dimension
  gap was added to the unowned defects. The BUCHAR-9 constraint now names three
  sites. `physics/05_orbital_period`'s `sqrt` = `^(1/2)` claim was checked and
  holds inside `expr`.

## Findings

- `min` and `max` outside `expr` accept arguments of different dimensions:
  `min(meter, second)` prints `2 [meter]`. This is recorded as unowned. The
  `expr` arm enforces the guide's rule.
- The concrete dimensionless message prints `quantity [quantity[second]]`. The
  `expr` arm reuses that wording unchanged.
- The VM decides exactness by value: `1./3.` is the exact fraction 1/3. So an
  exponent the VM materialises from real literals, such as
  `@simplify(x^(1./3.))`, is admitted on a quantity, while `x^(1./3.)` written
  directly is refused. Integral real exponents already behaved this way.

## Validation

- Dev was regenerated (`bucle gen`, all three languages) and built with no
  warnings. Stable was rebuilt after `bucle submit`, with no warnings. Submit
  changed only `package.cpp` and `passes.cpp`, by the hook step.
- BUCHAR compile parity on Dev, complete: 1249 passed and 0 failed. The new
  and moved cases on Stable: 15 of 15.
- BUCHAR frontend 201/201, PASCALLI compile 264/264, BUBAS frontend 30/30 and
  BUBAS compile 145/145, all parity on Dev.
- `idempotence --language buchar`: 66 indexed files match. `check_examples.py
  --build dev`: 56 of 56. `check_vocabulary_agreement.py` and
  `check_runtime_fragments.py`: OK.
- `render_snippet_docs.py` and `validate_agent_docs.py` pass, and
  `git diff --check` is clean.

## Remaining risk

- `Poly` exponents order by value, so two exponents with equal doubles but
  different exactness combine. The surviving exactness is then that of the
  first one inserted. This is deterministic, and no case exercises it.
- The two `expr` defects that `DOCS/EXAMPLES-2` routed around are fixed, but
  `09_mars_climate_orbiter` was not rewritten to use the direct forms.
