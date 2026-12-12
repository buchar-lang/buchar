<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCLE/OPT-3 - a fragment's loops keep the decisions clang made for them

**Commit:** `c4d001d8` (2026-10-11)

`BUCLE/OPT-2` gave the `-O 2` middle end the program CPU, and the middle end
re-optimizes every C fragment body linked into a module. A loop clang had kept
scalar for generic x86-64 was tried again with AVX2 costs, and a loop clang had
runtime-unrolled was unrolled again. The rank product in
`buchar_collections_rt.c`, one to three iterations, gained an 8-wide vector
body, its guards and a second unroll in `buchar_dynarray_len`,
`_arc_destructor`, `_clone` and `_resize_nd`. Found by `BUCLE/OPT-2`.

## The gate

**DG-OPT-3-A: (2), core marks every fragment loop with clang's decision when it
links the fragment, for vectorization and runtime unrolling both.** Resolved by
the maintainer; the option analysis and the `chol_solve` measurement are in
`docs/visions.md`, *A fragment's loops are decided once - DG-OPT-3-A*. The
evidence that shaped it:

- Run through `opt -O2` at `x86-64-v3` with its target attributes stripped, as
  the link strips them, the fragment bitcode gained nine vector loops: six in
  `buchar_collections_rt`, two rank loops in `bucle_bud_rt`, and the
  permutation gather in `chol_solve`.
- The loop pragma the queue entry proposed did not hold: clang runtime-unrolls
  the rank loop by 8, and the remainder loop it creates does not inherit the
  hint, so the middle end vectorized the remainder.
- `chol_solve`'s gather, timed alone with both builds spliced into one driver:
  within 1% on chain and band factors, 4.8% faster vectorized only on a
  diagonal factor where the gather is most of the work.
- Vectorizer hints alone left the rank loop re-unrolled, 146 IR lines against
  clang's 83; `unroll.runtime.disable` brought it to 74. The maintainer
  approved freezing runtime unrolling with vectorization.
- The SLP vectorizer reads no loop metadata. Its re-packing of straight-line
  fragment code is recorded as `BUCLE/OPT-4`, by the maintainer's decision.

## The repair

`runtime_fragment.cpp` gains `freezeFragmentLoopDecisions`, called beside
`stripFragmentCompileAttributes` on every function a fragment link brings in.
It builds a dominator tree and `LoopInfo` for the function, and for each loop:

- with no vectorization decision - no `isvectorized`, no `vectorize.*` or
  `interleave.*` hint - adds `llvm.loop.vectorize.width 1` and
  `llvm.loop.interleave.count 1`;
- with no unroll decision and no `unroll.runtime.disable`, adds
  `llvm.loop.unroll.runtime.disable`.

The new loop ID comes from `makePostTransformationMetadata`, which keeps every
other attribute. A loop clang vectorized, a remainder clang marked
`unroll.disable`, and a source `#pragma clang loop` are left as they are. A
body an IRBuilder definer fills later is still empty at link time, so generated
runtime code keeps the whole middle end. `LoopInfo` rather than clang's
`!llvm.loop` attachments, because in `buchar_collections_rt` it finds 66 loops
where 61 carry one.

`linkRequiredRuntimeFragments` is the only place a fragment body enters a
module, so the rule covers `compile`, `run`, both modes, every pass of the
runtime materializer and the inlinable copies in program modules; the hints
reach `--lto`'s bitcode with the bodies. No CMake change: `LoopInfo` and
`LoopUtils` arrive with `Passes`.

`check_runtime_fragments.py` gains check 10. It builds four BUCHAR probes with
`--lto=full`, whose `program_runtime.obj` is bitcode from the same pipeline
builder, and refuses a fragment-defined function holding more `vector.body`,
`.epil.`, `.prol.` or `unroll_iter` blocks than the fragment's own bitcode,
which carries no block names. Against the pre-change compiler it reports 20
functions across all four probes; against the change, none.

## Measured

Stable, the pre-change tree, against Dev, each lane's output identical between
the two, interleaved:

| Program | Stable | Dev | Dev/Stable |
| --- | ---: | ---: | ---: |
| small `dynarray` rank 1: create, resize, iterate, release | 137.7 ns | 125.0 ns | 0.908 |
| small `dynarray` rank 2: the same | 179.9 ns | 165.3 ns | 0.919 |
| `chudnovsky`, 100 000 digits, median of 14 | 0.529 s | 0.524 s | 0.992 |
| `chudnovsky`, 100 000 digits, smallest of 14 | 0.521 s | 0.518 s | 0.993 |

The `dynarray` rows are smallest of six rounds of
`local/playground/buchar/opt-3/dynarray_churn.bu`, 3 000 000 cycles each.
`chudnovsky` recovers less than the 3-5% `OPT-2` attributed to these functions:
today's Stable reaches 0.521 s, inside the 0.50-0.52 s `OPT-2` recorded before
its change, so part of that figure was the day rather than the code.

In the `chudnovsky` runtime object the four rank functions shrink from 126,
169 and 1016 instructions (`len`, `arc_destructor`, `resize_nd`) to 40, 82 and
587, and its `ymm` instructions from 222 to 8. The 8 are clang's own shape copy,
vectorized as two `<2 x i64>` operations that instruction selection at
`x86-64-v3` merges into one 256-bit move.

Compile time falls rather than rises: the dominator tree and loop analysis per
linked fragment function cost less than the vectorizing and unrolling they
spare. Whole `bucle compile -O 2 --emit exe`, both trees interleaved, smallest
of five:

| Program | Stable | Dev | Dev/Stable |
| --- | ---: | ---: | ---: |
| `chudnovsky` | 0.797 s | 0.779 s | 0.977 |
| `t932_complex_linalg_sparse` | 0.735 s | 0.705 s | 0.959 |
| `t999_direct_native_cholesky_laplacian` | 3.933 s | 3.739 s | 0.951 |
| `t1037_assoc_bud_roundtrip` | 0.842 s | 0.802 s | 0.952 |

## Files changed

- `src/compiler/backend/runtime/runtime_fragment.cpp` -
  `freezeFragmentLoopDecisions` and its call in `linkRequiredRuntimeFragments`.
- `tests/runtime/check_runtime_fragments.py` - check 10, its probes and its
  docstring entry.
- `tests/pascalli/cases/compile/set_char/expected.ll` - the inlined fragment
  loop's three hints, and the metadata numbers after them.
- `CMakeLists.txt` - the fragment contract comment: core keeps the decision.
- `docs/visions.md` - DG-OPT-3-A; DG-OPT-2's closing sentence.
- `docs/references/development/engineering_constraints.md` - the standing rule
  under *Runtime fragments*.
- `docs/references/phases/buchar-benchmark.md` - the middle-end constraint as
  it now stands.
- `docs/todo.md` - the `OPT-3` entry, its gate row and its class-R mention
  removed; `BUCLE/OPT-4` added, with its gate row and its no-class note;
  `BUCLE/ABI-4` added, gate-free.
- `docs/references/development/logs/bucle-opt-3.md` - this log.

## Generated files regenerated

`bucle gen` for `buchar`, `pascalli` and `bubas` before the first Dev build. No
canonical input or generator changed, so nothing was submitted.
`out/docs/phase_index.md`.

## Validated

- Dev, `--strategy parity`: BUCHAR compile 1312, BUCHAR frontend 201, PASCALLI
  compile 265, PASCALLI frontend 79, BUBAS compile 145, BUBAS frontend 30 - all
  passed, 0 failed. The run preceded a formatting-only edit of the new function
  (two lines rewrapped, one string named); after it Dev was rebuilt and the
  `dynarray` cases (67), `set_char` deep and `check_runtime_fragments.py` rerun,
  all passing.
- Stable rebuilt with the final source: the same six suites hardcoded, the
  same counts, all passed, 0 failed.
- Deep goldens, against the pre-change Stable tree. Dev newly failed one case,
  PASCALLI `set_char`, in `expected.ll` alone: a fragment loop inlined into
  `main` carries the three hints, and the metadata numbers after them move by
  three; no instruction changed. Updated through the parity-gated
  `update --deep --force`; its `expected.sem.txt` and `expected.bir` were
  rewritten unchanged. Every other deep failure - BUCHAR 15, PASCALLI 23,
  BUBAS 17 - is the same case set on both trees, the drift `9-2` owns; eleven of
  them change under this phase too, listed under *Remaining risk*.
- `check_runtime_fragments.py`, with check 10: passes on Dev; on the
  pre-change Stable tree check 10 fails on all four probes, 20 functions.
- `check_runtime_abi.py` (547 described symbols agree with the 543-symbol
  baseline), `check_runtime_ownership.py`, `validate_agent_docs.py`,
  `git diff --check`: clean. Dev and Stable build without warnings.
- `check_program_target.py` fails, on two counts that predate this phase and
  are recorded as `BUCLE/ABI-4`. Check 3 looks for `kProgramCpuBaseline` in
  `pipeline.cpp`, which `OPT-2` moved. Check 2 finds 15 mnemonics outside the
  pinned vocabulary. Each was attributed by rebuilding Dev with the marking
  call disabled and compiling a case that emits it: every count is the same
  with and without the marking, and the pre-change compiler's objects carry
  the commoner ones in the same counts. The call was restored and Dev rebuilt,
  and check 10 passing on the result confirms it. No EVEX instruction, and
  every import table and unwind table passes.

## Remaining risk

- **SLP still re-packs fragment code** (`BUCLE/OPT-4`), unmeasured.
- **The program-target audit is red** until `BUCLE/ABI-4` re-records it; a new
  mnemonic from any phase is hidden behind the 15 until then.
- **`chudnovsky` recovered under 1%**, not the 3-5% the queue entry expected;
  the rest of `OPT-2`'s figure was not reproduced as a gap at all.
- **Eleven deep goldens that already failed would move too.** Their IR changes
  under this phase as well, and they could not be updated without accepting the
  drift `9-2` owns. Seven change code, every change in a fragment body in the
  program module losing its re-vectorized and re-unrolled loops: BUCHAR
  `t1185_dynarray_loop_hoist_bir`, `t1208_dynarray_loop_extent_facts_bir`,
  `t929_complex_sparse_storage`, `t931_complex_linalg_dense`,
  `t932_complex_linalg_sparse`, `t933_complex_linalg_destination_views`,
  `t957_assoc_contract`. Four change loop metadata only: BUCHAR
  `t585_arc_static_array_return`, `t951_variant_contract`, PASCALLI
  `command_line_arguments`, BUBAS `t22_command_line_arguments`.
  Re-baselining them under `9-2` must take this phase's IR, not the old one.
- **`--cpu native` no longer widens a fragment loop.** That is the contract, but
  it is a behaviour change for a program built for a richer host.
- **Check 10 can be fooled one way.** A generated runtime body with a loop,
  inlined into a fragment function, may be vectorized there legitimately and
  would be reported; no probe reaches one today.
- Reproductions and measurements: `local/playground/buchar/opt-3/` and
  `local/out/opt-3/`, both untracked.
