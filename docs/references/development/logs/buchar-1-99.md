<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/1-99 - a literal assigned through a reference to a `dynarray` of no constant extent

**Commit:** `b8abb865` (2026-11-15)

**Kind:** fix

**Features:** buchar:data-types.rank-only-array-types, buchar:data-types.ref-an-alias-for-existing-storage

`r = [7, 8]` stopped with `collection conversion length mismatch (source
length=2, target element count=0)` whenever `r` was a `ref[T]` binding whose
referent had no constant extent: a `ref[dynarray[int, n]]` local, and, since
`BUCHAR/5-47`, a `ref v: vector[int]` or `ref v: dynarray[int, ..]` parameter,
whatever array the caller passed. Reproduced on Stable at `51c9d97ca`.

## What changed

The queue entry asked whether the defect was class K (core's literal-assignment
arm) or class L (BUCHAR's reference arm). It is **class L**. Core's arm already
reads the referent's current extents correctly: BUCHAR's write-through arm
passes it the referent's address and type (`BUCHAR/5-33`), and core loads the
array in that slot through `dynarray_dimension_or` as it does for a variable.
It never got that far. `impl_buchar_lower_assign` has two arms that each lower
the RHS themselves, and the reference arm lowered it without the claim the
plain-target path makes first (`BUCHAR/1-14`). Unclaimed, BUCHAR's
array-literal op built an array of its own at the declared extent, 0, and the
`BUCHAR/1-12` length guard trapped on it before core's arm ran.

The same comparison showed a second step the reference arm skipped: the
`BUCHAR/5-26` arm that rebuilds the elements of an `array` of ARC elements on
`a = []`. Through a reference core zeroed the buffer instead, and the next read
of an element dereferenced null: `s = []` through `ref s: array[string, 2]`
was a segfault on Stable. It is the same cause in the same arm, so it is fixed
here.

Both steps are now helpers that both arms call: `buchar_claim_assigned_literal`
and `buchar_empties_arc_static_array` / `buchar_empty_arc_static_array`, moved
out of the plain path unchanged. The reference arm calls them for a
write-through, at the referent's address and type, before it lowers the RHS; a
rebind is untouched. A constant-extent `dynarray` and a static `array` reached
through a reference were not wrong before, but built the literal twice and
released the spare copy at the statement boundary; they now build it once, as
the plain path does.

Surveyed beside it, and unchanged because they were already right: `list` and
`set` through a `ref` parameter (core moves the value the literal op produced,
which is why the claim excludes them), and a field or an element reached
through a reference (`h.v = [...]`, `m[1] = [...]`), which names no reference
symbol and takes the plain path. `sparsearray` and `sparsematrix` have no
bracket-literal form.

## Coverage

- `t1456_ref_literal_runtime_extent`: a `ref[dynarray[int, n]]` local, a
  rank-2 `ref[dynarray[float, n, n]]` local, `ref` parameters of `vector[int]`,
  `dynarray[int, ..]` and `dynarray[int, .., ..]`, a literal that reads the
  referent's old elements, string elements through a parameter and through a
  `let`-bound reference, and a constant-extent referent. On Stable it stops at
  the first assignment with the length mismatch.
- `t1457_ref_empty_literal_arc_array`: `[]` through a `ref` parameter and a
  `ref` local of `array[string, 2]`, and through a parameter of
  `array[list[int], 2]`, each element then read and grown; a non-empty literal
  through the same reference. On Stable it segfaults.

Both carry `expect_heap_balance`, and printed the same lines with a balanced
heap under `bucle run -O 0` and `-O 2`.

## Files changed

- **Language:** `languages/buchar/lowering/src/lower_ops.cpp`.
- **Tests:** the two new cases above.
- **Documentation:** `docs/languages/buchar/implementation_constraints.md`
  (a *Lowering and ARC* rule), the feature catalogue (both cases added to the
  evidence of the two entries named above) and the BUCHAR
  `overview/implementation_status.md` rendered from it; `docs/todo.md` loses
  this phase.

## Generated files regenerated

`bucle gen` ran for BUCHAR, PASCALLI and BUBAS with the Dev `bucle` before the
phase's first Dev build. No canonical JSON or grammar changed, so nothing was
submitted. `render_snippet_docs.py` rewrote the BUCHAR status page;
`out/docs/phase_index.md` and `out/docs/decision_index.md` were regenerated.

## Validated

- Dev and Stable builds: no warnings.
- BUCHAR compile suite under `parity` on Dev, complete, on the final tree:
  1895 passed, 0 failed. An earlier complete run had failed three cases of
  `BUCHAR/1-97` (`err_b0110_bad`, `t1446`, `t1447`) with a syntax error on a
  subnormal or overflowing float literal: the Dev `bucle` that ran the first
  `gen` predated 1-97's AST-setter template and wrote `std::stod` back into the
  generated products. Regenerating with the freshly built Stable `bucle` and
  rebuilding Dev cleared all three; nothing of this phase was involved.
- The two new cases on Stable under `parity`: 2 passed. Before the fix Stable
  stopped `t1456` with the length mismatch and segfaulted on `t1457`.
- Both goldens were written by `test.py update ... --write-missing`, which is
  parity-gated.
- `test.py idempotence --build dev` for BUCHAR, PASCALLI and BUBAS: passed.
- `render_snippet_docs.py --check`, `validate_agent_docs.py`,
  `check_license_headers.py`, `git diff --check`, and the backspace scan of
  both new `.bu` files: clean.
- Not run: the PASCALLI and BUBAS suites, the BUCHAR frontend suite and
  `--deep`. The phase changed one BUCHAR lowering file and no core file,
  grammar or JSON (class L).

## Remaining risk

- **The `5-26` fix went beyond the queue entry.** It is the same arm and the
  same cause, and was a segfault on Stable, so it was fixed here rather than
  queued.
- **The reference arm and the plain path still lower their RHS separately.**
  The two pre-steps are now shared helpers, and the new *Lowering and ARC* rule
  names the obligation, but a third pre-step added to the plain path alone
  would reopen the gap; no check enforces it.
- **No `--deep` run.** A constant-extent `dynarray` and a static `array`
  assigned a literal through a reference now build it once instead of twice,
  so their BIR and LLVM IR change; the complete parity run passed, but a deep
  golden pinning that IR, if one exists, was not compared.
