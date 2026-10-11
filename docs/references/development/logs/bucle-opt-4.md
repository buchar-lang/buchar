<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCLE/OPT-4 - SLP over fragment code is measured and kept

**Commit:** `41dfd00a` (2026-10-11)

`BUCLE/OPT-3` froze a fragment's loop decisions and left the SLP vectorizer,
which reads no loop metadata, running over fragment bodies at the program CPU.
It recorded the growth as vector-instruction counts - `bucle_bud_rt` 212 to
423, `bucle_text_rt` 12 to 24, the direct-solver fragments 7 to 19 - charged
them to SLP, and left their cost unmeasured. Found by `BUCLE/OPT-3`.

## The gate

**DG-OPT-4-A: (1), accept SLP over fragment bodies; no mechanism.** Resolved by
the maintainer; the option analysis and the timings are in `docs/visions.md`,
*SLP over fragment code is kept - DG-OPT-4-A*. The evidence that shaped it:

- **Most of the counted growth is not SLP.** OPT-3's `opt -O2` at `x86-64-v3`
  was rerun over the same marked bitcode with SLP and partial unrolling
  switched off one at a time. `bucle_bud_rt`'s doubling is partial unrolling of
  the clang-vectorized CRC table loop in `bud_crc_init` - once per process,
  inlined at 16 sites - which `unroll.runtime.disable` leaves open because its
  trip count is known. `bucle_text_rt`'s is clang's own vectorized loop in
  `text_field_room` inlined into two callers.
- **SLP's real reach is three functions.** In the real `-O 2` objects:
  `lu_factor` 20 `ymm` instructions against 6 without SLP, `chol_analyze` 6
  against 4, `buchar_dynarray_new_shaped` 4 against 2. `bucle_bud_rt`'s object
  code is byte-identical either way (`t935`, `t1037`); `t1100`'s differs only in
  `buchar_dynarray_new_shaped`.
- **It costs and gains nothing measurable.** Timed with SLP skipped on linked
  fragment bodies alone, both builds carrying the same marker, interleaved: LU
  and Cholesky analyse, factor and solve within 1%; `dynarray` churn within its
  own spread of about 2%.
- **`noimplicitfloat` is not an answer at all.** LLVM merges it into the caller
  on inlining (`setOR<NoImplicitFloatAttr>`), so it would switch off both
  vectorizers and vector memory copies in user code.
- **A skip mechanism could not cover every path.** The pass-instrumentation
  callback the measurement used does not reach `--lto`'s link-time half, which
  LLD runs, so `-O 2` and `--lto` would decide a fragment differently.

## The repair

None in behaviour. The record is corrected where it stated the premise: the
`freezeFragmentLoopDecisions` comment, the fragment contract comment in
`CMakeLists.txt`, the standing rule in `engineering_constraints.md` - which now
also says to attribute a fragment's vector growth pass by pass before blaming
SLP - and the middle-end constraint in `buchar-benchmark.md`. DG-OPT-3-A's
closing paragraph points at the new gate.

## Measured

The measurement toggle - a marker attribute on linked fragment definitions and
a `ShouldRunOptionalPass` callback refusing `SLPVectorizerPass` on them, both
behind an environment variable - was built into Dev, used, and removed; the
source is otherwise unchanged. With the marker alone the objects are
byte-identical to the compiler without it.

| Probe | Phase | SLP kept | SLP skipped | ratio |
| --- | --- | ---: | ---: | ---: |
| LU, 120x120 convection-diffusion | analyse, median | 1.146 ms | 1.146 ms | 1.000 |
| | factor, median | 184.8 ms | 185.6 ms | 1.004 |
| | solve, median | 2.857 ms | 2.857 ms | 1.000 |
| Cholesky, 200x200 Laplacian | analyse, median | 18.92 ms | 18.96 ms | 1.002 |
| | factor, median | 270.6 ms | 272.3 ms | 1.006 |
| | solve, median | 13.58 ms | 13.65 ms | 1.006 |
| `dynarray` churn, rank 1 | smallest of 6 | 126.6 ns | 125.9 ns | 0.994 |
| `dynarray` churn, rank 2 | smallest of 6 | 167.2 ns | 163.6 ns | 0.979 |

Solver rows are seven interleaved runs, each the smallest of 15 repetitions;
churn is OPT-3's `dynarray_churn.bu`, 3 000 000 cycles per round.

## Files changed

- `src/compiler/backend/runtime/runtime_fragment.cpp` - the closing paragraph
  of the `freezeFragmentLoopDecisions` comment.
- `CMakeLists.txt` - the fragment contract comment.
- `docs/visions.md` - DG-OPT-4-A; DG-OPT-3-A's closing paragraph.
- `docs/references/development/engineering_constraints.md` - the standing rule
  under *Runtime fragments*.
- `docs/references/phases/buchar-benchmark.md` - the middle-end constraint.
- `docs/todo.md` - the `OPT-4` entry, its gate row and its no-class mention
  removed; the *Worktree plan* rewritten into two-machine packages, with
  `1-67` and `1-68` added to class K and the full-suite planning rule pointed
  at the package run.
- `docs/references/development/logs/bucle-opt-4.md` - this log.

## Generated files regenerated

`bucle gen` for `buchar`, `pascalli` and `bubas` before the first Dev build. No
canonical input or generator changed, so nothing was submitted.
`out/docs/phase_index.md`.

## Validated

- Dev built without warnings three times: at the baseline, with the toggle, and
  with the final source.
- `validate_agent_docs.py` and `git diff --check`: clean.
- No harness suite: the change to compiled source is a comment. The probes'
  outputs agreed between the two variants.

## Remaining risk

- **`--lto` was not measured.** Its link-time half runs SLP as `-O 2` does, so
  the same three functions are expected to differ in the same way.
- **The ad-hoc case compiles covered one text case.** `t1156`, `t905` and
  `t986` need the harness's module paths and were not compiled by hand; the
  timing probes reach the direct-solver fragments instead.
- **Partial unrolling of fragment loops with a known trip count stays open.**
  It is DG-OPT-3-A's deliberate opening for full unrolls, and the one instance
  found is cold; a hot one would be a new finding, not this gate.
- Probes, the toggle patch and the timings: `local/playground/buchar/opt-4/`,
  `local/out/opt-4/`, both untracked.
