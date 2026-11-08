<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# DOCS/UPDATE-40 - Schedule the phases that remove knucleotide's measured costs

**Commit:** `14edfaef` (2026-11-08)

knucleotide is the cross-language benchmark where BUCHAR trails C++ most:
2.67x at 100 000 bases and 2.14x at 1 000 000 on the record machine. An
analysis run before any phase owned it profiled both lanes, then priced each
cost by editing the BUCHAR lane's own `-O 2` IR, relinking it with the
toolchain's clang, and timing every k. It found six costs, all of them
allocation or probing rather than the hash table. In order of size: a two-block
heap string built for every lookup key, the CRT heap's cost per call, the
string's second block, the staging copies in `buchar_assoc_insert`, the second
probe after `contains`, and the indirect key-witness call. Removing all six in
the IR put BUCHAR at 0.4x C++ at 1M and 0.9x at 100k. The measurements, the
method and the reproduction are in the `BUCHAR/5-41` specification.

The maintainer asked for every measured cost to be removed in fewer, larger
phases. They are two, split along the part boundary, because a phase has one
part:

- **`BUCHAR/5-41`** owns everything between an `assoc` operation and its table:
  the lookup string, the second probe, the staging copies and the witness call.
  Classes R and L.
- **`BUCLE/ARC-UPGRADE-1`** owns what every string and small ARC object costs
  in all three languages: the string's second block and the allocator. It ends
  with the benchmarks re-recorded. Classes A, which is new, and S.

Both are wide and a package admits one wide member, so they run in sequence in
machine 1's empty column, `5-41` in P1 and `ARC-UPGRADE-1` in P2. Machine 1
holds the reproduction. `5-41` goes first for its larger gain, its single
language and its narrower gates. The maintainer assigned both codes; the first
choice for the BUCHAR phase, `5-40`, was already taken by commit `2ac70fa8a`,
and `5-41` was confirmed free in the regenerated index.

## Files changed

- `docs/todo.md`: queue entries for `BUCHAR/5-41` under *BUCHAR* and
  `BUCLE/ARC-UPGRADE-1` under *BUCLE infrastructure*; `5-41` active in classes
  R and L, `ARC-UPGRADE-1` in S and in a new class A for the core allocation
  path, which no class covered, with a note that it may enter B and owes the
  full suite; machine 1's reproduction, the two phases in P1 and P2 with their
  wide members and gates, and the reason for the order in the worktree plan;
  four open gates in *Development decision gates*.
- `docs/references/phases/buchar-5-41.md`: the specification, with the
  measurements and the counterfactual method.
- `docs/references/phases/bucle-arc-upgrade-1.md`: the specification.
- `docs/references/development/logs/docs-update-40.md`: this completion record.

## Generated files regenerated

- `out/docs/phase_index.md`, with `python tests/docs/generate_phase_index.py`.
  No language products require regeneration.

## Validated

- `python tests/docs/validate_agent_docs.py`: passed, exit 0.
- `git diff --check` on `docs/todo.md`, and a trailing-whitespace and CR scan of
  the three new files: clean.
- `BUCHAR/5-41` and `BUCLE/ARC-UPGRADE-1` appear in no commit subject, ref, log
  or tracking document before this change.
- No compiler build or harness run: the change is documentation only. The
  measurements it records were taken on a Dev build at `86e4b976c`.

## Remaining risk

- **The targets are counterfactual.** Each IR edit removed a cost in the one
  program measured; an implementation must keep every other program correct,
  and its gain may be smaller. The two smallest effects, the second probe and
  the witness call, are 4-6%, inside the swing code placement alone can cause,
  so their exit criterion is structural rather than timed.
- **Four gates are open.** DG-5-41-A and -B must be answered before machine 1
  starts P1, and DG-ARC-UPGRADE-1-A and -B during P1. An answer other than the
  recommended one can change a phase's classes, as the gate table says.
