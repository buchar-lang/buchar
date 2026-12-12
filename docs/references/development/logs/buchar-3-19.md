<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/3-19 - an `expr` whose body calls another `expr` evaluates with numbers

**Commit:** `0d560bd9` (2026-10-22)

An `expr` whose body calls another `expr` on one of its formals can now be
called with a number: with `expr w(t) = t * 2.; expr q(t) = w(t) + 1.;`,
`print(q(1.))` prints `3` instead of stopping with B0109 "cannot determine the
type of symbolic expression 'q' from these arguments". The same call inside
`@d` or `@part` always worked, because the Symbolic VM inlines it; only the
numeric path - semantics' type inference and lowering's expansion - did not.
No gate was needed: the guide already states that a symbolic call goes
anywhere an expression goes, and the mechanism is the one a call outside a
body already takes.

## Cause

Both consumers of an `expr` body walk it with the formals bound to the
actuals, and each had an arm for arithmetic, unary minus and the builtins with
a dimension rule (BUCHAR/3-16), but none for a call to another `expr`.

- Semantics: `inferSymbolicBodyType` fell through to the inner call's own
  `resolvedType`. With an argument that mentions a formal, the call-site
  inference had left it `expr_var` (correctly - the enclosing body is inferred
  at its own call sites), so the outer body was uninferable and the outer call
  reported B0109.
- Lowering: `lower_symbolic_body_with_subst` would have sent the inner call to
  the generic call lowering, which reads its arguments' values from `C.val`. A
  formal has no slot, so the expansion had nothing to read.

## What changed

Class H and class L, no canonical JSON, generator input or runtime.

- `languages/buchar/sem/src/json_hooks.cpp`: `buchar_infer_symbolic_call_type`
  is split. Its second half, locating the declaration and inferring its body
  under a list of argument types, is `buchar_symbolic_body_type_under`.
  `inferSymbolicBodyType` gains an arm for a call whose callee is an `expr`: each
  argument is inferred under the enclosing substitution, and the callee's body is
  inferred under those types through the same helper. A builtin rule broken
  inside the inner body leaves its own message in `why`, which the outer call
  reports, as it does for a builtin in the outer body directly.
- `languages/buchar/lowering/src/lower_ops.cpp`: `lower_symbolic_call` is split
  the same way. Its expansion half is `expand_symbolic_expression`, which takes
  the actuals as already-expanded values. `lower_symbolic_body_with_subst` gains
  the matching arm: each argument is expanded under the enclosing substitution,
  keeping a complex actual's domain and widening an integer one, and the callee's
  body is expanded on them. The instructions a call outside a body emits are
  unchanged, so no BIR or LLVM golden moved.
- `docs/languages/buchar/implementation_constraints.md`: the constraint on what
  a symbolic formal can be passed to admits another `expr`, and names the two
  shared helpers.

The recursion ends because an `expr` can call only an `expr` declared before
it: a self-reference is refused with B0059 before inference runs.

## Cases

All three passed parity before their goldens were written, and the two
`stdout` goldens equal the values predicted before the harness wrote them.

- `t1359_expr_body_calls_expr`: a two-level chain, a three-level chain, a formal
  beside a literal, an inner call inside `sqrt`, an arithmetic argument, exact
  division under an integer actual, an integer and a complex actual, an inner
  call with a constant argument, `@d` over the chain, and a quantity whose
  dimension comes through two levels.
- `t1360_expr_body_calls_expr_cross_module`: an imported `expr` calling another
  in its own module, and a local `expr` calling both.
- `t1361_expr_body_calls_expr_rule_error`: `sin` reached through a nested call
  with a length reports B0109 at the outer call with the rule's message.

## Validation

Dev regenerated for all three languages and built before the first change; Dev
and Stable both built warning-free after it. BUCHAR compile on Dev under
`--strategy parity`: 1780 passed, 0 failed before the new cases were added, then the three new cases and their `t13*` neighbours, 70 passed, 0 failed. BUCHAR compile hardcoded `--deep` on
Dev: 1783 passed, 0 failed, so no BIR or `.ll` golden moved. BUCHAR compile hardcoded on Stable: 1783 passed, 0 failed.
BUCHAR frontend parity: 201 passed, 0 failed. The reproduction and the case
matrix print the same values at `-O 0` and `-O 2`. No canonical JSON or
generator input changed, so nothing was regenerated for this phase or
submitted.

## Remaining risk

- `docs/languages/buchar/examples/symbolic/01_differentiate.md`,
  `07_newton_raphson_symbolic.md` and `08_quadrature_compare_symbolic.md` still
  say a symbolic formal cannot be handed to `sin`, `cos` or `exp` at run time,
  which BUCHAR/3-16 already made untrue for builtins with a dimension rule. They
  do not concern `expr`-to-`expr` calls and are recorded as their own open
  entry in `docs/todo.md`.
- A formal passed to a user `def` is still refused, as the constraint states.
