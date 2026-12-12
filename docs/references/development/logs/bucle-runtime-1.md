<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCLE/RUNTIME-1 - one runtime module per program

**Commit:** `60644c3d` (2026-08-19)

Second slice of the BUCLE/RUNTIME campaign, and the ownership fix. A program's
runtime state is no longer per-module: every module of a program - the main
module and each used unit - now carries runtime declarations only, and the union
of what they declare is materialized exactly once into a dedicated module that
reaches the program as `program_runtime.obj` on the link line, or as one more
module in the JIT domain. This lands before any conversion to C deliberately,
because it closes the hazard independently of implementation language and
because a C fragment defines its symbols once by construction, so doing both at
once would entangle them.

The existing IRBuilder materializers are reused unchanged. They already work by
filling declared-but-empty functions, so seeding a fresh module with the
program's collected declarations and running them is the same operation each
module performed for itself before.

**Requirements are collected structurally, not from the ABI descriptions.**
A program's modules are lowered, emitted, and destroyed one at a time, each
owning its own `LLVMContext`, so an `llvm::Type*` collected from one of them
dangles long before the runtime module is built. `ProgramRuntimeRequirements`
therefore records each undefined, non-intrinsic function declaration as a
context-independent `TypeDesc` and rebuilds it in the runtime module's own
context. No attempt is made to tell a runtime symbol from a CRT symbol or from a
user function defined in a sibling module: a seeded declaration that no
materializer fills stays a declaration, is unreferenced, and is dropped before
emission. Classifying by name would have made the mechanism depend on the
descriptions being exhaustive, which is a weaker property than the one needed.
A body a materializer gave local linkage - forty sites do - is promoted, because
a definition the program's other modules must bind to can no longer be private.

**P5 is retired and replaced rather than deleted.** The unit `InternalLinkage`
demotion existed only because units carried duplicate runtime definitions; once
they carry none it is dead. The number is kept and now records the rule that
holds: a program build materializes no runtime into its own modules, and a unit
never materializes one even standalone, because a unit is never a program.

**One decision the resolved gates did not cover.** DG-RT-A settles the program
build but says nothing about a standalone emission, which has no link step. The
maintainer chose: a standalone non-unit emission stays self-contained. Every
`expected.ll` golden is therefore unchanged by this slice, runtime
materialization stays under golden observation, and `harvest_runtime_abi.py`
keeps reading standalone `--emit ll` as ABI ground truth. The accepted cost is
that `main.obj` from `--emit obj` differs from the `main.obj` inside an
`--emit exe` build.

**BUBAS.** `kBubasStringTypeId` was a plain `InternalLinkage` global where
BUCHAR and PASCALLI use LinkOnceODR plus COMDAT - the divergence RUNTIME-0's
inventory surfaced, invisible because BUBAS has no module system and so cannot
exhibit the hazard whatever this slice does to it. It is normalised onto the
shared pattern, and `tests/runtime/check_runtime_ownership.py` asserts the
linkage structurally rather than trusting a suite that cannot see it.

**The DG-RT-A cost, measured rather than assumed.** Runtime bodies used to be
`internal` and therefore inlinable; across an object boundary they are not. On a
representative numerical program - repeated 24x24 dense matrix products - the
cost is within noise: -1.7% on the best of seven runs, +1.3% on the median. LTO
on the program link is therefore not taken, which is what DG-RT-A conditions it
on. On a deliberate worst case whose loop body is a single collection-runtime
call, it costs +55% on the best of nine runs. Both programs emit byte-identical
IR under the pre-change and post-change compilers, so the delta is the object
boundary and nothing else, and the pre-change build is the fully-inlined upper
bound any recovery would approach. Recorded in `docs/todo.md` as a constraint on
`RUNTIME-6`.

**Files changed** - new `include/bucle/compiler/backend/runtime/runtime_module.hpp`
and `src/compiler/backend/runtime/runtime_module.cpp`;
`src/cli/cmd/compile_engine.cpp` gains `finalize_program_runtime`, threads
`ProgramRuntimeRequirements` through `run_pipeline_on_ast`, and loses the P5
demotion loop; `CMakeLists.txt` adds the new source to `bucle_runtime`;
`languages/bubas/lowering/src/bubas_runtime.cpp` normalises the type-id cache;
new `tests/runtime/check_runtime_ownership.py`;
`tests/runtime/harvest_runtime_abi.py` gains `--write-baseline` and
`--check-baseline`; `tests/runtime/check_runtime_abi.py` defaults to the
committed baseline; new `tests/runtime/runtime_abi_baseline.json`; the four
`*_abi.json` descriptions lose their now-false future tense and
`bubas_abi.json` records the new linkage; eight new BUCHAR cases
`t786`-`t793` with their goldens; `AGENTS.md` and `CLAUDE.md` replace **P5**;
`docs/references/phases/bucle-runtime.md`; `docs/todo.md`;
`docs/references/development/phase_index.md`; and this record.

**Generated files regenerated** - `docs/references/development/phase_index.md`
via `python tests/docs/generate_phase_index.py`. No language product changed, so
no `bucle gen` or `bucle submit` step is involved.

**Validated** - dev preset rebuilt clean.
`test.py run buchar compile --strategy parity --jobs auto` 766/766 (774/774
after the new cases); `pascalli compile --strategy parity --deep` 99/99, which
is the proof that all 96 PASCALLI `expected.ll` goldens are byte-identical;
`bubas compile --strategy parity` 15/15. JIT: `--execution jit` 99/99 PASCALLI
and 15/15 BUBAS at `--jobs 1`, and each of the eight new cases run under
`bucle run` matches its golden. `check_runtime_ownership.py` passes on five
programs across three languages and, pointed at a pre-change compiler, reports
34 violations - three ARC registries in a three-module PASCALLI program, five
duplicated BUCHAR runtime symbols, and the BUBAS linkage - so the audit has
teeth. `check_runtime_abi.py` reports 261 described symbols agreeing with the
235-symbol baseline, and `harvest_runtime_abi.py --check-baseline` reports no
drift over 631 harvested modules. `--heaptrc` reports a clean balance on five
cross-module cases and `--heaptrc-trace` links and runs. A byte-comparison of
standalone `--emit ll` across all 889 corpus cases, pre-change against
post-change, shows the only intended difference is the BUBAS COMDAT; every other
difference is a Dev-versus-Stable language-source difference or the embedded
linalg bitcode's `DIFile` build directory. `validate_agent_docs.py` OK.

**Remaining risk** - two findings, both pre-existing and reproduced on the
pre-change binary, so neither is a regression from this slice. First, `bucle run`
under parallel load intermittently reorders program output (newlines separate
from their text): 8 mismatches for the pre-change compiler and 9 for the
post-change one over the same 202-run sweep, and zero at `--jobs 1`. It is why
the JIT suites were run single-jobbed; `--execution jit` is not one of the
documented validation strategies, which is likely why it has not surfaced.
Second, four BUCHAR `--deep` goldens (`t583`, `t584`, `t585`, `t761`) are stale
and fail identically before and after. Beyond that: the runtime module keeps the
first signature when two modules describe one symbol differently rather than
failing, on the grounds that the ABI audit already reports such a divergence
against the descriptions; and no case in the corpus exercises a runtime symbol
whose signature involves a by-value struct or vector, so those arms of the type
translator are written but unproven.
