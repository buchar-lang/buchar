<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/2-8 - a quantity with no unit name is spelled one way

**Commit:** `f3e08d5a` (2026-11-22)

**Kind:** fix

**Features:** none

With no `dim` for its vector, one `m/s` quantity had three spellings:

- `print` gave `0.5 [meter*second^-1]`;
- `.dim`, `.baseunit` and `@text[mode=units]` gave `meter second^-1`;
- `.unit` gave `quantity[meter*second^-1]`, the internal type name.

Inside `using SI:` all of them now read `meter*second^-1`, in Dev and Stable
and in both compilation modes.

## Gate

- `DG-2-8-A`: the label joins its factors with `*`, the spelling `print`,
  `rebase` and the diagnostics already used. The space form would have moved
  83 `print` lines in 23 goldens and put a BUCHAR spelling policy into core
  lowering. Recorded in `docs/languages/buchar/decisions.md`.

## Change

- `dimStrDisplay` in `languages/buchar/sem/src/symbolic_dim.cpp` joins
  factors with `*`. It labels `.dim` for an unnamed vector, `.baseunit`, and
  `@text[mode=units]`.
- `.unit` in `hook_buchar_resolve_member_expr_type` (`json_hooks.cpp`) calls
  `buchar_quantity_unit_label`, so it and `@text[mode=units]` share one label
  and the `quantity[...]` fallback is gone.
- `.baseunit` changes for every quantity, not only unnamed ones, because it
  always reads the base formula: an `energy` reads
  `kilogram*meter^2*second^-2`.
- Core `print` and the `rebase` label builder are unchanged.

## Tests and examples

- Re-recorded after audit, each a separator-only change: `t148`, `t466`,
  `t467` and `t857`. These were the only four failures under the fix.
- `t148_dot_specifier_strings` gains an unnamed-vector block printing the
  value, `.dim`, `.unit` and `.baseunit`. The Stable build from before the
  fix prints the three old spellings there.
- Seven physics examples (`01`, `02`, `04` to `08`):
  - their `results/` were rewritten by `tests/examples/check_examples.py`;
  - their output comments in `main.bu` were updated to match;
  - their generated pages were re-rendered.
  The 24 changed result lines change only a space to `*`, so the columns keep
  their width.
- `docs/languages/buchar/reference/units_and_dimensions.md` states the
  spelling.

## Validation

- Dev and Stable release builds: clean, with no warnings.
- `test.py idempotence --language buchar --build dev`: OK.
- `run buchar compile --strategy parity --build dev`: 1913 passed.
- The four re-recorded cases under `--build stable`: passed.
- `run buchar frontend --strategy parity --build dev`: 210 passed.
- `check_examples.py --build dev`: all 57 passed.
- `render_snippet_docs.py --check`: clean.

## Left open

- Diagnostics still name a type `quantity[meter*second^-1]`. That is a type
  spelling, not a unit label.
- A computed base quantity's `.dim` is still its base unit (`meter`).
  `BUCHAR/2-9` owns that.
