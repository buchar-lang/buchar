<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/3-2H - The numeric-quality rewriter: `@simplify[goal = ...]`

**Commit:** `d126a0b7` (2026-07-31)

The "present" half of 3-2F. `symbolic_poly` decides whether two expressions are
equal; this phase decides which spelling of the answer to emit — and establishes
that the second question has no single right answer, so it takes a parameter.

## DG-3-G — `goal`, resolved as three values with `accuracy` as the default

Two correct spellings of one expression can disagree about which is better, and
a golden already proved it: t507 asserted `@simplify((x + 1.) * (x - 1.))` →
`x^2 - 1`, "two operations instead of three". At `x ≈ ±1` that loses every
significant digit while the factored form does not. Neither answer is wrong, and
the compiler cannot settle it because the answer depends on the caller.

- **The surface cost was zero.** The enum-valued named slot already existed end
  to end for `@text[mode = ...]`: `ParamSlot::identifierEnumValues`, the generic
  "must be 'x' or 'y'" diagnostic, `normalizeEnumParams` (driven by the
  *signature table*, so a new enum parameter on any operator is normalised for
  free), and `enumParamSpelling`. t515 asserts four rejections — bad word, bad
  binder, repeated key, misspelled key — and not one line of validation code was
  written for them.
- **Three values, third named `structure`.** Once both numeric goals
  strength-reduce, nothing else returns an `^`-bearing form: `@canonical` and
  `@expand` expand, and `@text` renders the *un*simplified input. It is
  deliberately not called `readability` — the phase's own purpose statement
  calls readability a distant third, and the value states a fact about shape,
  not a preference about aesthetics. It is exactly the pre-3-2H `@simplify`, so
  it costs nothing and gives dependent code somewhere to stand.
- **Default `accuracy`.** A default must not silently trade away correctness:
  the failure mode it prevents is invisible at the call site, and the one it
  accepts is a bounded, visible extra operation that `[goal = speed]` reclaims.

## The finding that shaped the design: the goal ranks, it does not select

The first sketch had each goal own a rewrite set. That was replaced by one
candidate generator and a per-goal *order*, and the difference is not cosmetic:
an identity now has to earn its place at each site. `sqrt(u) - sqrt(v)` →
`(u - v)/(sqrt(u) + sqrt(v))` is taken when the numerator folds to a constant
and declined when it does not — because the rationalised form of
`sqrt(a) - sqrt(b)` still contains the same cancellation, and the ranking sees
that. No rule anywhere says so; t514 asserts both outcomes from one rule.

The same mechanism makes the accuracy identities goal-independent in the source.
`1 - cos(x)` → `2*sin(x/2)^2` costs an operation, so `speed` declines it and
`accuracy` takes it, without either goal being named in the rule.

## The cost model was wrong, and performing the rewrite is the fix

`operationCount` charged `x^2` one multiply. That is true inside a `derive` body
— that path strength-reduces a constant integer exponent in 0..16 — and false on
the ordinary expression path, where `^` lowers to a `pow()` libm call and
`astFromTerm` emits `^`. So every materialised `@simplify` result was paying for
an instruction sequence nobody emitted. The model is not corrected by raising the
charge but by making its assumption true: both numeric goals strength-reduce, so
what they emit really is multiplication. `structure` keeps `^` and keeps the
call, which is the price of asking for the written shape. `sqrt` also got its
own weight, since it is an instruction on every supported target while
`sin`/`cos`/`exp`/`log` are calls.

## Cancellation risk is measurable, but only comparatively

Absolute risk is not statically knowable — `x^2 - 1` is ruinous at `x ≈ ±1` and
harmless elsewhere — so the metric never scores one expression in isolation. It
ranks two spellings of the *same* expression: sum, over every sign-mixed `Add`,
the largest total degree among its summands. Degree is exactly how much
amplification precedes the subtraction, which is what separates annihilating two
cubes of a shared variable from subtracting a constant from a variable. It ranks
all four motivating cases correctly: `x^2 - 1` (2) against `(x+1)*(x-1)` (1),
`1 - cos(x)` (1) against `2*sin(x/2)^2` (0), and `sqrt(x+1) - sqrt(x)` (1)
against its rationalised form (0).

The payoff is measurable in digits, not shapes — t514 asserts it as stdout:

```text
1 - cos(1e-13)             accuracy 5e-27      speed 0
sqrt(1e14+1) - sqrt(1e14)  accuracy 5e-08      speed 5.02914e-08
exp(1e-13) - 1             accuracy 1e-13      structure 9.99201e-14
```

The first row is the phase in one line: the speed spelling does not lose
precision, it returns zero.

## Two items of the original scope did not survive contact

- **Common-subexpression extraction was dropped, not deferred.** The VM's
  product is one expression node; BUCHAR has no expression-local binding, and
  `astFromTerm` rebuilds a *tree*, duplicating the shared `shared_ptr` DAG — a
  "CSE" here would emit the subexpression twice, not once. Sharing a subterm
  needs somewhere to *name* it, and the language has no such form, so this is
  blocked on a language feature rather than on effort. Revisit if BUCHAR gains a
  `let … in` expression.

  A first draft of this entry also claimed the rewrite was redundant because
  LLVM would share the calls anyway. **That was wrong and is worth recording as
  wrong**, because it points at a real gap: the backend runs *no middle-end pass
  pipeline at all* — `OptLevel` reaches only `llvm::CodeGenOptLevel` on the
  TargetMachine (`src/compiler/backend/llvm/pipeline.cpp`), so EarlyCSE and GVN
  never run — and libm functions are emitted as bare `declare double @sin(double)`
  with no `readnone`/`willreturn`, which forbids merging them at any level.
  A source expression naming `sin(t)` three times therefore emits three calls
  into the object file. Eliminating them is a backend concern (purity attributes
  plus a `PassBuilder` pipeline), not a Symbolic VM one, and it is not in scope
  here — but it is a real cost that nothing in the pipeline currently removes.
- **Kahan summation was refused, and not on cost.** It is an algorithm over a
  *sequence* of runtime addends with a mutable compensation accumulator: it
  needs statements and mutable locals, and this stage materialises a single
  expression node. Even granting that, it targets accumulation in a loop rather
  than a fixed three-term sum, and the compile-time analogue — ordering summands
  by magnitude — needs magnitudes that do not exist at compile time. The honest
  accuracy content of this phase is cancellation avoidance.

## `expm1` / `log1p` — the one place this phase left sem

An identity is useless without a callee to rewrite *to*, and BUCHAR had neither
function. Adding them touched the core `BuiltinKind` vocabulary
(`include/bucle/compiler/sem/builtin.hpp`, `sem/helpers.cpp`,
`sem/ops/sem_ops.cpp`, `lowering/ops/lower_ops.cpp`), both language JSON tables,
the dimensionless-argument set, and `builtinDerivative`. This stays LA1-clean:
`BuiltinKind` already carries `Sin`/`Cos`/`Exp`/`Ln`/`Log10` and its own comment
scopes them to "languages that declare them in their builtins /
builtinReturnTypes JSON tables" — these are libm names, not BUCHAR policy. Their
derivatives are written in the ordinary functions (`d/dx expm1(x)` is `exp(x)`)
because the pair exists to preserve a small *value*, and a derivative that no
longer cancels has nothing left to preserve.

## Files changed

- **New:** `languages/buchar/sem/include/bucle/langs/buchar/symbolic/symbolic_rewrite.hpp`,
  `languages/buchar/sem/src/symbolic_rewrite.cpp` — the Goal vocabulary, the
  two-currency cost model, the identities, Horner nesting, strength reduction,
  and `simplifyForGoal`. `operationCount` and `simplifyForEvaluation` moved here
  out of `symbolic_poly`, which is now purely the decision procedure and keeps
  no opinion about output. The prediction recorded in `symbolic_poly.hpp` when
  the two-candidate comparison shipped held: the *shape* survived — generate
  candidates, rank by cost — and only the candidate set and the cost model grew.
  What did not survive is the assumption that one cost model ranks for every
  caller.
- **Core:** `include/bucle/compiler/sem/builtin.hpp`,
  `src/compiler/sem/helpers.cpp`, `src/compiler/sem/ops/sem_ops.cpp`,
  `src/compiler/lowering/ops/lower_ops.cpp` — `Expm1`/`Log1p`, additively.
- **BUCHAR:** `symbolic_ops.cpp` (the `goal` slot, enum values taken from the
  rewriter so validator and evaluator cannot drift), `symbolic_pass.cpp`
  (`readGoal`), `symbolic_poly.{hpp,cpp}`, `symbolic_term.cpp` (derivatives),
  `json_hooks.cpp` (dimensionless set), `buchar_sem.json`, `buchar_lower.json`,
  `manifest.json` (three records for the new translation unit).
- **Tests:** t513 `_simplify_horner`, t514 `_simplify_cancellation_safe`, t515
  `_simplify_goal_errors` (new); six goldens moved — t496, t497, t500 (strength
  reduction), t498 (Horner nesting in `y`), t507 and t508 (both).
- **Docs:** language contract §7 (operator table, the `goal` subsection, the
  builtin lists), AI guide, `builtin_procedures_and_functions.md`,
  `semantic_rules_reference.md`, `todo.md` → here.

## Generated files regenerated

`bucle gen --language buchar` + `bucle submit --language buchar --what all`
(59 files promoted): `cmake/buchar_init.cmake` for the new translation unit, and
`sem/src/package.cpp` / `lowering/src/package.cpp` / `lowering_engine.cpp` for
the two builtins.

## Validated

Both release presets reconfigured and rebuilt clean (dev and stable), no
warnings. BUCHAR compile harness 490/490, with the six moved goldens rewritten
per-case — a bare `--write-golden` rewrites every golden in the suite and churns
CRLF. PASCALLI sem, BUBAS frontend, BUBAS compile, and
`tests/docs/validate_agent_docs.py` all green.

## Remaining risk

- The cost weights are ordinal, not measured. They only have to order two
  spellings of one expression, and every case in t513/t514 is decided by a wide
  margin, but a future rewrite whose two candidates differ by one or two units
  would be decided by a number nobody benchmarked.
- Horner picks one nesting variable (highest power, ties by canonical key). For
  a genuinely multivariate polynomial that is a heuristic, not an optimum. The
  choice is deterministic, which is what P6 requires, but not provably best.
- **Found, pre-existing, not fixed: a symbolic call used anywhere but a typed
  declaration reaches lowering untyped.** A call to a `let name(...)` symbolic
  declaration resolves to the internal `expr_var` type, and only the
  declaration-initialisation compatibility check knows how to bridge that to a
  concrete scalar. So this is clean:

  ```buchar
  let f(x): float = x + 1.;
  let r: float = f(v);   print(r);     # fine — the decl check bridges expr_var
  ```

  and this is not:

  ```buchar
  print(f(v));           # print dispatches on expr_var → the i64 overload
  print(f(v) * 2.);      # same, via the arithmetic operand
  ```

  Both emit `buchar_print_i64_noeol(double %n)` against an f64 body and fail IR
  verification. `let r: int = f(v)` *is* caught, with a positioned "cannot
  initialize 'int' from 'expr_var'", which shows the machinery exists and is
  simply not reached where there is no declared type to compare against — the
  missing expected-type channel again. By SG1 this is a semantic-pass defect
  (raw LLVM standing in for a type error) and wants its own phase; the repair is
  either to resolve the call from the declaration's result annotation or to
  refuse an unbound symbolic call with a positioned diagnostic.

  It survived this long because **no test prints a symbolic call directly** —
  t459 and every relative bind to a typed declaration first
  (`let r1: meter = twice(x); print(r1);`), which is exactly the path that
  works. t514 sidesteps it by evaluating at captured constants, which is the
  ordinary expression path this phase's cost model targets anyway.
