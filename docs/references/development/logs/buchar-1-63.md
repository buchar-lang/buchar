<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/1-63 - a default aggregate parameter retains its ARC leaves

**Commit:** `6ccc3486` (2026-10-11)

A default `record`, `tuple` or `variant` parameter is passed by address and
byte-copied into a callee slot, and its ARC leaves stayed the caller's. A
callee that reassigned the global it was passed therefore freed the strings and
lists the parameter still read: `def f(r: R) -> void: g = R(); ...
print(r.name); ::` called as `f(g)` printed reused memory, and a `return r`
over-released. `1-58` closed this for a top-level ARC parameter and left the
aggregate out (DG-1-58-B). Found by `BUCHAR/1-58`.

The recorded reproduction, `1-58/param_record.bu`, printed correctly on the
current build: its field held a literal-backed string. A field built at run
time (`g.name += "efgh"`) reproduced it at `-O 0`, a tuple of a string over-
released at both levels, and the combined case segfaulted on Stable.

## Decision

DG-1-63-A, resolved by the maintainer at this phase's gate and recorded in
`docs/languages/buchar/design_visions_and_plans.md`, *Borrows that hold a
reference*: a retain-only witness walk (A), not a copy-in (B).

## What changed

- **BUCHAR lowering** (`languages/buchar/lowering/src/lower_ops.cpp`,
  `impl_buchar_lower_def_fn`): in the address-passed aggregate prologue, a
  default parameter whose type transitively owns ARC calls the per-type
  element witness with op 1 (retain every leaf, shallowly) and is added to
  `C.ownedValueParams`. Core's scope-exit walk already destroys such a slot
  through the witness (op 2) on every path, including each `return`. A
  `return r` still takes the borrowed path and hands the caller a copy. An
  `own` parameter keeps its copy-in; a `ref` parameter's type is a `Reference`
  and never reaches this path.
- Core is untouched, and both lowering modes reach the same Tier-C code, so
  parity holds by construction.
- A default static-array parameter is not a byte copy: it aliases the caller's
  storage, so a callee's reassignment is visible rather than freed, and it is
  outside this defect.

## Files changed

- `languages/buchar/lowering/src/lower_ops.cpp` - the prologue retain.
- `tests/buchar/cases/compile/t1240_record_param_holds_leaves/` - new:
  `main.bu`, `expected.stdout.txt`, `expect_heap_balance`.
- `docs/languages/buchar/design_visions_and_plans.md` - DG-1-63-A.
- `docs/languages/buchar/implementation_constraints.md` - the uniqueness-proof
  constraint now covers aggregate leaves.
- `docs/todo.md` - `1-63` closed, with its gate row and class-L membership;
  `1-74` and `1-75` added.
- `docs/references/development/logs/buchar-1-63.md` - this log.

## Generated files regenerated

`bucle gen` for `buchar`, `pascalli` and `bubas` before the first Dev build;
no tracked product changed. `out/docs/phase_index.md`.

## Validated

- Before the repair, Stable and Dev, hardcoded, `--heaptrc`: `rec_string.bu`
  printed `--------` at `-O 0`; `tup_string.bu` printed reused memory and
  over-released once at `-O 0` and `-O 2`; `tup_list_f.bu` (a returned tuple
  parameter) over-released twice; the combined case that became `t1240`
  segfaulted at `-O 0` and `-O 2`.
- After it, Dev and Stable, `-O 0` and `-O 2`, under `--heaptrc`: every
  reproduction prints the expected values and is balanced, among them
  `1-58/param_record.bu`, `rec_list.bu` and `tup_list_e.bu`.
- `t1240` covers a record with `string` and `list` leaves whose global the
  callee reassigns, a nested record with a `variant` leaf, a tuple, a `for` over
  a leaf of the parameter, forwarding, returning the parameter, an rvalue
  argument, recursion, an early `return` and an `own` parameter; it passed its
  parity-gated golden update.
- Dev rebuilt without warnings after regeneration;
  `test.py run buchar compile --strategy parity --jobs auto --build dev`:
  1332 passed, 0 failed.
- Stable rebuilt without warnings; `--strategy parity --build stable` over
  `t1240`, `t1218`, `t1239`, `t1048`, `t1127`, `t1133`, `t291`, `t293`,
  `t328`, `t403`, `t408`, `t409` and `ai274`: 13 passed, 0 failed.
- BUCHAR frontend, PASCALLI and BUBAS suites were not run: the change is in
  BUCHAR's own lowering, which neither other language links, and no frontend
  product changed.

## Remaining risk

- Cost: one non-atomic increment and decrement per ARC leaf per call of a
  function taking a default aggregate parameter. No benchmark was timed.
- A caller-side append through a global to a `list` leaf is visible through
  the parameter, by the choice of (A); it is the behaviour a top-level `list`
  parameter already has.
- The top-level `variant` parameter is covered for balance only: a callee
  cannot reassign a global `variant` correctly (`1-74`), so no reproduction
  frees one. The `variant` leaf of a nested record is covered by `t1240`.
- `t1240` builds its tuples from named lists, because a bracket literal as a
  tuple element is never built (`1-75`).
- `t1240` is the next free number, not one the maintainer assigned; a parallel
  BUCHAR branch may need renumbering at merge.
- Reproductions: `local/playground/buchar/1-63/` (untracked).
