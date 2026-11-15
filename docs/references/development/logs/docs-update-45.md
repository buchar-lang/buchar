<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# DOCS/UPDATE-45 - split the rank-only `dynarray` out of BUCHAR/1-96, and file the JIT-lane harness defects

**Commit:** `dad304b3` (2026-11-15)

**Kind:** other-maintenance

**Features:** none

An unscheduled phase, opened on the branch `claude/BUCHAR/1-95B` while checking
the merge of four branches at `91b625ec9`. No source changed.

- **No failing case.** On the Stable build the BUCHAR compile suite under
  `parity` was 1867 passed and the frontend suite 206. `test.py diagnose`
  reported `BUCHAR compile | FAIL (1)`, and the `1` is the suite's exit code,
  not a count (`commands/diagnose.py`). The two cases behind it,
  t1429 and t981, timed out in the heap-balance probe under `--jobs auto` and
  passed alone; the maintainer's repeated run passed.
- **`BUCHAR/1-98`** (fix, no class) records two defects the JIT lane shows and
  `diagnose` never runs. The harness drops one leading stdout line per
  compile-log line, but `bucle run` writes warnings to stderr, so t1143, t1222
  and t1232 fail every time under `--execution jit`. And the JIT runs from the
  worktree root, so the `rbe_17_*` and `rbe_18_*` cases leave nine files there.
- **`BUCHAR/5-47`** (feature-implementation, classes G and H) takes the
  rank-only `dynarray`, `vector` and `matrix` from 1-96's U4. Gate DG-5-47-A
  was resolved on 2026-11-15 to options A and D: one whole-axis `..` per axis
  (`dynarray[float, .., .., ..]`), and bare `vector[T]` and `matrix[T]`. The
  record is in `docs/languages/buchar/decisions.md`, with the survey of how
  other languages spell a rank and the measured blast radius of the rejected
  option C, a bare number as the rank. Specification:
  `docs/references/phases/buchar-5-47.md`.
- **`BUCHAR/5-46`** (deferred, classes G and H) holds option B, a named rank
  (`dynarray[T, rank = 3]`), which waits because `rank` would become a
  reserved word.
- **`BUCHAR/1-96`** keeps U1-U3 and `at` as a name. DG-1-96-B now covers only
  the reserved words, and the queue entry notes it cannot share a package with
  5-47, with which it shares class H.

## Files changed

`docs/todo.md` (the 1-98 and 5-47 queue entries, the 1-96 entry, classes G and
H, the deferred table), `docs/references/phases/buchar-1-96.md`, new
`docs/references/phases/buchar-5-47.md`,
`docs/references/phases/deferred.md` (5-46),
`docs/languages/buchar/decisions.md` (DG-5-47-A).

## Generated files regenerated

`out/docs/phase_index.md` and `out/docs/decision_index.md`.

## Validated

The Stable build, configured and built with no warning; the BUCHAR suites and
`diagnose` as above; the BUCHAR compile suite under `--execution jit`, 1852
passed, 4 failed (the three 1-98 cases and a t1429 timeout that passes alone),
11 skipped. `decision_routes.py --check`, `validate_agent_docs.py`,
`git diff --check`.

## Remaining risk

- Three rules of the 5-47 specification go beyond the resolved gate and await
  the maintainer: mixing `..` with extents is refused, the constructor form
  `dynarray[T, .., ..](src)` is refused, and a diagnostic writes a placeholder
  axis as `..`.
- 5-47 is put in class G, whose listed write set does not name
  `buchar_types.bg`, because every grammar change regenerates the same parser
  products.
