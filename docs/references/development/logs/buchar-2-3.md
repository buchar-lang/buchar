<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/2-3 - `min` and `max` require arguments of one dimension

**Commit:** `ebff169d` (2026-10-13)

`min(a, t)` of a meter and a second compiled and printed `2 [meter]`, and
`max(t, a)` printed `3 [second]`: the answer took the first argument's label,
whichever value won. `min(max(a, b), t)` was accepted the same way. Each is now
refused at the call with *arguments to 'min' must have the same dimension; got
quantity[meter] and quantity[second]*.

## The mechanism

One rule, three sites (`implementation_constraints.md`, *A math builtin carries
one of two dimension rules*). `@dimcheck` in `symbolic_pass.cpp` and `expr` body
inference in `buchar_symbolic_builtin_type` already held `min` and `max` to the
agreement rule `atan2` carries. The concrete site,
`hook_buchar_math_fn_dimensionless_check`, applied that rule only to the names
`mathFnRequiresEqualDimensions` accepts, which is `atan2` alone, and
`hook_buchar_validate_value_builtin`, which runs next, returns early for two
quantities without comparing them.

## The fix

- The concrete hook reads `min`/`max` by `BuiltinKind` from `resolvedCall`, as
  it already did for `sqrt`, and puts them under the equal-dimension rule.
  `mathFnRequiresEqualDimensions` is unchanged: `@dimcheck` reads it too, and
  there a match returns a dimensionless result, which is `atan2`'s and not
  theirs.
- The diagnostic is `atan2`'s without the ratio clause, which is the wording
  `expr` inference already used for these two.
- A refused call is typed `error`. Typed as its first operand, it drew a second
  diagnostic wherever it was used: `let x: second = max(a, t)` would report the
  call and the declaration.
- A quantity beside a plain number is left to `validate_value_builtin`, which
  already refuses it by representation; checking it here too would report one
  mistake twice.

## Decisions taken without a gate

- **Found, not fixed: a dimensionless quantity beside a number.**
  `max(a / b, 1.)` is refused by `validate_value_builtin`'s representation
  rule, while `expr` inference accepts it as dimensionless. That is admitting a
  new shape through semantics and lowering, not the missing check this phase
  owns, so it is recorded as `BUCHAR/2-6`.

## Files changed

- **Semantics:** `languages/buchar/sem/src/json_hooks.cpp`.
- **Tests:** new `tests/buchar/cases/compile/t1266_min_max_dimensions_must_agree/`
  (`main.bu`, `expect_error`, `expected.error.txt`); `ai136` gains region
  `rejected_3` and its golden the new diagnostic; `ai135`'s comment matches
  `ai136`'s.
- **Documentation:** `docs/languages/buchar/authoring/buchar_ai_guide_master.md`
  and the regenerated `docs/languages/buchar/overview/buchar_ai_guide.md`;
  `docs/languages/buchar/user/current_limits.md` loses the `min`/`max`
  paragraph; `docs/todo.md` (`2-3` opened and closed, `2-4`, `2-5`, `2-6` and
  DG-2-5-A queued); this log.

## Validated

- All three languages regenerated before the first Dev build; nothing under
  `languages/` changed, so nothing to submit. Dev and Stable built with no
  warning.
- `test.py run buchar compile --strategy parity`, Dev: 1359/1359.
- `test.py run buchar frontend --strategy parity`, Dev: 201/201.
- Stable, `--strategy parity`: `ai136`, `t1266` and `ai135` pass.
- Both goldens written by `test.py update` under parity.
- `test.py idempotence --language buchar --build dev`: 66 indexed files match
  the Stable tree.
- `check_examples.py --build dev --filter buchar`: 46/46, no result file
  changed.
- `render_snippet_docs.py --check`, `validate_agent_docs.py`, `git diff
  --check`: clean.

## Remaining risk

- PASCALLI and BUBAS suites were not run: the change is in BUCHAR's semantic
  hooks only, which neither links.
- The full suites ran on Dev only; Stable compiles the same handwritten
  `json_hooks.cpp` and was checked on the three cases above.
