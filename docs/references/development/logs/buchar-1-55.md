<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/1-55 - `s += c` appends a `char`

**Commit:** `412981d3` (2026-10-10)

`var s: string = ""; let c: char = 'C'; s += c;` stopped the compile with
`Both operands to a binary operator are not of the same type!` on an
`add ptr, i64`, then `IR verification failed`, although semantics had accepted
it and `s = s + c` appended. An SG1 violation, found by `BUCHAR/BENCHMARK-2`.

## The defect

`6-9` routed `s += t` and `s = s + t` on an ARC `string` through one append,
`buchar_lower_string_append`, whose operand view takes a string, a number, or
a `char`. It closed the `char` arm to the augmented spelling with an
`admitChar` flag, leaving `s += c` to this phase. The view then declined, the
string arm of `buchar_lower_aug_assign_as_binary` returned false, and
`impl_buchar_lower_aug_assign` fell through to the scalar read-modify-write,
which loaded the string handle as the target and added the character to it.

Every ARC `string` target failed the same way in both modes: a variable, a
character literal, a string's element (`s += bases[i]`), the variable of
`for c in s`, a `ref string` parameter, a list element, and a record field.

## The repair

The flag is gone, so both spellings take the one view and the `char` arm builds
the same one-byte buffer for each. `a op= b` means `a = a op b` (`5-34`), and
with a single view the two cannot disagree again about which operands append.

A `string[N]` target is unchanged: semantics refuses `string[N] + char` in both
spellings (`no operator '+' between 'string[8]' and 'char'`), so its arm never
receives a `char`. Whether a fixed string should accept one is a language
question, not this defect.

## Files changed

- `languages/buchar/lowering/src/lower_ops.cpp` - `admitChar` removed from
  `buchar_string_append_view` and `buchar_lower_string_append`, and from their
  two callers.
- `tests/buchar/cases/compile/t1211_string_aug_append_char/` - new: `main.bu`,
  `expected.stdout.txt`, `expect_heap_balance`.
- `docs/todo.md` - the entry removed; `1-55` taken out of class L and wave 1.
- `docs/references/phases/buchar-benchmark.md` - the `1-55` campaign
  constraint removed.
- `docs/references/development/logs/buchar-1-55.md` - this log.

## Generated files regenerated

`bucle gen` for `buchar`, `pascalli` and `bubas` before the first Dev build,
because both build trees predated `6-9`; no tracked product changed.
`out/docs/phase_index.md`.

## Validated

- Before the repair, on regenerated and rebuilt Dev: all seven ARC-string
  shapes failed IR verification in both modes; the two `string[8]` probes were
  refused by semantics.
- After it, Dev and Stable, hardcoded and dynamic: all seven append and print
  the expected string; the `string[8]` refusals are unchanged.
- `test.py run buchar compile --strategy parity --jobs auto --build dev`:
  1293 passed, 0 failed.
- `t1211` on Stable: passed (parity, heap balance); the 93 Stable cases matching
  `string`: passed.
- `t1211` built with `--emit exe` from the shell, both modes and `-O 0` /
  `-O 2`: exit 0, output equal to the golden.
- `local/playground/buchar/benchmark2/d3.bu`, the original reproduction:
  prints `C`.
- `python tests/docs/validate_agent_docs.py` and `git diff --check`: clean.

## Remaining risk

- The full Stable suite was not run; Stable compiles the same handwritten
  `lower_ops.cpp`, and its string cases and `t1211` pass.
- PASCALLI and BUBAS suites were not run: the change is in BUCHAR's own
  lowering, which neither links.
- Reproductions: `local/playground/buchar/1-55/` (untracked), with `run.sh`
  driving every probe in both modes.
