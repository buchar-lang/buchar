<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/2-6 - `min` and `max` admit a dimensionless quantity beside a number

**Commit:** `40410c90` (2026-10-13)

`max(a / b, 1.)` of two meters was refused with *argument 1 to 'max' must be
'int' or 'float', got 'dimensionless'*, while the same call inside an `expr`
printed `1 [dimensionless]` and `exp(a / b)` was accepted. The call is now
accepted in either operand order and with an `int` or `float` number, and its
result is the quantity's type, as `expr` gives it.

## The mechanism

Two concrete hooks share `min` and `max`. `hook_buchar_math_fn_dimensionless_check`
owns the agreement rule and returned early unless both operands were
quantities, leaving the mixed shape to `hook_buchar_validate_value_builtin`,
whose representation rule admitted a quantity only beside another quantity.
The other two sites of the rule - `buchar_symbolic_builtin_type` for `expr`
bodies and `@dimcheck` in `symbolic_pass.cpp` - already read a plain number as
dimensionless.

## The fix

- **Dimension rule:** the dimension hook now applies the agreement rule when
  each operand is a quantity or an `int`/`float` number, reading the number as
  dimensionless. `max(a / b, 1.)` agrees; `max(a, 1.)` of a meter is refused
  with *arguments to 'max' must have the same dimension; got quantity[meter]
  and dimensionless*, the wording `expr` inference already gives, and the call
  is typed `error`. Any other operand (`string`, `bool`, `complex`) is still
  left to the representation rule, so one mistake draws one diagnostic.
- **Representation rule:** `validate_value_builtin` admits a quantity beside an
  `int`/`float` number and types the call as the quantity, in either position,
  unless the dimension hook already typed it `error`.
- **Lowering:** unchanged. A quantity's domain is real, so the existing `Min`/
  `Max` arm calls `bucle_math_fmin`/`fmax` on f64 and widens an integer operand,
  `uint64` included. A dimensionless quantity has scale one - a scaled unit is
  refused as a type - so its magnitude compares with the number directly.

## Decisions taken without a gate

- **A dimensioned quantity beside a number changes diagnostic.** It was
  refused by representation (*must be 'int' or 'float'*); it is now refused by
  the dimension rule, which is the reason it is wrong and the message `expr`
  already gave. No existing golden carried the old wording for this shape.

## Files changed

- **Semantics:** `languages/buchar/sem/src/json_hooks.cpp`.
- **Tests:** new `tests/buchar/cases/compile/t1277_min_max_dimensionless_quantity_beside_number/`
  (`main.bu`, `expected.stdout.txt`) and
  `tests/buchar/cases/compile/t1278_min_max_dimensioned_quantity_beside_number/`
  (`main.bu`, `expect_error`, `expected.error.txt`); `ai135` and `ai136` gain
  `max(t / tau, 1.)`, and `ai136`'s golden moves two line numbers.
- **Documentation:** the regenerated
  `docs/languages/buchar/overview/buchar_ai_guide.md`; `docs/todo.md` (`2-6`
  closed, the backspace-banner defect queued); this log. `buchar-2-5.md`'s
  `pending` commit line, now `26cfed77`, written by `sync_log_metadata.py`.

## Generated files regenerated

`bucle gen` for BUCHAR, PASCALLI and BUBAS before the first Dev build; no
canonical JSON changed, so nothing was submitted. The AI guide via
`render_snippet_docs.py`.

## Validated

- Dev and Stable built with no warning.
- Dev, `--strategy parity`: BUCHAR compile 1371/1371, frontend 201/201. Only
  a BUCHAR semantic hook changed, so PASCALLI and BUBAS were not run.
- Stable, `--strategy hardcoded`: BUCHAR compile 1371/1371.
- The two new goldens were written by `test.py update` under parity.
- `test.py idempotence --language buchar --build dev`: OK.
- `check_examples.py --build dev --filter buchar`: 46/46.
- `render_snippet_docs.py --check`, `validate_agent_docs.py`, `git diff
  --check`: clean.

## Remaining risk

- A quantity whose type carried a scale other than one would compare its
  stored magnitude with the number unscaled. No such type can be declared
  today; a phase admitting scaled quantity types must revisit this arm, and
  the two-quantity arm, which ignores scale the same way.
