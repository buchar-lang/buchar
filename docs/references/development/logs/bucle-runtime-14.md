<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCLE/RUNTIME-14 - inlinable runtime copies by default, link-time optimization behind --lto

**Commit:** `d039f982` (2026-09-15)

`BUCLE/RUNTIME-1` put every runtime body in one `program_runtime.obj`, so every
runtime call became opaque to the optimizer. DG-RT-A accepted that cost on a
numerical measurement that showed none. This phase measured the rest: an
element access in a loop paid the full call. The recovery comes in two options,
both approved by the maintainer, and DG-RT-A revisited plus DG-RT14-A..E now
live in `docs/references/phases/bucle-runtime.md`.

**Option B, the default.** Above `-O 0`, every module of a program build gets
an inlinable copy of the runtime bodies its own declarations require, built by
the same materializers (`injectInlinableRuntime`). External functions in the
copy are `available_externally`. They are inlined where profitable and never
emitted, so `program_runtime.obj` stays their only definition. Runtime state is
never copied: every global except a local `unnamed_addr` constant becomes a
declaration, and the runtime module exports it. That rule is not optional. The
ARC type-id caches and `kInputBuffer` are `internal` mutable globals, and a
per-module copy of them would silently split state between modules. A state
global without a stable name fails the build, because modules bind to it by
name. The 42 static data symbols across all fragments have no duplicate name
today. At `-O 0` no copy is made, so a `-O 0` module is exactly RUNTIME-1's.

**Option A, `--lto[=thin|full]`.** Every program object is written as bitcode
under its usual name: the pre-link pipeline's output, with the program CPU
stamped on each function. LLD then optimizes the whole program at link time.
Bare `--lto` selects ThinLTO. `bucle run --lto` links the in-memory modules into
one before optimizing (DG-RT14-A). `--lto` is rejected with any `--emit` other
than `exe` and together with `--heaptrc`, `--heaptrc-trace`, or `--fault-alloc`
(DG-RT14-C). The unit-cache key records the mode.

Three defects were found and fixed along the way:

- ThinLTO crashed the compiler, because the module summary builder dereferences
  its profile-summary argument.
- ThinLTO bitcode needs a module hash. Without one, two units with the same
  private name (`.str.2`) were both promoted to `.str.2.llvm.0` and failed the
  link.
- The target gate's `--write-baseline` had no way to record an LTO-only
  instruction, which DG-RT14-E answered.

**Measured on the finished compiler.** Speedup over the pre-phase program build;
nine interleaved rounds, best time, i7-10700. Every copy ran from a path of equal
length (see *Remaining risk*), and every variant's stdout agreed.

| Workload (working set) | B | `--lto=thin` | `--lto=full` |
| --- | --- | --- | --- |
| `list` indexing (3.2 KB) | 2.31x | 4.14x | 3.42x |
| `dynarray` write and read (3.2 KB) | 1.30x | 2.67x | 2.67x |
| collection mix, 400 elements (3.2 KB) | 1.18x | 1.32x | 1.61x |
| collection mix, 40000 elements (320 KB) | 1.20x | 1.39x | 1.73x |
| `list.append` alone | 0.96x | 0.99x | 1.27x |
| 24x24 matrix products (13.8 KB) | 1.01x | 1.00x | 1.00x |
| unit exporting a list accessor (3.2 KB) | 1.69x | 5.82x | 3.58x |
| unit exporting a scalar function | 1.00x | 8.87x | 2.16x |

B matches the emulated option and the fully inlined upper bound, which was
2.32x on list indexing. ThinLTO's 8.87x folds that loop to a closed form and is
not representative. `-fwrapv` was measured as well: `pascal_set_fill_range` is
0-4% faster with it, at every span, so the flag stays and that finding is closed.

**Files changed**

- Core: `include/bucle/compiler/backend/runtime/runtime_module.hpp`,
  `src/compiler/backend/runtime/runtime_module.cpp` (state export,
  `injectInlinableRuntime`); `src/cli/cmd/compile_engine.cpp` (copy injection,
  `--lto` validation, emission, link and cache key);
  `include/bucle/cli/cmd/compile_engine.hpp`, `run_engine.hpp`,
  `src/cli/cmd/run_engine.cpp`; `include/bucle/compiler/backend/llvm/pipeline.hpp`,
  `src/compiler/backend/llvm/pipeline.cpp` (pre-link bitcode, CPU stamp, LLD LTO
  arguments); `opt_pipeline.hpp`/`.cpp` (`runLtoPreLinkPipeline`); `jit.hpp`/`.cpp`
  (whole-program merge).
- CLI: `src/tools/bucle/commands/compile_command.cpp`, `run_command.cpp`.
- Harness: `tests/harness/bucle_harness/cli.py`, `model.py`,
  `languages/buchar.py`, `languages/behavior.py` (`run ... --lto <thin|full>`;
  under it the heap-balance and allocation-fault lanes record a `[SKIP]` note).
- Audits: `tests/runtime/check_runtime_ownership.py` (local copies of runtime
  code are accepted, any copy of state is refused);
  `check_runtime_fragments.py` (the program-module check reads `-O 0` objects);
  `check_program_target.py` (`--lto`, DG-RT14-E recording);
  `program_instruction_baseline.json`.
- Contract and documentation: P5 in `AGENTS.md` and `CLAUDE.md`;
  `docs/cli/compile.md`, `docs/cli/run.md`;
  `docs/references/phases/bucle-runtime.md` (resolved gates); `docs/todo.md`.

**Generated files regenerated**

- `tests/runtime/program_instruction_baseline.json`, re-recorded with the
  maintainer's approval, 205 to 250 mnemonics. The default build adds `addw`,
  `cmovgel`, `cmovnpq`, `cmovpq`, `decb`, `movbel`, `movbew`, `roll`, `sbbb`,
  `vblendpd`, `vmovmskps`, `vpackssdw`, `vpand`, `vpblendd`, `vpbroadcastb`,
  `vpslld`, and `vpsrad`. The LTO builds alone add `cmoval`, `cmovbel`, `cmovsl`,
  `imull`, `incb`, `negb`, `seto`, `shrb`, `subb`, `vbroadcastf128`,
  `vbroadcasti128`, `vcmpeq_uqsd`, `vhsubpd`, `vmaskmovpd`, `vpacksswb`,
  `vperm2f128`, `vpermilpd`, `vpermilps`, `vpermpd`, `vpermq`, `vpinsrb`,
  `vpmaskmovq`, `vpmovmskb`, `vpmovsxdq`, `vpmovzxbq`, `vpshuflw`, `vpsllw`,
  `vpunpckhqdq`, `vroundpd`, `vtestps`, and `vunpckhpd`. `setnp`, `setp`, and
  `vcmpneqsd` are no longer emitted by any of the three builds. Every addition
  is within `x86-64-v3`, and no instruction is EVEX-encoded.
- BUCHAR, PASCALLI, and BUBAS Dev products were regenerated before the first
  Dev build, because the tree predated `BUCHAR/1-37`. No canonical language
  input changed.
- `docs/references/development/phase_index.md`.

**Validated**

- Dev and Stable LLVM-MinGW release builds.
- Compile suites, parity, all passing:

  | Lane | PASCALLI | BUBAS | BUCHAR |
  | --- | --- | --- | --- |
  | default build, exe | 107 | 18 | 1051 |
  | default build, JIT | 107 | 18 | 1041, 10 exe-only skipped |
  | `--lto thin`, exe | 107 | 18 | 1051 |
  | `--lto full`, exe | 107 | 18 | 1051 |
  | `--lto thin`, JIT | 107 | 18 | 1041, 10 exe-only skipped |

- Frontend suites, parity: 36, 16, and 2 passed.
- `check_program_target.py` against the recorded baseline: default build, `--lto
  thin`, and `--lto full`. 869 programs each, five import sets, no EVEX.
- `check_runtime_ownership.py`, `check_runtime_fragments.py`, and
  `check_vocabulary_agreement.py` pass.
- `tests/examples/check_examples.py`: 43 of 43 on Dev and 43 of 43 on Stable.
- Negative checks by hand: all three `--lto` rejections, bare `--lto` before the
  file name, and `bucle run --lto` on a two-unit program.

**Remaining risk**

- **The 24x24 matrix-product workload runs 1.9x slower from some executable
  paths, and this predates the phase.** At a path of 104 characters the
  pre-phase build, B, and both LTO builds all take 0.48 s. At other lengths
  they all take 0.26 s, from byte-identical code, so the process's stack
  placement drives it, not codegen. A first benchmark pass read this as an LTO
  regression until the path length was controlled. A numerical timing taken
  without that control can be wrong by 2x.
- `harvest_runtime_abi.py --check-baseline` still fails on the pre-existing
  `+ bucle: read_sparse void(ptr)` finding, unchanged by this phase.
- `tests/docs/validate_agent_docs.py` still fails DT2 on the pre-existing
  95-line `### BUCHAR language implementation` entry. `HEAD`'s `todo.md` shows
  the same violation.
- Link and compile time under `--lto`, and the compile-time cost of the
  per-module runtime copy on large programs, were not measured on the finished
  compiler. The emulation measured the copy at roughly 5% of compile time on one
  program.
- `check_program_target.py --lto` observes LTO machine code by relinking with
  `--lto-emit-asm` and assembling the output, because LLD's MinGW driver cannot
  keep the object it generates. It needs `ld.lld` and `clang` on `PATH`.
- Under `--lto` lanes, marked cases skip the heap-balance and allocation-fault
  lanes by design (DG-RT14-C). Those lanes run only on the default build.
- A future runtime global whose static name collides with another fragment's
  fails the build as unbindable state. That is the intended failure, and today
  it cannot fire.
