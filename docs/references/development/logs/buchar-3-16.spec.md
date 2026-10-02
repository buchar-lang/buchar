<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/3-16 - one meaning for `^` and `sqrt`, inside and outside `expr`

Specification for BUCHAR/3-16, closed; its record is
[buchar-3-16.md](buchar-3-16.md). Authoring rules:
`docs/references/development/work_tracking_contract.md`.

**Status: open, four gates.** No new syntax, no new lowering op. The phase
repairs the power operator and builtin calls where semantics, the symbolic VM
and two lowering sites disagree about the same expression. Two of the defects
give a wrong number with a correct dimension, so nothing downstream notices.

## What is asked

Square roots and rational powers misbehave once units or `expr` are involved:
`x^(1/2)` inside an `expr` is 1, and an `expr` that calls `sqrt` cannot be
evaluated at all. The phase measures the whole family and fixes it at its
sources.

## Measurement

Stable tree of 2026-10-02 (`llvm-mingw-release-stable`). Each cell below is its
own program: compiled `--emit exe` in **both** modes, run, and the printed value
compared with the exact answer. The operand `v` is `16.` as a `float` or as a
`quantity[meter^2]`. The form is written inline (`v^(1/2)`) or through
`expr g(x) = <form>;` and `g(v)`. Six contexts: straight-line top level, a
top-level `if`, a top-level `for`, a top-level `using SI:`, a `def`, and a
`using SI:` inside a `def`.

**Hardcoded and dynamic agree on all 220 programs**, so the parity gate passes
over every defect below and cannot catch one. All six contexts behave the
same, so the table collapses them.

| Form | float inline | float `expr` | quantity inline | quantity `expr` |
| --- | --- | --- | --- | --- |
| `sqrt(x)` | 4 | refused (D4) | 4 m | refused (D4) |
| `x^(1/2)` | 4 | **1** (D1) | 4 m | **1 m** (D1) |
| `x^(3/2)` | 64 | **16** (D1) | 64 m^3 | **16 m^3** (D1) |
| `x^(-1/2)` | IR fails (D3) | **1** (D1) | **1 m^-1** (D2) | **1 m^-1** (D1) |
| `1. / sqrt(x)` | 0.25 | refused (D4) | 0.25 m^-1 | refused (D4) |
| `abs(x)` | 16 | refused (D4) | 16 m^2 | refused (D4) |
| `x^0.5` | 4 | 4 | refused, by design | refused, by design |
| `x^2` | 256 | 256 | 256 m^4 | 256 m^4 |
| `x^2.` | 256 | 256 | refused, by design | refused, by design |
| `(1/2)*x` | 0, by design | **0** (D5) | 0 m^2, by design | **0 m^2** (D5) |

Further probes, all on the same tree and in both modes:

```buchar
print(2^0.5);                      # IR verification failed            (D3)
let n: int = 3;  let y: float = 2.;
print(y^n);                        # IR verification failed            (D3)
print(y^(-1));  print(y^-1);       # IR verification failed            (D3)
let k: int = 2;
print(k^(1/2));                    # 1 - typed int, truncated          (D7)

expr energy(k, x) = (1/2)*k*x^2;
expr force(k, x)  = @d[x](energy(k, x));
print(@text(energy(k, x)));        # k * x^2 / 2
print(energy(2., 3.));             # 0, where @text and @d mean 9      (D5)
print(force(2., 3.));              # 6

expr g(x)  = x^(3/2);
expr dg(x) = @d[x](g(x));
print(dg(4.));                     # 3 - correct for a float
let a: quantity[meter^2] = 16.;
let q := dg(a);                    # refused: no compile-time type rule (D6)
```

`(1/2)*x` outside an `expr` is 0 by the language's own rule - `/` truncates for
`int` - and is not a defect. `x^0.5` and `x^2.` on a quantity are refused by the
contract, which admits an integer or a `p/q` exponent on a dimensioned base.
Neither changes here.

## The defects

**D1 - an `expr` body's rational exponent is truncated.** Semantics types
`x^(p/q)` with the exact rational. Lowering of the call expands the body in
`lower_symbolic_body_with_subst` (`languages/buchar/lowering/src/lower_ops.cpp`),
whose `^` arm reads `constValue` of the exponent, and that is the folded integer
`p / q`: `3/2` is 1 and `1/2` is 0. A dimension of meter^3 then carries the value
of `x^1`. Silent.

**D2 - core lowering misses a negated rational exponent.** The `^` arm of
`src/compiler/lowering/ops/lower_ops.cpp` recognizes `BinaryOp{"/", int, int}` and
nothing else, so `-(1/2)` falls through to its folded integer, 0. Semantics'
`tryExtractRational` (`languages/buchar/sem/src/json_hooks.cpp`) accepts it, so
the dimension is right and the value is `x^0`. Silent.

**D3 - a mixed `int`/`float` power fails IR verification.** The general path
converts both operands by `fp`, which is whether the RESULT is real:
`fp ? R : sitofp(R)`. A float base with an integer exponent, or an integer base
with a real exponent, hands an `i64` to `bucle_math_pow(double, double)`. Every
`y^n` with a run-time `int` exponent fails. Loud, but it fails in LLVM, which is
an SG1 violation in itself.

**D4 - an `expr` body cannot call a builtin on a formal.** Two sites lack a call
arm. `inferSymbolicBodyType` (json_hooks.cpp) has binary and unary arms only, so
`abs(x)` is uninferable. `lower_symbolic_body_with_subst` has none either, so a
call falls back to generic lowering, which reaches the formal `x` as if it were
a variable and refuses it with *'x' has a type that cannot be given
program-lifetime storage*. `todo.md` already carried the user-`def` half of this
as a constraint: a formal cannot be passed to any call.

**D5 - `/` has two meanings in one `expr` body.** The VM reads `1/2` as the
exact fraction - `@text`, `@d` and `@simplify` all treat it so - while lowering
evaluates the body's formal-free `(1/2)` through the ordinary operator, which
truncates. `energy(2., 3.)` is 0 while its own derivative is 6. The guide's
`@text` and `@snapshot` sections use this exact body.

**D6 - a fractional power the VM materializes is not a rational.**
`astFromTerm` (`languages/buchar/sem/src/symbolic_pass.cpp`) writes an exact
fraction as `p. / q.` with real lexemes, which keeps a factor exact but makes an
exponent unreadable to `tryExtractRational`. So `@d` of `x^(3/2)` evaluates for a
float and is refused for a quantity.

**D7 - an integer base with a fractional exponent is typed `int`.**
`k^(1/2)` with `k: int` truncates sqrt 2 to 1.

## The root cause

Three independent recognizers answer "what is this exponent?":

1. `tryExtractRational` in semantics - the exact rational, used for the
   dimension and by `inferSymbolicBodyType`;
2. the `^` arm in core lowering - `p/q` or a folded integer;
3. the `^` arm in `lower_symbolic_body_with_subst` - a folded integer.

The type comes from the first and the value from the other two, and wherever
they differ the result is a right dimension on a wrong number. D5 is the same
split one level down: the VM and the run-time lowering disagree about `/`.

## Gates

### DG-3-16-A - where the exact exponent lives

The fix is one authority: semantics decides the exponent once per `^` node, and
both lowering sites read the decision.

- **A. A language-neutral `sem::Context` field**, an exact exponent per power
  node (`std::unordered_map<const BaseASTNode*, Rational>`). The BUCHAR hook
  writes it wherever `tryExtractRational` succeeds, for any base type; both
  lowering sites read it before anything else. It is filled inside the semantic
  package, so P2's save/restore is not involved; P1 holds trivially, because the
  same hook runs in both modes. LA1 holds: an exact power exponent assumes
  nothing about BUCHAR.
- **B. Overwrite `constValue` of the exponent node with `Real(p/q)`.** No
  contract change, but an `int`-typed node would carry a real constant, and every
  `constValue` reader would have to tolerate the disagreement.
- **C. Teach core lowering its own rational folding.** No sem change, but it is a
  second copy of `tryExtractRational` - the duplication that caused D1 and D2.

Recommendation: **A**. It is the one option where a fourth recognizer cannot
appear.

### DG-3-16-B - what `/` means inside an `expr` body

- **A. Exact, as the VM already means it.** The expansion lowers a formal-free
  integer quotient as the exact real `p/q`. `energy(2., 3.)` becomes 9, agreeing
  with `@text` and `@d`. `(1/2)` then means different things inside and outside
  `expr`, as the exponent position already does.
- **B. Truncating, as ordinary code means it.** The VM folds an integer quotient
  with truncation. `@text(energy)` becomes `0`, `@d` returns 0, and the guide's
  `(1/2)*k*x^2` examples change meaning.
- **C. Refused.** An integer quotient in an `expr` body is a diagnostic asking
  for `1./2.` or `0.5`. No hidden meaning, but it breaks every existing case and
  guide snippet that writes `(1/2)`.

Recommendation: **A**. An `expr` is the VM's algebra, and the corpus is
written for it.

### DG-3-16-C - which calls an `expr` body may contain

- **A. The math builtins.** Exactly the functions with a dimension rule: the
  `mathFnsRequiringDimensionless` set, the `requireEqual` set (`atan2`, `abs`,
  `min`, `max`), `sqrt`, `norm` and `abs2`. Typing reuses those rules - one rule,
  two sites, as the `BUCHAR-9` constraint demands - and lowering emits the call
  on substituted arguments.
- **B. A plus user `def` calls**, typed against the parameters with the
  actuals' types substituted. Closes the whole `todo.md` constraint, but adds
  overload and `ref` questions that A does not have.
- **C. Any call**, through a general re-typing of the substituted body. The
  largest change, and the one that would make the expansion a second semantic
  pass.

Recommendation: **A**, with B as its own follow-up phase.

### DG-3-16-D - the type of an integer base with a fractional exponent

- **A. `float`.** `k^(1/2)` is 1.41421; an integer exponent keeps `int`.
- **B. Refused**, asking for `float(k)`.

Recommendation: **A**. The exponent is known at compile time, so the type is
decidable, and a truncated root is never what was meant.

## Out of scope

- A float-literal exponent on a quantity (`x^0.5`, `x^2.`): refused by
  contract, unchanged.
- Integer `/` outside an `expr` body.
- Complex exponents (DG-1-3-A).
- User `def` calls in an `expr` body, unless DG-3-16-C takes B.
- The unit-system defects in `todo.md`'s unowned entry (compound `in` units,
  global unit names, the `rebase` inventory, aliased calls).

## Staging

1. **Cases first.** Write the measurement as cases whose goldens hold the exact
   values - one case per defect, each printing every context in one program,
   float and quantity - and run them in campaign mode, so each stage turns a
   known set green.
2. **The authority (D1, D2).** The `sem::Context` field under DG-3-16-A, written
   by the BUCHAR `^` hook; core `^` lowering and `lower_symbolic_body_with_subst`
   read it first. D1 and D2 turn green.
3. **Mixed operands (D3, D7).** Convert each operand by its own type in core
   `^`'s general path; apply DG-3-16-D in the operator typing and in
   `inferSymbolicBodyType`'s numeric join.
4. **Quotients (D5)** under DG-3-16-B.
5. **Calls (D4)** under DG-3-16-C: a call arm in `inferSymbolicBodyType` and in
   `lower_symbolic_body_with_subst`.
6. **Materialization (D6).** `astFromTerm` writes an exponent ratio in the
   contract's `p / q` form, integer lexemes, which the authority of stage 2
   then reads exactly. A factor keeps the `p. / q.` form.
7. **Documents.** The guide's *Dimensions in mathematical functions* section
   gains an `expr` snippet. The `todo.md` constraint on formals in calls is
   rewritten to what remains. Two bullets leave the unowned entry.
   `physics/05_orbital_period`'s claim that `(...)^(1/2)` equals `sqrt` is
   checked to hold for `expr` too.

Core is touched in stages 2 and 3, so `src/compiler/lowering/ops/lower_ops.cpp`
is shared Tier-A logic. Confirm that the generated hardcoded engine and the
dynamic interpreter both reach that one function, as the measured parity
suggests, before relying on a single edit (P3).

## Tests

`tests/buchar/cases/compile/`, numbering from the live high-water mark.

- One case per defect D1-D7, each covering the six contexts with float and
  quantity operands, and asserting the exact printed values from the table
  above.
- `--deep` goldens for one D1 case and one D3 case, so the BIR shows
  `bucle_math_pow` receiving a `double` and the exact exponent constant.
- `expect_error` cases stay as they are for `x^0.5` and `x^2.` on a quantity,
  and gain one for a dimensioned argument to `exp` inside an `expr` body under
  DG-3-16-C, located at the call.
- The existing symbolic goldens (`@text`, `@d`, `@simplify`) must not move,
  except where a stage states why.

Shared lowering is touched, so the complete gate is required:

```powershell
python tests/harness/test.py run buchar compile --strategy parity --build dev
python tests/harness/test.py idempotence --language buchar --build dev
python tests/examples/check_examples.py --build dev
```
