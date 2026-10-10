<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/6-8 - range checks a loop bound does not prove

**Commit:** `051980a6` (2026-10-11)

`heat2d`'s `step` bounds both loops by `u.dimensions(0)` and checks every
access against `u`'s second extent and both of `v`'s, which its caller chose.
`6-6`'s facts cover only the extent equal to the bound. Every access kept a
branch to `buchar_dynarray_oob`, and the loop stayed scalar. Found by
`BUCHAR/BENCHMARK-2`.

## The gate

DG-6-8-A, resolved by the maintainer before implementation as (B), LLVM's
inductive range check elimination in core's `-O 2` pipeline. The option
analysis is in `docs/visions.md`, *Range checks a loop bound does not prove*.

The evidence was `step`'s unoptimized IR from the Stable compiler, re-run
through `opt`. At `default<O2>` the three `j`-axis checks and two `i`-axis
checks survived, already rewritten to `j == smax(extent, 1)` form. Of IRCE's
placements, only the peephole extension point saw the checks while they still
read `j < extent`, and there it changed nothing until `LoopRotate` ran first.
With rotation it constrained the inner loop only: its static profitability
estimate refused the outer loop (`-irce-min-eliminated-checks` passes at 1, not
at 2), so the `i` checks stayed in the inner loop, behind the `j` checks where
trivial unswitching cannot reach them, and nothing vectorized.
`-irce-skip-profitability-checks` constrained both, and with an x86 target the
main loop vectorized.

Linked by a target-aware `clang -O2 -march=x86-64-v3`, smallest of 5:

| n | C++ | before | IRCE | every access unchecked |
| --- | --- | --- | --- | --- |
| 300 | 3.3 ms | 12.1 ms | 3.6 ms | 3.4 ms |
| 1000 | 66 ms | 158 ms | 60 ms | 67 ms |

Option (C), versioning in lowering, reached the unchecked column at about
1.25x the code, but lowering has never emitted a body twice.

## The repair

`registerRangeCheckElimination` in `opt_pipeline.cpp` registers a peephole
callback that, at speedup level 2 and above, adds `LoopRotate` through a
function-to-loop adaptor and then `IRCEPass`. Both `runMiddleEndPipeline`, which
`bucle compile` and `bucle run` share, and `runLtoPreLinkPipeline` call it; the
link-time half of LTO is LLD's pipeline and takes no extension.

`skipRangeCheckProfitability` sets `irce-skip-profitability-checks` once per
process, from a function-local static, through `cl::Option::addOccurrence` on
the registered option, which needs no cast to its type. In LLVM 22
`getRegisteredOptions` is a `DenseMap`, so the key is `first`. Nothing else in
BUCLE parses LLVM's command line, so nothing else can set the option a second
time.

## Measured

`heat2d` built by the Stable compiler (before) and the Dev compiler (after),
smallest of 5, beside the C++ lane at its driver flags:

| n | C++ | `-O 2` before | `-O 2` after | `--lto` before | `--lto` after |
| --- | --- | --- | --- | --- | --- |
| 300 | 3.2 ms | 12.1 ms | 8.5 ms | 11.0 ms | 3.6 ms |
| 1000 | 57 ms | 162 ms | 134 ms | 150 ms | 67 ms |

Output is identical in every build. `-O 2` stays scalar because the per-module
middle end has no target (`BUCLE/OPT-2`); `--lto`'s link-time half has one.
`step` grows from 190 to 479 lines of optimized IR.

## Files changed

- `src/compiler/backend/llvm/opt_pipeline.cpp` - `skipRangeCheckProfitability`,
  `registerRangeCheckElimination`, and their calls in both pipelines.
- `include/bucle/compiler/backend/llvm/opt_pipeline.hpp` - the
  `runMiddleEndPipeline` comment.
- `tests/buchar/cases/compile/t1223_dynarray_stencil_range_checks/` - new,
  heap-balanced: a five-point stencil over three shapes in `int` and `float`, a
  guarded bound past the second extent (post-loop), a guarded negative offset
  (pre-loop), and a stencil that runs no iteration. Expected values were
  computed in Python, independently of the compiler, and IRCE split every
  function in the case.
- `tests/buchar/cases/compile/t1224_dynarray_stencil_range_check_fails_in_place/`
  - new, runtime error: a stencil writing past `v`'s second extent prints five
  results and then fails at `v[1, 6]`, as the Stable compiler's checked loop
  does. An entry check would print nothing.
- `docs/visions.md` - DG-6-8-A.
- `docs/todo.md` - the `6-8` entry, its class-L membership, its wave row, gate
  mention and notes removed; the `matmul` sentence rewritten; the `BUCLE/OPT-2`
  entry given `heat2d`'s measurement and the constraint that a rebuilt
  `PassBuilder` keeps the registration.
- `docs/references/phases/buchar-benchmark.md` - the bounds-check constraint
  rewritten as it now stands; `matmul` waits for `BUCLE/OPT-2` alone.
- `docs/references/development/logs/buchar-6-8.md` - this log.

## Generated files regenerated

`bucle gen` for `buchar`, `pascalli` and `bubas` before the first Dev build. No
canonical input or generator changed, so nothing was submitted.
`out/docs/phase_index.md`.

## Validated

- Before, on Stable at `-O 2`: `step` kept four `buchar_dynarray_oob` branches
  in its inner loop; `t1224` printed five results and failed at `v[1, 6]`.
- After, on Dev: `t1223` matches the Python values line for line, compiled and
  under `bucle run`; `t1224` prints the same five results and the same error,
  compiled and under `bucle run`.
- New cases: golden updates passed their parity gate.
- Dev, `--strategy parity`: BUCHAR compile 1310, BUCHAR frontend 201, PASCALLI
  compile 264, PASCALLI frontend 79, BUBAS compile 145, BUBAS frontend 30 - all
  passed, 0 failed. No existing golden changed, PASCALLI's deep LLVM ones
  included.
- Stable rebuilt: BUCHAR compile parity 1310; BUCHAR frontend 201, PASCALLI
  compile 264, PASCALLI frontend 79, BUBAS compile 145, BUBAS frontend 30
  hardcoded - all passed, 0 failed.
- Dev and Stable build without warnings. `check_runtime_abi.py` (546 described
  symbols agree with the 542-symbol baseline), `check_runtime_fragments.py`,
  `validate_agent_docs.py` and `git diff --check`: clean.
- Compile time, Stable against Dev, three compiles each of `heat2d` and the
  three longest BUCHAR cases: -1% to +6%, within the noise of the measurement.

## Remaining risk

- **A process-wide LLVM option.** `irce-skip-profitability-checks` is set for
  the whole process. If a later LLVM renames it, the lookup finds nothing and
  IRCE silently falls back to its estimate, which refuses the outer loop of a
  nest. No test observes optimized IR, so only a benchmark would notice.
- **Code size.** Every loop with an inductive range check is cloned into pre-,
  main and post-loops, in all three languages. `step` grows 2.5x; no binary-size
  budget exists to catch growth elsewhere.
- **The peephole callback runs at every peephole point** of the `-O 2`
  pipeline, including after vectorization. Compile time measured flat on four
  programs; a large loop-heavy module was not measured.
- **`-O 2` stays scalar** until `BUCLE/OPT-2` gives the per-module pipeline a
  target. `heat2d` gains 17-30% at `-O 2` and reaches 1.1-1.2x C++ only through
  `--lto`.
- **Shapes IRCE does not recognise** keep their checks: an index that is not
  an affine function of the induction variable, or a loop that is not in
  canonical form. Not surveyed beyond `heat2d` and the two cases.
- Case numbers `t1223` and `t1224` are free in this worktree and in
  `integration` at the time of writing.
- Reproductions: `local/playground/buchar/6-8/` (untracked); IR experiments and
  timings in `local/out/6-8/`.
