<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCLE/OPT-2 - the middle end tunes for the program CPU and runs SLP

**Commit:** `8faca4c4` (2026-10-11)

`runMiddleEndPipeline` built `default<O2>` with no `TargetMachine` and LLVM's
default `PipelineTuningOptions`. Its cost model was generic, so the loop
vectorizer declined every candidate, and the SLP vectorizer, which clang runs at
`-O2`, was off. `nbody` ran 1.2x C++ and `heat2d`, its range checks eliminated
by `6-8`, 2.4-2.6x; both reached C++ only through `--lto`, whose link-time half
LLD runs with a target. Found by `BUCHAR/BENCHMARK-3`.

## The gates

Resolved by the maintainer before implementation; the option analysis is in
`docs/visions.md`, *The middle end's target - DG-OPT-2-A and -B*.

- **DG-OPT-2-A: (A), a TargetMachine for the program CPU and both vectorizers
  at `-O 2` and above.** The evidence was BUCLE's own `-O 0` IR run through
  LLVM 22's `opt` four ways, code-generated at `x86-64-v3`. The variant without
  a triple matched `bucle -O 2`'s vector instruction count in every program, and
after the change `bucle -O 2` matches the target-and-SLP variant's. Only a target with SLP
  brought `nbody` to C++ (0.256 s against 0.254 s); a target alone closed
  `heat2d`; SLP alone gained nothing, because SLP asks the same cost model. The
  queue entry's "SLP alone, target-independent but partial" did not hold.
- **DG-OPT-2-B: (1), the program baseline on both paths.** The JIT keeps
  selecting instructions for the host and its middle end tunes for
  `x86-64-v3`, so `bucle run` and `bucle compile` still produce the same
  optimised IR.
- **The LTO pre-link half takes the same target**, approved with them: one
  builder makes every pipeline.

## The repair

`opt_pipeline.cpp` gains `createMiddleEndTargetMachine`, which builds a
TargetMachine for the module's triple and a named CPU, and `runPipeline`, which
builds the `PassBuilder` over it with `LoopVectorization` and `SLPVectorization`
set at speedup level 2 and above, registers the analyses and
`registerRangeCheckElimination`, and runs the pipeline its caller builds.
`runMiddleEndPipeline` and `runLtoPreLinkPipeline` both go through it, take the
CPU, and return `false`, having printed why, when no target machine can be
created; `optimizeAndEmit` and `executeInMemory` fail on that rather than run
an untuned pipeline.

The CPU baseline and `programCpuName` move from `pipeline.cpp` to
`opt_pipeline.cpp`, because the JIT must reach them and must not link the LLD
driver `pipeline.cpp` pulls in. The declaration stays in `pipeline.hpp`.
Instruction selection on both paths is unchanged.

## Measured

Stable (before) against Dev (after), each lane's answer identical between the
two and with C++, smallest of five:

| Program | C++ | before | after |
| --- | ---: | ---: | ---: |
| `nbody`, 1 000 000 steps | 50 ms | 61 ms (1.21x) | 49 ms (0.98x) |
| `nbody`, 5 000 000 steps | 0.25 s | 0.302 s (1.16x) | 0.253 s (1.01x) |
| `heat2d`, n = 300 | 3.4 ms | 8.5 ms | 3.6 ms (1.04x) |
| `heat2d`, n = 1000 | 70 ms | 139 ms | 80 ms (1.14x) |
| `spectralnorm`, n = 5500 | 1.08 s | 1.41 s | 1.41 s |
| `knucleotide`, 1 000 000 bases | 0.36 s | 0.98-0.99 s | 0.99 s |
| `chudnovsky`, 100 000 digits | 0.41 s | 0.50-0.52 s | 0.53-0.54 s |

`heat2d` and `spectralnorm` were timed by building their lanes directly, because
their drivers require NumPy and neither Python on the machine has it; the
answers were compared with the C++ lane's instead of NumPy's. `spectralnorm`'s
gap is not the target: its inner loop still runs one division per iteration.

`chudnovsky` is 3-5% slower, interleaved four times. The profiler puts the
growth in two C fragment functions, `buchar_dynarray_resize_nd` (2.1% to 5.4%
of samples) and `buchar_dynarray_arc_destructor` (2.6%, below the top twelve
before): `dynarray_product_of_shape`, a loop over the rank that clang compiled
scalar for generic x86-64, now carries an 8-wide body and its guards. Recorded
as `BUCLE/OPT-3`.

## Files changed

- `src/compiler/backend/llvm/opt_pipeline.cpp` - `createMiddleEndTargetMachine`,
  `runPipeline`, the tuning options, the CPU baseline and `programCpuName`;
  both pipelines through the shared builder.
- `include/bucle/compiler/backend/llvm/opt_pipeline.hpp` - the `cpu` parameter
  and `bool` result of both pipelines, and their comments.
- `include/bucle/compiler/backend/llvm/pipeline.hpp` - where `programCpuName`
  is defined.
- `src/compiler/backend/llvm/pipeline.cpp` - the baseline and `programCpuName`
  removed; both pipeline calls pass the program CPU and fail on `false`.
- `src/compiler/backend/llvm/jit.cpp` - the middle end tunes for the baseline
  and the run fails on `false`.
- `docs/visions.md` - DG-OPT-2-A and -B; DG-6-8-A's closing sentence.
- `docs/todo.md` - the `OPT-2` entry, its gate row and class note removed, the
  wave plan and `matmul` sentence updated; `BUCLE/OPT-3` added, with its class-R
  membership and gate row.
- `docs/references/phases/buchar-benchmark.md` - the vectorizer constraints
  rewritten as they now stand; `matmul` no longer waits.
- `benchmarks/cross_language/README.md`, `nbody/README.md`, `heat2d/README.md`,
  `spectralnorm/README.md` - the statements `OPT-2` made false, and its
  measurements beside the dated tables.
- 11 deep `expected.ll` goldens, listed under *Validated*.
- `docs/references/development/logs/bucle-opt-2.md` - this log.

## Generated files regenerated

`bucle gen` for `buchar`, `pascalli` and `bubas` before the first Dev build. No
canonical input or generator changed, so nothing was submitted.
`out/docs/phase_index.md`.

## Validated

- After, on Dev: `bucle -O 2 --emit ll` of `nbody`, `heat2d`, `spectralnorm`
  and a check-free `dynarray` probe carries exactly the vector instructions
  the target-and-SLP `opt` variant does (205, 79, 25, 92; before 0, 4, 4, 4).
  The probe prints the same result compiled and under `bucle run`.
- Dev, `--strategy parity`: BUCHAR compile 1312, BUCHAR frontend 201, PASCALLI
  compile 265, PASCALLI frontend 79, BUBAS compile 145, BUBAS frontend 30 - all
  passed, 0 failed.
- Deep goldens, which record `-O 2` IR. Against the pre-change Stable tree,
  Dev newly failed 11 cases, in `expected.ll` alone, each because the IR now
  holds vector types: BUCHAR `t746_complex_decl_annotated`,
  `t764_complex_mul_div`, `t916_complex_elementary`; PASCALLI
  `for_array_subscript`, `narrow_integer_record_fields`,
  `record_copy_independence`, `record_field_mutation`, `record_field_values`,
  `set_char`, `static_array_2d_corners`, `static_array_sum`. All 11 were
  updated through the parity-gated `update --deep`; only their `expected.ll`
  changed. Rerun, Dev deep fails BUCHAR 15, PASCALLI 23 and BUBAS 17, every one
  also failing on the pre-change Stable tree - the drift `9-2` owns.
- Stable rebuilt with the change: BUCHAR compile 1312, BUCHAR frontend 201,
  PASCALLI compile 265, PASCALLI frontend 79, BUBAS compile 145, BUBAS frontend
  30 hardcoded - all passed, 0 failed.
- Dev and Stable build without warnings. `check_runtime_abi.py` (547 described
  symbols agree with the 543-symbol baseline), `check_runtime_fragments.py`,
  `validate_agent_docs.py` and `git diff --check`: clean.
- Middle-end time, `opt` with the old and the new pipeline over the `-O 0` IR
  of the three largest BUCHAR cases, `heat2d` and `chudnovsky`, smallest of
  three: +5% to +13%, 8 to 42 ms a program. The whole compile was not compared,
  because the Stable tree had been rebuilt with the change by then.

## Remaining risk

- **`chudnovsky` is 3-5% slower** (`BUCLE/OPT-3`): a C fragment's loop over
  an array's rank is re-vectorized for AVX2. Any program that creates or frees
  many small arrays pays it; only the five cross-language benchmarks were
  measured.
- **Deep `.ll` goldens move with the cost model.** Any change to the target or
  tuning options now changes `-O 2` IR wherever a vector forms; 11 goldens moved
  this time. The 55 that already failed before this phase were not inspected for
  a vector change of their own.
- **`bucle run` on a CPU without AVX2** executes IR tuned for `x86-64-v3`. It
  stays correct, its vectors split into SSE pairs, but it was not run on such
  a machine.
- **Compile time** grows by up to 13% in the middle end; a large loop-heavy
  module was not measured.
- `heat2d` and `spectralnorm` were checked against the C++ lane rather than
  NumPy, which no Python on the machine has.
- Reproductions: `local/playground/buchar/opt-2/vec_probe.bu` (untracked); IR
  experiments, timings and suite logs in `local/out/opt-2/`.
