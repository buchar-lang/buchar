<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# DOCS/UPDATE-15 - revise the BUCHAR/1-18 roadmap for an implementing agent

**Commit:** `493fb3b0` (2026-08-19)

Rewrote the BUCHAR/1-18 specification after a critical review against the live
compiler. Four decisions were resolved and recorded as contract: a bitcode-first
I/O runtime with its payload boundary deliberately inverted relative to 5-8b;
one neutral core `TypeKind::Resource` instead of five library handle kinds; a
method-first API that holds core growth to nine `BuiltinKind` entries instead of
twenty-three; and a named `1-18Z` prerequisite slice for the harness working
directory, since a compiled case executable runs with the repository root as its
working directory and would otherwise write into the worktree and collide across
parallel and cross-mode runs.

A second pass aligned the phase with the new deployment and runtime-ownership
concept: the I/O runtime declares no mutable process-wide state, so it neither
waits on the single-runtime-state migration nor accrues debt against it; new
runtime symbols take the versioned `buchar_rt_v1_*` prefix; one platform block
owns every CRT call; and the bitcode stays a 5-8b-style one-off until the
fragment mechanism exists.

Added a `Wiring reference` (W1-W8) recording what an agent starting cold would
otherwise rediscover: the complete core edit set for a new `TypeKind` and the
`-Wswitch`-is-off trap that makes a missed switch silent; the six hand-edited
sites for one free builtin; the `builtin_type_kind` trap that would put language
names back into core; the bitcode build wiring and its CRT specifics; the
runtime-materialization ordering that lets C code call the ARC glue directly;
method-dispatch sites; the harness constraints; and golden mechanics.

**Files changed** — `docs/references/phases/buchar-1-18.md`; the BUCHAR design
document, which gains an `Input and output` section carrying the DG-1-18-A and
DG-1-18-D through DG-1-18-G rationale and rejected options; and this record.

**Generated files regenerated** — `docs/references/development/phase_index.md`.

**Validated** — `python tests/docs/validate_agent_docs.py` passes; ASCII-only
and width conventions checked. No compiler build or language harness was
required for documentation-only work.

**Remaining risk** — DG-1-18-B and DG-1-18-C remain open and block
implementation. Two claims in the new specification are reasoned from the code
but not spiked: `ref` in a method argument position parses but has no existing
user, and `stdio.h` in embedded bitcode is unproven because the linear-algebra
kernels include only `stdlib.h` and `string.h`. The BUCHAR/1-18 queue entry and
its gate-table rows land with the following commit, because `docs/todo.md` is a
shared queue file that this phase and BUCLE/RUNTIME both edit.
