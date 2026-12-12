<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCLE/RUNTIME-16 - a block from the wrong allocator fails loudly

**Commit:** `b61ed1a8` (2026-11-09)

`BUCLE/ARC-UPGRADE-1`'s program allocator reads the page address of every block
it frees from a sixteen-byte header before the block. A block the C runtime
allocated has no such header, so freeing one through the allocator read the C
heap's own bookkeeping as a page and wrote through it. No program `bucle` builds
reaches that. A module that escaped the bind, a runtime handing a C runtime
buffer to `free`, a hand-linked foreign object or an object from an older
compiler could. This phase makes both ways in fail loudly.

- **At compile time.** `bindProgramAllocator` now returns whether the bind is
  whole. After the rename it walks the module again, independently of how the
  rename chose its uses. Any global of one of the four C names that is not a
  declaration, and any use of a declared one other than an instruction inside a
  `bucle_pool_*` body, fails the bind and is described. Both call sites in
  `compile_engine.cpp` refuse such a module with
  `error: the module of '<source>' calls 'malloc' in 'main' after binding to the
  program allocator` (or the runtime module's equivalent), and the compile fails.
- **At run time.** Every block the allocator hands out, small or large, from
  `malloc`, `calloc` or `realloc`, carries `POOL_STAMP` in its header's second
  word, which only kept the payload aligned before. `bucle_pool_free` and
  `bucle_pool_realloc` test it before they trust the page word. A block without
  it ends the program in `runtime error: 'free' of a block the program
  allocator did not allocate` (or `'realloc'`) and exit code 1. The report is a
  `static` cold out-of-line helper in the fragment, as `bucle_oom_rt.c`'s
  reports are, so only the test inlines. `realloc` tests the stamp before its
  zero-size branch, so a foreign block is reported as the call the program
  made.
- **Below the compiler.** No program can produce a foreign block, so
  `tests/runtime/check_program_allocator.py` links the fragment's own bitcode
  into a C driver, as `check_dynamic_loader.py` does. It checks that every block
  the allocator hands out is accepted back, and that a C runtime block (small and
  large) and a pointer into a zeroed static buffer, given to `free`, to
  `realloc` and to `realloc` with a zero size, each end their process in the
  report and nothing after it.

## Files changed

- `src/compiler/backend/runtime/fragments/bucle_pool_rt.c`: `POOL_STAMP`, the
  header's `stamp` word, its stores at the three places a header is written,
  `pool_header_checked` in `free` and `realloc`, and the report
  `pool_foreign_block`.
- `src/compiler/backend/runtime/llvm_runtime.cpp`:
  `describeUnboundAllocatorReference`, and `bindProgramAllocator` returning its
  verdict.
- `include/bucle/compiler/backend/runtime/llvm_runtime.hpp`: the new signature
  and its contract.
- `src/cli/cmd/compile_engine.cpp`: both bind sites refuse an unbound module.
- `src/compiler/backend/runtime/bucle_abi.json`: the `free` and `realloc`
  descriptions state the refusal.
- `CMakeLists.txt`: the fragment's comment names its output and exit doors.
- `tests/runtime/check_program_allocator.py`: new.
- The `expected.ll` of 21 BUCHAR, 235 PASCALLI and 33 BUBAS cases (see
  *Validated*).
- `docs/references/development/engineering_constraints.md`: the stamp, and
  the bind's verdict, in the program-allocator rule.
- `docs/references/development/python_tooling_reference.md`: the new checker.
- `docs/todo.md`: the entry removed; *BUCLE infrastructure* keeps its heading.
- `docs/references/development/logs/bucle-runtime-16.md`: this record.

## Generated files regenerated

- `out/generated/` for BUCHAR, PASCALLI and BUBAS with `bucle gen` before the
  first Dev build. No canonical grammar or language JSON changed, so there is
  nothing to submit.
- The 289 moved `expected.ll` goldens with `test.py update --deep --force
  --case ...`. The 578 other goldens that the update rewrote had the same content
  in CRLF and were restored to their committed bytes, and the moved ones keep
  the checkout's line endings.
- `out/docs/phase_index.md` with `python tests/docs/generate_phase_index.py`.
- `tests/runtime/runtime_abi_baseline.json` needed no change: the report is
  `static`, and no exported symbol or signature moved.

## Validated

- Dev and Stable builds: warning-free. Changing only the `bucle_abi.json`
  descriptions and the report's specifier order left the allocator's bitcode
  byte-identical to the one the suites ran against, in both trees.
- Dev, complete `parity --deep` of all six suites before the golden update:
  exactly the 289 cases predicted, every case whose `expected.ll` holds the
  allocator, failed on `expected.ll` alone. So did t1327, as before this phase,
  and `t981_bud_shared_leaves`, whose `--heaptrc` run timed out under load and
  passes alone. Frontends: BUCHAR 203, PASCALLI 87, BUBAS 32 passed. After the
  update: BUCHAR compile 1830 passed and 1 failed, PASCALLI compile 363 and
  BUBAS compile 150 passed. The failure is `t1327_tuple_unpack_widens_literal`,
  whose stale BIR and LL goldens `BUCHAR/5-41` and `BUCHAR/5-42` recorded; it
  was not rewritten.
- Stable, compile `parity --deep`: BUCHAR 1830 passed and 1 failed, the same
  t1327; PASCALLI 363 and BUBAS 150 passed.
- The 289 moved goldens, split into functions with value, metadata,
  attribute-group and string-constant numbering ignored: the functions that
  differ are exactly the functions that carry the stamp constant - the four
  allocator functions in all 289, and where the allocator is inlined,
  `bucle_arc_alloc_zeroed` (16), `buchar_dynarray_new_shaped` (11), the sparse
  constructors and `finalize` (2 each), `main` in t929 and t932, and five
  dynarray and assoc bodies once each. `pool_foreign_block` is new in all 289.
  Nothing else moved; `write_bool`, `write_cstr` and the error reporters differ
  only in which merged `"%s"` constant they name.
- The compile-time refusal, observed with a temporary defect that left `main`'s
  uses unrenamed, then reverted and rebuilt: the PASCALLI case
  `heap_blocks_one_block_strings_and_pool_balanced` was refused at `--emit exe
  -O 2` and under `bucle run`, with the message above and a failed compile.
  With the final build both print the case's golden.
- `check_program_allocator.py --build dev` and `--build stable`: all eight
  properties hold. Against the Stable tree as it was before this phase, the
  same driver printed nothing and exited 0xC0000005 or 0xC0000374 on all seven
  foreign cases, so the audit separates the two allocators.
- `harvest_runtime_abi.py --check-baseline`: matches the baseline (585
  symbols). `check_runtime_abi.py`, `check_runtime_fragments.py`,
  `check_runtime_ownership.py`, `check_vocabulary_agreement.py` and
  `check_program_target.py` pass. `check_vocabulary_agreement.py` first failed
  on `_Noreturn static`: it takes a definition as internal only when `static`
  leads, so the report is spelled `static _Noreturn`.
- `test.py idempotence --build dev`: OK for BUCHAR, PASCALLI and BUBAS.
- Cost (the gate condition). knucleotide's per-k probe, the executable built at
  the phase's start beside the final one, interleaved, minimum of 3 trials over
  10 processes each, on the record machine (Ultra 5 238V). In two runs: 130.8
  → 131.7 ms and 130.9 → 131.7 ms at 1 000 000 bases (+0.7%, +0.6%), and 33.9 →
  34.0 and 33.7 → 33.6 ms at 100 000 (+0.5%, -0.2%). A first run of 5
  processes read +4.8% at 1 000 000 from a baseline 5 ms faster than either later
  one. The cost does not show, so no gate opened.
- `git diff --check`: clean. `validate_agent_docs.py` reports one error, the
  same on the `integration` baseline's `docs/todo.md`: the
  `PASCALLI/LOWER-FIX-8` entry is 21 lines with no specification link (DT2).
  It is that phase's entry and was not edited; see *Remaining risk*.

## Remaining risk

- **The stamp does not prove a block live.** A freed block keeps its stamp, so
  a double free passes the test as it did before, and so would a block whose
  sixteen bytes before it hold the stamp by chance. A C runtime block reads its
  heap's own header there.
- **The run-time test reads the eight bytes before a foreign pointer.** For a
  C runtime block that is its heap header, which is readable. A pointer at the
  very start of a mapping would fault there instead of reporting, which is
  still a stop, not silent corruption.
- **The compile-time check sees only modules this compiler binds.** A
  hand-linked foreign object is caught only by the run-time stamp, and only
  when it frees through the allocator or hands a block to a call that does.
- **`PASCALLI/LOWER-FIX-8`'s additional goal is already met.** Its todo entry
  asks for `var_argument_selector_balanced`'s `expected.ll` to be re-recorded.
  `PASCALLI/LOWER-FIX-7` did that, it failed this phase's first `--deep` run
  only by the stamp, and it passes now. That paragraph is also what puts the
  entry over DT2's cap. The entry was not edited.
