<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/3-2M - `@init` compile-time symbolic initialization

**Commit:** `c5f26fb4` (2026-08-13)

The implemented operator is `@init`, replacing the planned name `@eval` before
that spelling became supported. It binds named symbols simultaneously, simplifies
the substituted term once, and succeeds only when the result is a numeric scalar
or a listing whose leaves are numeric compile-time values.

```buchar
expr polynomial(x, y) = x^2 + 2*y;
let value: int = @init[x = 3, y = 4](polynomial);
print(value);                                      # 17
```

An incomplete binding is an error rather than partial application. Symbolic
partial substitution remains the explicit composition `@substitute` followed by
`@simplify`.

The implementation removes the unused dual-result contract completely:
`EvaluatedResult` and `ResultRule::EvaluatedValueOrExpression` no longer widen the
VM result space. `@init` returns the ordinary algebraic result alternative, so the
existing materialization, non-finite guard, listing-target rules, and dimensional
interpretation apply without a parallel path.

Current documentation is intentionally ahistorical and describes only `@init`.
The two live harness programs that carried the planned spelling now exercise
successful initialization and the fully-folded requirement; no removed-name test
or compatibility alias was added.

## Files changed

- `languages/buchar/sem/include/bucle/langs/buchar/symbolic/{symbolic_ops.hpp,symbolic_pass.hpp,symbolic_term.hpp}`
  and `languages/buchar/sem/src/{symbolic_ops.cpp,symbolic_pass.cpp}` — operator
  contract, evaluator, full-fold check, and obsolete result-contract removal.
- `languages/buchar/grammar/modules/buchar_expressions.bgsyn` — generic symbolic
  operator comment updated; accepted grammar is unchanged.
- `tests/buchar/cases/compile/t455_symbolic_shapes_accepted`, renamed
  `t460_symbolic_init_requires_constant_error`, and new
  `t636_symbolic_init_folds` — refreshed success/error goldens and parity coverage.
- BUCHAR language contract, AI guide, grammar reference, design plan, phase spec,
  and work-tracking records.

## Generated files regenerated

- Refreshed `out/generated/languages/buchar/` with the Stable release `bucle gen`
  before configuring Dev. No submitted Stable generated file changed.
- Regenerated `docs/references/development/phase_index.md`.

## Validated

- Stable and refreshed-Dev release presets configured and built cleanly.
- Focused parity: `t455_symbolic_shapes_accepted`,
  `t460_symbolic_init_requires_constant_error`, and
  `t636_symbolic_init_folds` passed in hardcoded and dynamic modes.
- The first focused run exposed two test-fixture issues: `t455` still carried its
  old `expect_error` marker, and printing a whole `list[int]` reached an unrelated
  LLVM print-type verifier failure. The marker was removed and the listing is
  observed through scalar subscripts; the rerun passed.
- Full BUCHAR compile parity: **617 passed, 0 failed**.
- BUCHAR regeneration idempotence passed; all 66 indexed Dev products matched the
  Stable tree.
- `tests/docs/validate_agent_docs.py` and `git diff --check` passed after phase
  index regeneration.

## Remaining risk

- `@init` deliberately recognizes only values the pre-semantic Symbolic VM can
  reduce. A symbol left in a binding expression, including an ordinary named
  constant, remains a symbol and is rejected; bind it explicitly to a numeric
  expression when calling `@init`.
- Numeric folding retains the term algebra's existing `double` representation and
  finite-fold discipline. This phase adds no higher-precision evaluator.
  
