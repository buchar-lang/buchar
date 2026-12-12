<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/2-9 - a base quantity's `.dim` is the dimension its module declares

**Commit:** `a4a67855` (2026-11-22)

**Kind:** fix

**Features:** buchar:dimensions-and-units.base-dimensions-and-derived-dimensions

Inside `using SI:`, `let s := a + b;` over two `length`s reported `meter`
from `s.dim`, while `a.dim` reported `length`. A computed mass reported
`kilogram` and a computed time `second`. Under CGS they reported `centimeter`
and `gram`. A computed `s / t` already reported `velocity`. All of them now
report the `dim` the module declares, in both compilation modes, at `-O 0` and
`-O 3`.

## Cause and change

- `hook_buchar_declare_basedim` registers each base name, such as `meter`, as
  the first-declared name of its own vector, before the module's
  `dim length = meter;`. `dimVecKeyToDimName` keeps the first name, so
  `length` never won. `hook_buchar_declare_dim` now replaces that placeholder
  with the first `dim` declared over a base vector. A later `dim` over the
  same vector still does not replace an earlier one. A program that declares
  only a `basedim` keeps the base name.
- The maintainer widened the phase to a sibling with the same root cause.
  `let x: meter` and `quantity[meter]` reported `.dim` = `meter` while
  `let n: newton` reported `force`. The `.dim` branch of
  `hook_buchar_resolve_member_expr_type` no longer treats a base unit's own
  entry as a dimension name, so these report `length` as well.
- Kept, as the phase required: `.unit`, `.baseunit` and `print` read `meter`
  as before. `buchar_quantity_unit_label` and DG-7-25-B's `dimAliasFor`
  resolve `length` to its display unit, `meter`, so neither output moved.

## Tests

- No golden pinned the base-unit spelling, so neither change moved one. Every
  compile case and every example result was unchanged.
- `t1473_dimension_alias_first_declared` gains an SI block:
  - a computed length's `.dim`, `.unit` and value;
  - `.dim` of `meter` and `quantity[meter]`;
  - a computed mass and time.
- `t1475_cgs_fps_derived_dimensions` gains a CGS block: a computed length's
  `.dim` and `.unit`, and a computed mass.
- On the build from before the fix, the new lines print the base units.
- `docs/languages/buchar/reference/units_and_dimensions.md` states the rule
  for a base vector.

## Validation

- Dev and Stable release builds: clean, with no warnings.
- `run buchar compile --strategy parity --build dev`: 1913 passed.
- `t148`, `t1473` and `t1475` under `--build stable`: passed.
- `run buchar frontend --strategy parity --build dev`: 210 passed.
- `test.py idempotence --language buchar --build dev`: OK.
- `check_examples.py --build dev`: all 57 passed, with no result file
  changed.

## Left open

- `dimVecKeyToDimName` is one map across every system. The first `dim` over a
  vector shared by two systems, such as `second`, names it for both. Each
  stdlib system calls that dimension `time`, so no output differs today.
