<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/3-17 - an integer past 2^53 is exact inside `@`

**Commit:** `f759658b` (2026-10-11)

Queued as `BUCHAR/1-64` and renamed at the start of this phase, because it is
Symbolic VM work. Found by `BUCHAR/1-51`.

The VM built a term from a number literal's `value`, a `double`, so an integer
past 2^53 rounded before the VM saw it: `@simplify(9007199254740993 + 0)` and
`@simplify(9007199254740992 + 1)` printed `9007199254740992`, and
`@text(9007199254740993)` rendered the neighbour, while ordinary code, exact
since `1-51`, printed the literal. Arithmetic crossing 2^53 rounded too,
`@simplify(9223372036854775807 - 1)` was refused as the out-of-range literal
`9223372036854775808`, and `@table[i = 9007199254740993..9007199254740995]`
built five neighbours of its three values.

## Decision

DG-3-17-A, resolved by the maintainer at this phase's gate and recorded in
`docs/languages/buchar/design_visions_and_plans.md`: the exact rational widens
to int64 for an integer (A), not a separate `int64` field (B) or a refusal (C).

## What changed

- **Exactness** (`symbolic_term.hpp`, `symbolic_term.cpp`): `normalizedRatio`
  bounds a fraction by 2^53 as before and an integer by int64, refusing
  INT64_MIN; `exactReal` converts an integer instead of dividing it.
  `integerReal` builds an exact integer from an `int64`. `makeReal` gives a
  `Num` a `{n, 1}` ratio only past 2^53, so every smaller integer's term is
  unchanged. `isFraction(TermPtr)` now excludes `den == 1`, and the new
  `isWideInteger` names the other case.
- **Rendering**: `toText`, `@text`'s renderer, its precedence and `@latex` ask
  `isFraction` where they asked `hasRatio`, and spell a wide integer's digits.
- **The bridge** (`symbolic_pass.cpp`): `termFromAst` reads an integer-spelled
  literal through `readNumberLexeme`; a real spelling stays its double. A wide
  integer materialises as a literal whose `text` holds its digits, and a
  negative one as a unary minus over its magnitude, because lowering reads an
  integer literal's lexeme and a lexeme carries no sign. An exponent's fraction
  test is `isFraction`.
- **Index ranges** (`symbolic_pass.cpp`): `IndexRange` carries `Real` ends and
  step. When all three are exact integers and the span stays in int64,
  `indexValues` checks the direction, counts and steps exactly; otherwise it
  takes the same doubles as before, so a real or fractional step is unchanged.
  `readListingBound` returns a `Real`, and its `double` overload serves
  `@part` and `@slice`.
- `Real`, `Poly`, `@solve` and the folders reach the wider bound with no edit
  of their own. Both modes run the same pass, so parity holds by construction.

## Files changed

- `languages/buchar/sem/include/bucle/langs/buchar/symbolic/symbolic_term.hpp`
- `languages/buchar/sem/src/symbolic_term.cpp`
- `languages/buchar/sem/src/symbolic_pass.cpp`
- `tests/buchar/cases/compile/t1241_symbolic_wide_integer_exact/` - new:
  `main.bu`, `expected.stdout.txt`.
- `docs/languages/buchar/design_visions_and_plans.md` - DG-3-17-A.
- `docs/languages/buchar/implementation_constraints.md` - a `Num`'s `number`
  is exact only within 2^53.
- `docs/todo.md` - `1-64` renamed `3-17`, then closed with its gate row.
- `docs/references/development/logs/buchar-3-17.md` - this log.

## Generated files regenerated

`bucle gen` for `buchar`, `pascalli` and `bubas` before the first Dev build;
no tracked product changed. `out/docs/phase_index.md`.

## Validated

- Before the repair, Dev: `1-51/symbolic_literal.bu` printed
  `9007199254740992` twice; Stable refused `9223372036854775807 - 1` inside `@`.
- After it, Dev: the reproduction prints `9007199254740993` twice, and probes
  of negation, `2^60 + 1`, an exact quotient, a nested operator, a `let`
  read-back, an `int` slot, coefficient collection, `@text` and `@latex` each
  print what ordinary code prints.
- `t1241` covers those probes and an index range past 2^53; it passed its
  parity-gated golden update.
- Dev and Stable rebuilt without warnings.
- `test.py run buchar compile --strategy parity --jobs auto --build dev`:
  1333 passed, 0 failed, after the range change as before it.
- `validate_agent_docs.py` reports one error, stale commit lines in the
  `1-54`, `1-61` and `1-63` logs, which predates this phase and is the
  maintainer's DOCS record.
- `--strategy parity --build stable` over `t1241`, `t1107`, `t1163`, `t1168`,
  `t1219`, `t1232` and `ai194`: 7 passed, 0 failed.
- BUCHAR frontend, PASCALLI and BUBAS suites were not run: the change is in
  BUCHAR's Symbolic VM, which neither other language links, and no frontend
  product changed.

## Remaining risk

- Arithmetic that leaves int64 inside `@` still falls back to a double, where
  ordinary code wraps: `@simplify(4611686018427387904 * 4)` and
  `4611686018427387904 * 4` disagree, as they did before. That is DG-3-15-A's
  fallback, unchanged.
- An integral `@` result materialises as an integer whatever its operands'
  spelling, so `@simplify(9007199254740993. + 0)` is the `int`
  `9007199254740992` where ordinary code prints a `float`. It predates this
  phase and is the VM's documented literal-typing rule.
- `@dimcheck` reads a recipe's range through `readDimConstant`, in doubles, so
  a range whose ends lie past 2^53 can be shaped differently there than when it
  is built. A count literal (`@d[x:2]`), a `@part` index and a `@slice` bound
  read doubles too, but each is limited far below 2^53.
- `t1241` is the next free number, not one the maintainer assigned; a parallel
  BUCHAR branch may need renumbering at merge.
- Reproductions: `local/playground/buchar/3-17/` (untracked).
