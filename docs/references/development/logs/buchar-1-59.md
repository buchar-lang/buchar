<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/1-59 - `+=` on a module global inside a `def` stores

**Commit:** `b6fc742a` (2026-10-10)

`var gn: int = 1; def bump() -> void: gn += 1; ::` left `gn` at 1. `bump`
lowered to an empty body, with no diagnostic, and every augmented operator did
the same on every scalar and string global. `gn = gn + 1` worked, and so did an
element target `gl[0] += 5`. Found by `BUCHAR/6-9`.

## The defect

`impl_buchar_lower_aug_assign` took a symbol target's address from `C.slots`
and returned when there was none. A module global has a slot in a `def`'s
frame only once `impl_materialize_global_slot` has placed one there, which
`GlobalValueLowerer::primeSlots` does at the declaration in the program's own
frame and nothing does in a `def`. The read of `gn` in `gn = gn + 1` goes
through core's `ensure_slot`, which materialises it; the augmented form never
did. An element target was unaffected because it reaches its address through
the subscript, not through the symbol.

## The repair

The symbol arm calls `impl_materialize_global_slot` before reading `C.slots`,
as the self-append arm of `impl_buchar_lower_assign` already did since `6-9`.
For a local, or a global whose slot this frame already holds, the call returns
without emitting anything. The slot then feeds every arm below it unchanged:
the scalar read-modify-write, the complex expansion, and the `5-34` binary
route a string's `+=` takes.

The address is materialised where the first `+=` stands and cached for the
rest of the frame, so a first use inside one branch serves a use after the
join. That is sound because `GlobalAddr` lowers to the global's constant
address rather than an instruction, which is what `ensure_slot` already relies
on for a read.

## Files changed

- `languages/buchar/lowering/src/lower_ops.cpp` - the symbol arm of
  `impl_buchar_lower_aug_assign` materialises a global's slot first.
- `tests/buchar/cases/compile/t1213_aug_assign_module_global_in_def/` - new:
  `main.bu`, `expected.stdout.txt`, `expect_heap_balance`.
- `docs/todo.md` - the entry removed; `1-59` taken out of class L, the wave-1
  A cell and the bullet that scheduled it.
- `docs/references/development/logs/buchar-1-59.md` - this log.

## Generated files regenerated

`bucle gen` for `buchar`, `pascalli` and `bubas` before the first Dev build;
no tracked product changed. `out/docs/phase_index.md`.

## Validated

- Before the repair, on Stable: every global in `t1213` printed its initial
  value - `int`, `int8`, `float`, `string` and `complex`, under each of `+=`,
  `-=`, `*=`, `/=` and `%=` - while the element target `gl[0] += 5` stored.
- After it, Dev, hardcoded and dynamic, `-O 0` and `-O 2`: the probe and the
  original reproduction `local/playground/buchar/6-9/globint.bu` print the
  expected values; a first `+=` inside one branch followed by one after the
  join is correct in all four.
- `ref gn` inside a `def` was probed for the same hazard and is unaffected.
- `test.py run buchar compile --strategy parity --jobs auto --build dev`:
  1294 passed, 0 failed (before `t1213` gained its branch section, which then
  passed its parity-gated golden update).
- Stable rebuilt; `--filter aug_assign --strategy parity --build stable`:
  12 passed, 0 failed, `t1213` among them.
- `python tests/docs/validate_agent_docs.py` and `git diff --check`: clean.

## Remaining risk

- The full Stable suite was not run; Stable compiles the same handwritten
  `lower_ops.cpp`, and its augmented-assignment cases pass.
- PASCALLI and BUBAS suites were not run: the change is in BUCHAR's own
  lowering, which neither links.
- `t1213` is the number the maintainer assigned at review, leaving `t1212`
  free; a parallel BUCHAR branch may still need renumbering at merge.
- Reproductions: `local/playground/buchar/1-59/` (untracked).
