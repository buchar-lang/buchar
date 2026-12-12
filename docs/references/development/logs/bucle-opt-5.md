<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCLE/OPT-5 - IRCE splits a triangular loop nest

**Commit:** `6ff76a43` (2026-10-15)

IRCE, added to `-O 2` by `BUCHAR/6-8`, split no loop whose start is an
enclosing loop's induction variable: `for k: for j in range(k + 1, n)` kept
every range check. With three levels, as in `lu`'s `factor_inplace`, the row
update vectorized only over the trip count both exits allowed and left 1 to 16
checked elements of every row to a scalar loop with no 4-wide step. Found by
`BUCHAR/BENCHMARK-6`.

## The gate

None. The todo entry set the gate at a change to how lowering emits a range
check; the repair is confined to `src/compiler/backend/llvm/opt_pipeline.cpp`.

## The cause

The probes `BENCHMARK-6` left in `local/playground/buchar/bench6/irce/` are
on the other machine, so three were rewritten there: the triangular nest
(`tri`), the same nest over `range(n)` (`rect`), and a single loop over
`range(k + 1, n)` with `k` a parameter (`param`). Their `-O 0` IR went through
`opt` with the `-O 2` pipeline and IRCE at the peephole point, as
`registerRangeCheckElimination` builds it, with `-irce-print-range-checks`,
`-irce-print-changed-loops` and `-print-before=irce`. The `opt` build has no
assertions, so IRCE's bail-outs were read from its source in the LLVM tree.

- IRCE recognised `tri`'s inner check - `Begin: {1,+,1}<%for.body1>`,
  `End: %7` - and never constrained the loop. `rect`'s and `param`'s were
  constrained.
- The first peephole round is `buildModuleSimplificationPipeline`'s global
  cleanup (`PassBuilderPipelines.cpp`, `GlobalCleanupPM`), which runs before
  the inliner. There the checks were still calls to `buchar_dynarray_at2`, and
  the only branch IRCE could read as a range check on `k` was the inner loop's
  entry guard `k + 1 < n`. It split the outer loop by it, and in the main outer
  loop folded the guard to `true`.
- In the next round the check was inlined, and `LoopConstrainer`'s
  `isSafeIncreasingBound` needs exactly the folded fact: that the inner loop is
  entered with its start below its bound. Nothing else proved it.
- `rect`'s inner guard is `0 < n`, invariant in the outer loop, so it was not a
  range check on `k`; `param` has no outer loop.

## The repair

`registerRangeCheckElimination` skips the first peephole round of each
pipeline it builds, and in every later round runs `LoopRotate` and `LICM`
(through one MemorySSA loop adaptor), then `EarlyCSE`, then IRCE.

- **Which round is first.** In LLVM 22 every pipeline `runPipeline` builds -
  the per-module default, ThinLTO pre-link and full LTO pre-link - reaches the
  global cleanup round before any function simplification pipeline is built,
  under both the CGSCC and the module inliner. The callback counts its own
  invocations, which is the only identification a peephole callback is given;
  the later rounds come before `IndVarSimplify` (line 641 against 701), so they
  still see `i < extent`.
- **Why `LICM` and `EarlyCSE`.** Skipping the round alone - variant A below -
  left a loop bounded by `range(a.dimensions(0))` and checked against another
  array unsplit: at the first post-inline round the bound is reloaded in the
  latch, because the pipeline's own `LICM` comes later. `LICM` hoists it, and
  `EarlyCSE` merges it with the entry guard's read of the same field, without
  which IRCE cannot prove the loop entered below its bound. Before this phase
  the pre-inline round's rotation happened to give the same result.

Three variants were built into Dev and surveyed over the whole compile corpus -
1262 programs of the three languages, `-O 2`, IRCE clones per function counted
against the unchanged compiler, which had 177:

| Variant | Clones | Functions gaining | Functions losing |
| --- | ---: | ---: | ---: |
| A: skip IRCE and `LoopRotate` in the first round | 308 | 58 | 10 |
| B: skip IRCE only, rotate in the first round | 203 | 17 | 9 |
| C: A, plus `LICM` and `EarlyCSE` ahead of IRCE | 321 | 65 | 5 |

B kept `t1295`'s `factor_inplace` at 3 clones of 10 and lost `t1296`'s split
entirely. C was kept. Of its five losses, `t1205`'s `main` no longer inlines
`sum_after_shrink`, so has no loop; the other four (`t1088`'s `main`,
`t1182`'s `subtract`, `t1204`'s `add`, `t1208`'s `scale`) drop one redundant
post-loop, and each has fewer calls to `buchar_dynarray_oob` after than before
(25 against 40, and 1 against 2 or 3), with the same vector code. Every
change is in a BUCHAR program; no PASCALLI or BUBAS function moved.

## Measured

`tri` after: a 16-wide vector loop, a 4-wide vector epilogue and an unchecked
scalar remainder with one exit, the shape clang gives the C++ lane; the checked
post-loop runs only past an extent.

`lu`, smallest of 200 trials, before the Stable compiler and after the Dev one:

| n | C++ | before | after |
| ---: | ---: | ---: | ---: |
| 30 | 2.3 µs | 3.1 µs (1.35x) | 2.6 µs (1.13x) |
| 50 | 8.4 µs | 10.9 µs (1.30x) | 9.2 µs (1.10x) |
| 100 | 56.7 µs | 64.5 µs (1.14x) | 59.9 µs (1.05x) |
| 200 | 420.6 µs | 443.4 µs (1.05x) | 429.4 µs (1.02x) |
| 500 | 8.02 ms | 8.16 ms (1.02x) | 7.98 ms (1.00x) |

Every cross-language BUCHAR lane, built by the unchanged and the final compiler,
interleaved, smallest of five rounds; every answer agrees between the builds:

| Program | Change | Program | Change |
| --- | ---: | --- | ---: |
| `lu` 30 | -18.8% | `heat` 100 | -9.9% |
| `lu` 50 | -18.0% | `heat` 300 | -1.5% |
| `lu` 100 | -8.0% | `heat_units` 300 | -3.3% |
| `lu` 300 | -1.0% | `dijkstra` 500 | +1.6% |
| `lu` 1000 | +0.6% | `matmul` 300 | +0.6% |
| `nbody` 10^6 | -0.9% | `matmul_operator` 300 | -0.3% |
| `pi` 10^4 | -0.2% | `mandelbrot` 1000 | +0.1% |
| `interpreter` 10^5 | +0.2% | `spectralnorm` 1000 | 0.0% |
| `jacobian_hand` 100 | +0.2% | `jacobian_symbolic` 100 | +0.3% |

Compile time, smallest of five, `--emit exe -O 2`: `lu` 0.43 s to 0.52 s, and
its executable 98 816 to 104 448 bytes; `matmul` -3%; `t1087`, `t1024` and
`t1118`, the three longest BUCHAR cases, +0.9% to +4.9%. `factor_inplace` grows
from 181 to 1575 lines of optimised IR.

The `lu` record, `results/i7-10700.json`, was re-recorded on the machine that
made it, at its defaults: 1.08x C++ at `n = 100` (was 1.12x), 1.02x at 300
(0.89x, against an unusually slow C++ trial), 0.98x at 1000 (1.00x).

## Files changed

- `src/compiler/backend/llvm/opt_pipeline.cpp` - the first-round skip, `LICM`
  and `EarlyCSE` ahead of IRCE, their includes, and the comment.
- `tests/buchar/cases/compile/t1295_dynarray_triangular_range_checks/` - new,
  heap-balanced: running sums over a strict upper triangle checked against a
  wider second extent, a lower triangle whose inner loop ends at the outer
  index, LU of a product of integer factors over `matrix[float]` that factors
  back to them exactly (and a 1 x 1 one), and a guarded bound past the extent
  (post-loop) and a guarded negative offset (pre-loop) in triangular form.
  Expected values were computed in Python independently of the compiler; the
  unchanged compiler split none of `upper_prefix`, `lower_weighted` and
  `factor_inplace`, the final one splits every function.
- `tests/buchar/cases/compile/t1296_dynarray_triangular_range_check_fails_in_place/`
  - new, runtime error: row `k` reads `u[k, j + k]`, so row 0 prints whole and
  row 1 prints three values before `u[1, 6]` stops the program, in both
  compilers.
- `tests/runtime/program_instruction_baseline.json` - re-recorded, 276
  mnemonics, +9 -1; below.
- `benchmarks/cross_language/lu/results/i7-10700.json` and its `content/` -
  re-recorded and regenerated.
- `benchmarks/cross_language/lu/README.md` - what the loop compiles to, and
  what is left of the gap.
- `docs/languages/buchar/authoring/benchmarks/cross_language/09_lu_master.md`
  and the rendered `docs/languages/buchar/benchmarks/cross_language/lu.md` -
  where the time goes.
- `docs/visions.md` - DG-6-8-A's fourth wiring fact.
- `docs/references/development/engineering_constraints.md` - the IRCE
  constraint: the first round, `LICM` and `EarlyCSE`, and what an LLVM upgrade
  must re-check.
- `docs/references/phases/buchar-benchmark.md` - the triangular-nest constraint
  as it now stands; `OPT-5` out of the re-record recommendation.
- `docs/todo.md` - the entry removed; the reproduction-directory rule's
  example no longer names this phase.
- `docs/references/development/logs/bucle-opt-5.md` - this log.

## The instruction baseline: +9, -1

The default audit passed unchanged. `--lto thin` and `--lto full` each failed on
mnemonics new to the vocabulary, and the unchanged compiler, built into Dev for
the comparison, emits none of them in the same programs. Each was read by its
bytes; all are VEX-encoded, and the EVEX scan found no `0x62` in any
configuration:

| Mnemonic | Encoding | Extension | Where |
| --- | --- | --- | --- |
| `vpmaskmovq` | `c4 c2 fd 8e` (ymm store) | AVX2 | ThinLTO, `t1223`'s `grid`, `t1295` |
| `vmaskmovpd` | `c4 82 75 2d` (ymm load) | AVX | FullLTO, `main`, `t827_axpby_into` |
| `vpacksswb` | `c5 e9 63` | AVX | FullLTO, `main`, `t827` |
| `vpandn` | `c5 fd df` (ymm) | AVX2 | FullLTO, `main`, `t827` |
| `vpinsrb` | `c4 e3 61 20` | AVX | FullLTO, `main`, `t827` |
| `vpmovmskb` | `c5 79 d7` (xmm) | AVX | FullLTO, `main`, `t827` |
| `vperm2i128` | `c4 43 25 46` | AVX2 | FullLTO, `main`, `t1223` |
| `vpunpckhqdq` | `c4 41 2d 6d` (ymm) | AVX2 | FullLTO, `main`, `t1223` |
| `vunpckhpd` | `c4 41 11 15` (xmm) | AVX | FullLTO, `main`, `t1122_film_one_range_and_budget` |

They are the masked loads and stores and the lane shuffles of loops that are
now split and vectorized. Removed: `vcmpeq_uqsd`, which the unchanged
compiler's default build emits and no configuration emits now.

## Generated files regenerated

`bucle gen` for `buchar`, `pascalli` and `bubas` before the first Dev build; no
canonical input or generator changed, so nothing was submitted.
`benchmarks/generate_content.py` (only `lu`'s content changed; the SVGs it
rewrote with LF endings elsewhere were returned to CRLF and are unchanged).
`tests/docs/render_snippet_docs.py` (only `lu.md` changed).
`out/docs/phase_index.md`.

## Validated

- Before, on the unchanged compiler: `tri`'s inner loop kept its check as a
  second exit; `t1295`'s three triangular functions had no IRCE clone.
- New cases: both golden updates passed their parity gate; `t1295` matches the
  Python values line for line at `-O 2` and `-O 0` and on Stable.
- Dev, `--strategy parity`, on the final pipeline: BUCHAR compile 1389, BUCHAR
  frontend 201, PASCALLI compile 272, PASCALLI frontend 79, BUBAS compile 146,
  BUBAS frontend 30 - all passed, 0 failed. No existing golden changed.
- Stable rebuilt with the repair, `--strategy hardcoded`: BUCHAR compile 1389,
  BUCHAR frontend 201, PASCALLI compile 272, PASCALLI frontend 79, BUBAS
  compile 146, BUBAS frontend 30 - all passed, 0 failed.
- `check_program_target.py` on Dev: `--write-baseline` exit 0, 276 mnemonics,
  7 import sets, 42104 unwind entries; then the default audit (260 mnemonics),
  `--lto thin` (258) and `--lto full` (267), each exit 0, all pinned.
- `check_runtime_fragments.py`: the mechanism holds. `check_runtime_abi.py`: 560
  described symbols agree with the 556-symbol baseline.
- Dev and Stable build without warnings. `git diff --check`: clean.
  `validate_agent_docs.py`: one error, not this phase's - `bucle-lower-3.md`
  still says **Commit:** `pending` for `457438da`, this branch's base, which
  `sync_log_metadata.py` would fill in. That is the maintainer's pass after
  `LOWER-3` merges, so it was left alone.

## Remaining risk

- **The first round is identified by order.** A peephole callback is told
  nothing about where it runs. If a later LLVM adds a peephole invocation ahead
  of the global cleanup, or moves the cleanup after the inliner, the wrong round
  is skipped and nothing fails: `t1295` and `t1296` test results, not the split.
  The engineering constraint names the check to make on an upgrade. A PGO
  pipeline adds a pre-inliner with its own peephole round; BUCLE builds none.
- **No test observes optimized IR**, as 6-8 recorded. A regression of this
  repair shows only in a benchmark or in the IR.
- **More passes at every post-inline peephole round.** `LICM` and `EarlyCSE`
  run three times more per function at `-O 2` and above; the three longest
  BUCHAR cases compile up to 5% slower. A large loop-heavy module was not
  measured.
- **Code size.** Every loop of a nest is split, the outer ones by the guards of
  the loops inside: `factor_inplace` is 8.7x its unsplit IR, `lu.exe` 5.7%
  larger. No binary-size budget exists.
- **The short-row gap is not explained.** `lu` is 1.10x C++ at `n = 50` and
  1.05x at 100 after; the remainder was not taken apart.
- **The phase ran away from its reproduction.** The machine-placement rule
  sends a phase to the machine holding its probes; these were rewritten here
  instead, in `local/playground/buchar/bench6/irce/` (untracked), with the
  survey, A/B and IR experiments in `local/out/opt-5/`.
- Case numbers `t1295` and `t1296` are free in this worktree and were the next
  numbers after its high-water mark; the parallel worktree is on `MSVSC`.
