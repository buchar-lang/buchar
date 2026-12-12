<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCLE/RUNTIME-0 - runtime ABI inventory, descriptions, generator, and audit

**Commit:** `53a81057` (2026-08-19)

First slice of the BUCLE/RUNTIME campaign, which replaces hand-written LLVM
IRBuilder runtime materialization with C compiled to embedded bitcode, gives
each program exactly one runtime state instead of one per module, and adds a
workspace-and-status contract for native numerical kernels. This slice changes
no behaviour: it establishes the ABI as a described, generated, audited artifact
so every later slice has a regression net.

The inventory was harvested from ground truth rather than read out of the
materializers. `tests/runtime/harvest_runtime_abi.py` compiles all three compile
suites to LLVM IR at `-O 0` and reads the module symbol tables; the `-O 0` part
is load-bearing, because runtime bodies are materialized `internal` per module
and at `-O 2` dead-argument elimination rewrites their signatures per program -
`buchar_sparsematrix_finalize` appears with one, three and four parameters.
At `-O 0` the same 630-module corpus yields zero conflicting signatures.

261 symbols are described across four owner-scoped files, 232 of them verified
against emitted IR and 29 marked `provenance: source` because no case in the
corpus emits them. `src/gen/gen_runtime_abi.py` turns each description into the
C header a runtime fragment includes and the LLVM `FunctionType` and
declaration helpers lowering calls, and `tests/runtime/check_runtime_abi.py`
audits the descriptions against the harvested ABI and enforces the schema.

Five decision gates were resolved and their rationale recorded in the phase
specification: DG-RT-A (one `program_runtime.obj` per program), DG-RT-B (one
fragment per ABI cluster, cutting between mutually-dependent closures and never
inside one), DG-RT-C (the description generates both the C and the LLVM
declarations), DG-RT-D (kernels report a small status struct), and DG-RT-E (the
generator is a CMake build step, because `bucle gen` requires `--language` and
the BUCLE core description has neither a manifest nor a language key).

Three defects the inventory surfaced, each recorded in the owning description:
ten BUCLE symbols carry no owner prefix at all and occupy the global C namespace
of every generated program; the owner prefix cannot discriminate runtime from
generated user code, because BUBAS lowers `def fn sq(x)` to `bubas_fn_sq`; and
`kBubasStringTypeId` is a plain internal global where BUCHAR and PASCALLI use
LinkOnceODR plus COMDAT, invisible only because BUBAS has no module system.

**Files changed** - `CMakeLists.txt` gains the `bucle_runtime_abi` target;
`src/gen/gen_runtime_abi.py`; `tests/runtime/harvest_runtime_abi.py` and
`tests/runtime/check_runtime_abi.py`; the four descriptions
`src/compiler/backend/runtime/bucle_abi.json`,
`languages/buchar/runtime/buchar_abi.json`,
`languages/pascalli/runtime/pascalli_abi.json`,
`languages/bubas/runtime/bubas_abi.json`;
`docs/references/architecture/runtime_abi.schema.json`;
`docs/references/phases/bucle-runtime.md`; `docs/todo.md`, which loses
`BUCLE/B1`; `docs/visions.md`, whose B1 references now name this campaign; and
this record.

**Generated files regenerated** - none in the source tree. The ABI headers are
build artifacts under the build directory, so no `generated_files.json` record
and no `bucle submit` step is involved.

**Validated** - dev preset reconfigured and fully rebuilt clean;
`python tests/harness/test.py run buchar compile --strategy hardcoded --jobs auto`
passed 766/766; all four generated C headers compile under
`clang -fsyntax-only` and all four generated C++ headers under
`clang++ -std=c++17 -Wall` against the LLVM includes, warning-free after the
first cut was corrected off a deprecated `PointerType::get` overload; the
generator is byte-identical on re-run; `check_runtime_abi.py` reports 261
symbols agreeing with 630 harvested modules; `validate_agent_docs.py` OK.

**Remaining risk** - the audit consumes an inventory produced by a roughly
four-minute harvest written under `local/tmp/`, so it is not committed and a
fresh worktree runs the harvest once first; committing a baseline inventory
would make a change to the emitted ABI a reviewable diff and belongs with
RUNTIME-1. The generated declaration helpers are emitted but not yet consumed:
no materializer or lowering site has been converted to them, which is
RUNTIME-1 and RUNTIME-2 work. 29 described symbols are reachable from lowering
tables but emitted by no case, and whether each is dead code or a test gap is
left to the owning conversion slice.
