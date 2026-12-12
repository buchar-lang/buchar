<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/1-69 - a `list` element of a narrow integer type reads a literal by range

**Commit:** `0603eec7` (2026-10-11)

`var l: list[uint8] = [5];` reported *list element initializer type does not
match 'uint8'*, and `l.append(250)` *list element argument type does not
match*; `uint16` and `uint32` did the same. The reverse held for the signed
narrow kinds: `list[int8] = [200]` and `.append(300)` compiled and stored `-56`
and `44`. Both are one gap. The `list` element positions called
`buchar_list_elem_compatible` without first consulting
`buchar_check_narrow_int_literal`, the BUCHAR/1-13 rule every other
expected-type position applies. Without it, a literal stayed an `int`: an
unsigned narrow kind is a different `TypeKind` and failed the width rule, and a
signed one shares `Integer` and passed `areTypesStructurallyEquivalent`, which
ignores the width. Found by `BUCHAR/1-68`.

## Decision

None. The queue entry expected no gate; the fix applies the rule the `array`,
`dynarray`, tuple and `assoc` element positions already apply.

## What changed

`languages/buchar/sem/src/json_hooks.cpp`, at the three `list` element
positions:

- `buchar_propagate_list_literal_expected_type` - each element of a bracket
  literal, which also serves a nested literal, a call argument and a `return`;
- `hook_buchar_resolve_list_constructor` - each `list[T](...)` argument;
- the `requireElem` check of `.append`, `.insert` and `.remove`.

Each consults `buchar_check_narrow_int_literal` before the compatibility check,
as the `assoc` methods' `require` does. An in-range literal is retyped to the
element type; an out-of-range one gets the positioned range error. At the
first two sites the call replaces `buchar_check_real_literal_in_int_slot`,
which the narrow check consults first. The third site had no real-literal
check, so `list[int].append(2e1)` now fills an element as `[1e1]` already did
(BUCHAR/1-51).

Semantics only, in the one hook body both modes run, so parity holds by
construction. Lowering already emits a retyped narrow literal, as it does for a
`dynarray` element.

## Files changed

- `languages/buchar/sem/src/json_hooks.cpp` - the three sites.
- `tests/buchar/cases/compile/t1244_narrow_list_element_literal/` - new:
  `main.bu`, `expected.stdout.txt`.
- `tests/buchar/cases/compile/t1245_narrow_list_element_literal_range/` - new:
  `main.bu`, `expect_error`, `expected.error.txt`.
- `docs/todo.md` - `1-69` removed with its class H membership and gate-free
  listing; `1-78` added.
- `docs/references/development/logs/buchar-1-69.md` - this log.

## Generated files regenerated

`bucle gen` for `buchar`, `pascalli` and `bubas` before the first Dev build;
no tracked product changed. `out/docs/phase_index.md`.

## Validated

- Before the repair, Stable: `local/playground/buchar/1-69/ok.bu` refused the
  `uint16` and `uint32` literals, `bad.bu` refused the out-of-range `uint8` ones,
  and `trunc.bu` printed `-56 44` for `list[int8]` filled with `200` and `300`.
- After it, Dev hardcoded `-O 0` and `-O 2`: `ok.bu` and `more.bu` print the
  expected values at both levels, and `more.bu` is heap-balanced under
  `--heaptrc`. It covers the constructor, `insert`, `remove`, an element
  assignment, a nested literal, a returned literal and a literal argument.
  `bad.bu` reports every range error at its literal.
- `t1244` and `t1245` passed their parity-gated golden update.
- Dev and Stable rebuilt without warnings.
- Dev, `--strategy parity --jobs auto`: BUCHAR compile 1337 passed, 0 failed;
  BUCHAR frontend 201 / 0. PASCALLI and BUBAS were not run: the change is in a
  BUCHAR semantic hook body no other language links.
- Stable, `--strategy parity`: `t1244`, `t1245`, `t304`, `t706` and `t1221`;
  5 passed, 0 failed.

## Remaining risk

- **A `list` or `set` element still narrows an `int` silently.**
  `list[int8].append(n)` with `n: int = 300` stores `44`, and `set[int8]` does
  the same for a variable and for an out-of-range literal at all three of its
  positions. `buchar_list_elem_compatible` skips the width rule for any pair
  `areTypesStructurallyEquivalent` accepts. Recorded as `1-78`. The `set`
  literal positions were left to it, because once the width rule runs every
  element position must consult the literal rule first, and the two belong in
  one change.
- `set[uint8]` is refused as a key type, so the unsigned half of this defect
  has no `set` counterpart to fix.
- `t1244`, `t1245` and `1-78` are the next free numbers and code in this
  worktree, not ones the maintainer assigned.
- The branch sits on `claude/BUCHAR/1-66`, not directly on `integration`.
- Reproductions: `local/playground/buchar/1-69/` (untracked).
