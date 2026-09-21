<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/DIM4 - Rational exponent grammar and AST

**Commit:** `8b3c4899` (2026-06-09)

`dim_power` previously accepted only bare positive integer exponents (`^n`).
Extended to the full signed-rational set.

**AST change** — `DimPowerASTNode` in `buchar_ast.json`:
- Removed: `exponent: string` (single scalar, integer only)
- Added: `exponent_num: string`, `exponent_den: string`, `exponent_sign: string`
  (`exponent_sign` is empty for positive, `"-"` for negative; BGSYN captures `#`
  as unsigned text so polarity must be a separate field)

**Grammar change** — `buchar_dimensions.bgsyn`:

BGSYN does not support alternation (`,`) inside `[...]` optionals, so the six
exponent forms are implemented via two new helper rules:

- `<dim_pow_rhs>` — dispatches on the first token after `^`:
  bare positive integer (`#`), bare negative (`'-' #`), or parenthesised (`'(' <dim_pow_paren_body> ')'`)
- `<dim_pow_paren_body>` — handles the content between `(` and `)`:
  positive or negative, integer or fraction. Two-token fraction capture
  (`n/m`) uses a split-action pattern: first `#` creates the node and sets
  `exponent_num`; an optional `[ '/' # : {...} ]` then pops and sets `exponent_den`.

`<dim_power>` simplified to `<dim_atom> [ '^' <dim_pow_rhs> ]`.

**Semantic hook** — `evalDimResult` in `json_hooks.cpp`:
reads `exponent_num`, `exponent_den`, `exponent_sign` and constructs
`Rational(sign * num, den)`.

**Validated:** `local/playground/buchar/dimensions_mortale/main.bu` line 6
(`dim mymeter = (meter^2)^(1/2);`) parses and compiles without error.
`run_sem.py` passes (113/113).

---
