<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/2-1 - the magnitude builtins over a dimensioned quantity

**Commit:** `58f248e9` (2026-09-30)

`abs`, `abs2` and `norm` now accept a dimensioned quantity and carry its
dimension through: `abs` and `norm` return the argument's dimension, and `abs2`
returns its square. Before this phase, on `let d: length = -3.;`, `abs(d)`
passed semantics but emitted `buchar_abs_i64(double)`, which IR verification
refused (an SG1 defect). `abs2(d)` and `norm(d)` refused cleanly.

`abs(d)` was already typed correctly: the builtin table gives `Abs` the result
`arg0`, so the call was a `length`. The fault was in core lowering. The `Abs`
arm tested `kind == Real` and so sent an f64-represented quantity down the
integer arm. It now takes the real arm, as `CastInt` and `CastFloat` in the same
switch already did.

**DG-2-1-A = quantity + real.** The phase stated that the plain-scalar
readings of all three already worked. Measurement showed that only `abs` did:
`abs2(-3.)` answered "requires a complex argument" and `norm(-3.)` answered
"takes vector argument(s)". Admitting only quantities would have accepted
`abs2(t / tau)`, a dimensionless quantity, while refusing `abs2(0.5)`. So a
real or integer operand is admitted too and returns `float`. The rationale is
in `design_visions_and_plans.md` under DG-2-1-A.

The pieces:

- **Semantics.** The linalg hook hands every scalar `norm` operand to
  `hook_buchar_validate_complex_builtin`, not only a complex one. That hook
  types the real and quantity readings of `abs2`/`norm`: `abs2` of a quantity
  uses `dimPow(dim, 2)`, the same mechanism `sqrt` uses for its half-power.
  Both hooks share one predicate, `buchar_is_magnitude_scalar`.
- **`@dimcheck`.** The fold in `symbolic_pass.cpp` gives `abs2` the squared
  dimension and `norm` the operand's. Before, each folded to an opaque
  generator (`dim(norm())`, `dim(abs2())`), which no requirement could cancel.
- **Lowering.** A new Tier-C arm, `buchar_lower_real_magnitude`, runs after
  the complex arm and before the linalg dispatch, which reads every `norm` as
  the vector 2-norm. `abs2(x)` lowers to `x * x`. `norm(x)` calls the runtime
  name `buchar_lower.json` gives `AbsReal`, keeping its `pureFns` claim, so it
  is the code `abs` of a real emits. No op was added, so no P3/LA5 site
  changed.

## Files changed

- `src/compiler/lowering/ops/lower_ops.cpp` - the `Abs` arm reads a
  `PhysicalQuantity` as real.
- `languages/buchar/sem/src/json_hooks.cpp` - `buchar_is_magnitude_scalar`; the
  scalar `norm` handoff in the linalg hook; the real and quantity readings of
  `abs2`/`norm` in the complex-builtin hook. The `abs2` refusal now reads
  "requires a number or a physical quantity".
- `languages/buchar/sem/src/symbolic_pass.cpp` - `@dimcheck` rules for `abs2`
  and `norm`.
- `languages/buchar/lowering/src/lower_ops.cpp` - `buchar_lower_real_magnitude`
  and its dispatch.
- `tests/buchar/cases/compile/t1158_magnitude_builtins_carry_dimension/` (new) -
  quantity, dimensionless-ratio, real, integer, complex and vector readings.
- `tests/buchar/cases/compile/t1159_magnitude_builtins_dimension_errors/` (new) -
  positioned refusals: `abs2` of a length is not a length, `abs`/`norm` of one
  is not an area, `abs2(true)`, and `norm` arity.
- `tests/buchar/cases/compile/t1160_dimcheck_magnitude_builtins/` (new) -
  `@dimcheck` folds `abs`, `norm`, `abs2` and `sqrt(abs2(q))`.
- `tests/buchar/cases/compile/t920_complex_builtin_errors/expected.error.txt` -
  the reworded `abs2` refusal. It is the only line changed.
- `tests/buchar/cases/frontend/guide/ai135_…`, `tests/buchar/cases/compile/ai136_…`
  - the guide snippet shows the three magnitudes. The lines are appended after
  `sqrt`, so ai136's error golden did not move.
- `docs/languages/buchar/authoring/buchar_ai_guide_master.md`,
  `docs/languages/buchar/overview/buchar_ai_guide.md` (rendered) - `norm` of a
  scalar is its `abs`.
- `docs/languages/buchar/language_contract.md` §8 - the magnitude rule.
- `docs/languages/buchar/design_visions_and_plans.md` - DG-2-1-A.

## Validation

Dev was regenerated and rebuilt first. Then `--strategy parity --deep` ran on
Dev and on Stable with 0 failures in every suite: BUCHAR compile 1234 and
frontend 201, PASCALLI compile 264 and frontend 79, BUBAS compile 145 and
frontend 30. Regeneration idempotence for BUCHAR passed, with 66 indexed files
matching the Stable tree, and `validate_agent_docs.py` passed. Running t1160 on
the pre-change build reproduced the opaque `dim(norm())`/`dim(abs2())` fold, so
the case pins the change.

## Findings

- `abs` has no argument contract in semantics. `abs(true)` and `abs("x")` still
  reach IR verification with `buchar_abs_i64(i1)` / `(ptr)`, the same SG1 class
  this phase fixed for a quantity. They are outside this phase and unowned.
- `norm` of a non-numeric scalar, such as `norm(true)`, still reports the
  linalg hook's "'norm' takes vector argument(s)". That message is accurate for
  the collection forms that t653 pins, and incomplete now that `norm` takes a
  scalar.
