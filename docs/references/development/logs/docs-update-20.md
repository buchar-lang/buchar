<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# DOCS/UPDATE-20 - specify the open queue after the 7-2 campaign

**Commit:** `a09ff9b7` (2026-09-05)

A documentation phase with no compiler change. It converts what the closed
sparse campaign left behind into specified, schedulable work, and adds one new
language phase.

**Five phase specifications, four of them replacing a queue entry that had
outgrown DT2's cap.** `buchar-1-26.md` (builtin calls do not reconcile operand
type with runtime signature), `buchar-3-11.md` (complex numbers in the Symbolic
VM), `bucle-harn-12.md` (the compile suite's cost is compilation, not
execution), `bucle-runtime-11.md` (one C runtime under the JIT), and
`buchar-1-27.md` (the `<-` conversion initializer). Each is linked from a capped
entry in `todo.md`; nine decision gates are stated with options and a
recommendation and left open for the maintainer.

**`buchar-7-2.md` deleted.** The campaign closed with `7-2E3`, so its
specification goes by contract step 6 rather than staying as history. Resolved
gates moved to `design_visions_and_plans.md` per DT4, and the campaign's live
residue stays in `todo.md` rewritten as constraints rather than recap - the new
solver-backend rule, the one-header adapter rule, fill-reducing ordering as an
uncoded lever, and ARC registry pressure.

**Sequencing reworked for more than one shape of team.** Eight *exclusion
classes* keyed on a shared write set now carry the collision rule, and two
alternative worktree plans - three worktrees as 2x claude + 1x codex, and two
worktrees as 2x claude - apply it. The classes are the durable half: they
survive a phase landing, where a wave table does not. Column assignment in the
three-worktree plan follows the merge history rather than preference.

**Two defects recorded while probing `1-27`, neither owned by it.** A named type
used as a constructor is waved through by `hook_buchar_validate_call` without
asking whether that type has one: `Count(7)` over `type Count = int` yields `0`
or garbage, and `Grid(src)` over `type Grid = matrix[float, 2, 3]` compiles
clean and segfaults at run time in both the emitted exe and the JIT. `1-27`
refuses a named type for that reason; fixing the hole wants its own code.

**Files changed:** `docs/todo.md`,
`docs/languages/buchar/design_visions_and_plans.md`,
`docs/references/development/phase_index.md`, five files added under
`docs/references/phases/`, one deleted.

**Generated files regenerated:** `phase_index.md`.

**Validated:** `python tests/docs/validate_agent_docs.py` passes;
`git diff --check` clean. The `1-27` analysis was run against the Dev tree -
every constructor spelling in its table, the two defects above, and the
`a<-b` lexing hazard were reproduced rather than reasoned about.

**Remaining risk:** none in the tree. Every phase specified here is gated or
unscheduled, so nothing in it has been implemented or proven beyond the probes
named above.
