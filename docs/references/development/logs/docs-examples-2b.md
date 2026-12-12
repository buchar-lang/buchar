<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# DOCS/EXAMPLES-2B - examples 05 and 09 on exact `expr` powers and calls

**Commit:** `defb69e7` (2026-10-02)

## What was built

Two physics examples were revised to use what `BUCHAR/3-16` fixed: a
fractional power inside an `expr`, a quantity argument to one, a builtin call
in an `expr` used inside a `def`, and exact rational exponents through `@d` and
`@simplify`.

### `physics/05_orbital_period`

- **The law is written once.**
  `expr kepler_period(a, gm) = 2 * pi * (a^3 / gm)^(1/2);` replaces the
  `sqrt` formula in the body of `orbital_period`. The `def` now only calls it,
  and its return annotation is still the dimension check. A mistyped `a^2`
  gives the same diagnostic the header quotes, now located at the `return`.
- **The exponents are derived.** `axis_exponent` and `mass_exponent` are
  `@simplify` of `a / T * @d[a](T)` and `gm / T * @d[gm](T)`. They reduce to
  exactly `3 / 2` and `-1 / 2`, printed in a new console table. They back the
  page's two existing claims: the slope of 3/2 on the log-log figure, and a
  mass correction of half of m/M.
- **The figure's guide line uses the derived slope.** `axis_exponent(1., 1.)`
  replaces the literal `1.5`. Both SVGs reproduce byte for byte.
- The law line now prints `@text(kepler_period(a, GM))`. Every number in the
  console is unchanged.

### `physics/09_mars_climate_orbiter`

`DOCS/EXAMPLES-2` meant navigation's periapsis formula to be an `expr` with an
`@d` sensitivity. Defects 4 and 5 of that log, the two `BUCHAR/3-16` fixed,
forced plain `def` bodies instead. This restores the intent.

- **The hyperbola is two `expr`s** in `navigation.bu`: `_periapsis_from_aim`
  and `_aim_from_periapsis`, each with `sqrt`. `_periapsis_radius` and
  `_aim_for` keep their `quantity[meter]` signatures and now only call them.
  The AMD files and both SVGs reproduce byte for byte.
- **The sensitivity.** `_periapsis_slope` is `@simplify(@d[b](...))` of the
  first formula. Two exported functions carry it across the module boundary as
  a `string` and a `float`, because a quantity cannot cross one:
  `periapsis_slope_formula` returns its `@text`, and `periapsis_slope` returns
  its value at the planned aim, 0.778.
- **A new console table** multiplies the slope by the 1999 miss: 218.1 km of
  miss is 169.8 km lower to first order, against 168.8 km from the full
  hyperbola. This reproduces the board's "about 170 km lower", which the
  header already quoted, by a second route.

### Both

The headers, the trailing output comments, both page masters and their
generated pages, and the two `examples/buchar/README.md` entries were updated.

## Decisions taken without a gate

- **Each `def` keeps its dimension check, and the `expr` carries no
  annotation.** An `expr` cannot carry an annotation. Its dimension is checked
  only where its result is used, so the `def`s stay as the places that state
  the result's unit.
- **09 uses `sqrt`, not `^(1/2)`.** The header states the formulas with
  `sqrt`, and an `expr` calling a builtin inside a `def` was defect 5. Example
  05 exercises `^(1/2)`.
- **The pages show no new code fences.** The renderer's fences are owned by
  the embedded example source or by harness cases. The masters therefore name
  the new declarations in inline code and add no unchecked `buchar` fence.

## Files changed

- **Examples:** `examples/buchar/physics/05_orbital_period/main.bu` and
  `results/main.console.txt`; `examples/buchar/physics/09_mars_climate_orbiter/`
  `main.bu`, `navigation.bu` and `results/main.console.txt`;
  `examples/buchar/README.md`.
- **Documentation:** the masters
  `docs/languages/buchar/authoring/examples/physics/05_orbital_period_master.md`
  and `.../09_mars_climate_orbiter_master.md`, and their generated pages under
  `docs/languages/buchar/examples/physics/`; `docs/todo.md` (entry added, then
  removed); this log.

## Validated

No compiler source changed, so nothing was regenerated or rebuilt. Both trees
were already built from `cac66a66`, which contains `BUCHAR/3-16`.

- `check_examples.py --filter physics`, Dev and Stable: 9 of 9. Only the two
  consoles changed, as intended. Every other result file reproduced byte for
  byte on both trees: 05's SVGs, and 09's AMD files and SVGs.
- Both trailing output comments match the produced consoles.
- 05's `a^2` refusal was reproduced with a playground copy on Dev.
- `render_snippet_docs.py` (render and `--check`), `check_doc_closure.py`,
  `scan_doc_constructs.py`, `check_shipped_commands.py`,
  `check_license_headers.py`, `validate_agent_docs.py` and `git diff --check`:
  all pass.

## Remaining risk

- No compile case pins 05's `3 / 2` and `-1 / 2` or 09's `@text` derivative.
  The example checker asserts only that each example compiles and runs, so a
  regression in exact exponents or in simplification would change a console
  without failing a check.
- 09's derivative prints as `b / (sqrt(b * b / (l * l) + 1) * l)`, which is
  `@simplify`'s spelling. If its ranking changes, the console text changes.
- Defect 6 of `DOCS/EXAMPLES-2`, the alias-qualified call, is still unowned.
  09 still imports unaliased.
