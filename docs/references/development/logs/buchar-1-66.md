<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/1-66 - `min` and `max` of a `uint64` choose by magnitude

**Commit:** `da8d1741` (2026-10-11)

For `t: uint64 = 2^63` and `q = 2^62`, `print(max(t, q), min(t, q))` printed
`4611686018427387904 -9223372036854775808`. Core `Bk::Min`/`Bk::Max` called
the language's `MinInt`/`MaxInt` (`buchar_min_i64`/`buchar_max_i64`), which
compare `int64_t`, and semantics typed every integer `min`/`max` `int`, so the
result also printed through the signed writer. Found by `BUCHAR/1-52`.

## Decision

The maintainer resolved two gates.

- **DG-1-66-A** (`docs/visions.md`): core chooses the answer inline, on the
  unsigned arm only; the signed arm keeps calling `MinInt`/`MaxInt`. Tier-B
  twins and realizing BIR's `Op::Select` were rejected.
- **DG-1-66-B** (`docs/languages/buchar/design_visions_and_plans.md`): `max`
  is a `uint64` when either operand is one, `min` only when both are, `int`
  otherwise. Asked for as stated types; those types hold the answer only if
  the choice is exact, so a negative `int` is below every `uint64`.

## What changed

- **Semantics** (`hook_buchar_validate_value_builtin`): an integer `min`/`max`
  takes the `uint64` operand's type under DG-1-66-B. Every other pair still
  gets `int` or `float`.
- **Core lowering** (`impl_emit_unsigned_min_max`, used by `Bk::Min` and
  `Bk::Max` when either operand is `impl_is_unsigned_wide`): the result starts
  as the wide operand in an entry-block slot. When the other operand is not
  wide, a negative value of it settles the answer first; otherwise an unsigned
  compare does. At `-O 2` this becomes `llvm.umin`/`llvm.umax` plus, for a
  signed operand, one `select`.
- Both modes reach the one hook and the one generic op, so parity holds by
  construction; the PASCALLI and BUBAS paths are gated off by
  `unsignedIntegers` and by not using these builtins.

## Files changed

- `languages/buchar/sem/src/json_hooks.cpp` - the result type.
- `src/compiler/lowering/ops/lower_ops.cpp` - the unsigned arm.
- `tests/buchar/cases/compile/t1243_unsigned_min_max/` - new: `main.bu`,
  `expected.stdout.txt`.
- `docs/visions.md` - DG-1-66-A.
- `docs/languages/buchar/design_visions_and_plans.md` - DG-1-66-B.
- `docs/todo.md` - `1-66` removed with its class H/K memberships and gate row;
  `1-76` and `1-77` added.
- `docs/references/development/logs/buchar-1-66.md` - this log.

## Generated files regenerated

`bucle gen` for `buchar`, `pascalli` and `bubas` before the first Dev build;
no tracked product changed. `out/docs/phase_index.md`.

## Validated

- Before the repair, Stable: `local/playground/buchar/1-66/main.bu` printed the
  wrong pair above.
- After it, Dev hardcoded `-O 0` and `-O 2`: `main.bu` and `wide.bu` print the
  expected values - both orders, `2^64 - 1`, a negative `int`, the largest
  `int`, `uint8`/`int8` operands, typed declarations, `str()`, a function and a
  loop. `loop.bu`'s `-O 2` IR is branch-free.
- `t1243` passed its parity-gated golden update.
- Dev and Stable rebuilt without warnings.
- Dev, `--strategy parity --jobs auto`: BUCHAR compile 1335 passed, 0 failed;
  BUCHAR frontend 201 / 0; PASCALLI compile 271 / 0; PASCALLI frontend 79 / 0;
  BUBAS compile 145 / 0; BUBAS frontend 30 / 0.
- Stable, `--strategy parity`: `t1243`, `t1242`, `ai277` and both `t1222`
  cases; 5 passed, 0 failed.

## Remaining risk

- **Orderings disagree with `min`/`max` on a mixed pair.** `t < -1` is `true`
  under DG-1-52-A's C conversion while `min(t, -1)` is `-1`. Recorded as
  `1-76`, with a gate.
- With no current function (`C.currentFn` null) the unsigned arm is skipped and
  the signed runtime call is emitted as before. BUCHAR top-level code lowers
  into `main`, and no suite case reaches the fallback.
- `minimum`/`maximum` over a `uint64` vector compare signed and come back
  swapped. A separate kernel; recorded as `1-77`.
- `t1243`, `1-76` and `1-77` are the next free number and codes in this
  worktree, not ones the maintainer assigned.
- The branch sits on `claude/BUCHAR/1-65`, not directly on `integration`.
- Reproductions: `local/playground/buchar/1-66/` (untracked).
