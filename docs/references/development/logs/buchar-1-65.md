<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/1-65 - an integer compared with a float compares as a float

**Commit:** `9dbe25a3` (2026-10-11)

`let i: int = 3; print(i < 1.5);` stopped with `IR verification failed`:
semantics accepted the comparison, and core `impl_emit_binary_op` chose
`fcmp` from the left operand's type alone. `i < 1.5` became `icmp slt i64,
double` and `1.5 < i` became `fcmp olt double, i64`. The backend's
mixed-operand coercion covers arithmetic but not comparisons, so nothing
converted the integer. Found by `BUCHAR/1-52`.

## What changed

- **Core lowering** (`src/compiler/lowering/ops/lower_ops.cpp`,
  `impl_emit_binary_op`): `fpCmp` is true when either operand is `Real` or
  `PhysicalQuantity`, and is now computed beside the comparison arm because it
  needs the right operand's type. In that arm an integer-family operand is
  converted with `impl_int_to_f64`, so by its own type: `uitofp` for a wide
  unsigned value, `sitofp` otherwise. An operand that the existing `1-52`
  unsigned-beside-`Real` conversion already converted is not converted again;
  that conversion's two conditions are now named flags so the comparison arm
  can read them.
- Both modes reach this one generic op, so parity holds by construction.
- A dimensionless quantity compared with an `int` (`r > k`) took the same
  broken path, through the `fcmp` arm with an unconverted `i64`, and is fixed
  by the same conversion. This was read from the code, not observed before
  the fix.

## Files changed

- `src/compiler/lowering/ops/lower_ops.cpp` - the comparison classification
  and conversion.
- `tests/buchar/cases/compile/t1242_int_float_comparison/` - new: `main.bu`,
  `expected.stdout.txt`.
- `docs/todo.md` - `1-65` removed, with its class-K membership and gate-free
  listing.
- `docs/references/development/logs/buchar-1-65.md` - this log.

## Generated files regenerated

`bucle gen` for `buchar`, `pascalli` and `bubas` before the first Dev build;
no tracked product changed. `out/docs/phase_index.md`.

## Validated

- Before the repair, Dev hardcoded: `local/playground/buchar/1-65/main.bu`
  failed IR verification with both mismatches above.
- After it, Dev `-O 0` and `-O 2`: `1-65/main.bu` and `1-65/wide.bu` print the
  expected values for all six operators in both orders. That includes a
  `uint64` of 2^63 against `9.0e18`, `uint8`, `int8`, and expressions.
  `1-65/qty.bu` (dimensionless quantity against `int`) prints
  `true true false`. A PASCALLI mixed `integer`/`real` comparison prints
  correctly on Dev and Stable.
- `t1242` covers every operator in both orders, literals on either side, a
  `uint64` past the largest `int`, narrow integers, expressions, a branch
  condition and a quantity. It passed its parity-gated golden update.
- Dev and Stable rebuilt without warnings.
- Dev, `--strategy parity --jobs auto`: BUCHAR compile 1334 passed, 0 failed;
  PASCALLI compile 271 / 0; BUBAS compile 145 / 0; BUCHAR frontend 201 / 0;
  PASCALLI frontend 79 / 0; BUBAS frontend 30 / 0. The BUCHAR compile run
  preceded `t1242`'s quantity section, which then passed its own parity-gated
  update.
- Stable, `--strategy parity`: `t1242`, `ai277`, `t1141`, `t1143`, `t1181`,
  `t1221`, both `t1222` cases and `t521`; 9 passed, 0 failed.

## Remaining risk

- A comparison whose operand is typed `Real` but whose BIR value is still an
  integer would now meet an `fcmp` over mixed types where it previously met an
  `icmp`. No suite case exhibits it.
- An integer past 2^53 is rounded to the nearest double before it is compared,
  which is C's usual arithmetic conversion and the conversion BUCHAR arithmetic
  already makes. `2^53 + 1 == 9007199254740992.0` is therefore true.
- The branch sits on `claude/BUCHAR/3-17`, not directly on `integration`.
- `t1242` is the next free number, not one the maintainer assigned. A parallel
  BUCHAR branch may need renumbering at merge.
- Reproductions: `local/playground/buchar/1-65/` and
  `local/playground/pascalli/1-65/` (untracked).
