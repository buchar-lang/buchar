<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCLE/ARC-UPGRADE-1 - one-block ARC strings and a small-object allocator

**Commit:** `fcfe5c45` (2026-11-09)

After `BUCHAR/5-41`, what knucleotide still paid for was what every string and
every small block costs in every program: a `BucleString` was two heap blocks,
and every block was a C runtime heap call. This phase makes a heap string one
block and serves every small block from an allocator BUCLE owns, in all three
languages, without moving what `--heaptrc` and `--fault-alloc` see. On the record
machine knucleotide's per-k sums fell from 207 to 138 ms at 1 000 000 bases and
from 51 to 32 ms at 100 000, and the lane now runs 0.53x C++ at 1 000 000 and
1.0x at 100 000.

- **One-block strings (DG-ARC-UPGRADE-1-A, option A).** A string's bytes follow
  its payload inside its ARC block and `data` points at them, so no reader of
  `data` and not the struct type the backend emits changed. The writers became
  three `always_inline` helpers in `bucle_rt_string.h` that BUCHAR's and
  PASCALLI's runtimes both call: `bucle_rt_string_new` sizes the block and takes
  the allocator's rounding as capacity (part C, the slack), `bucle_rt_string_grow`
  moves the bytes out of the block the first time a string outgrows it, and
  `bucle_rt_string_free_bytes` frees `data` only when it is a buffer of its own.
  The block comes from `bucle_arc_alloc_sized`, `bucle_arc_alloc_zeroed` without
  the zero fill, which clears the header's flags word itself so a fresh block
  reads live to HEAPTRC's over-release stamp. BUBAS keeps its own string type
  and is unchanged.
- **A program allocator (DG-ARC-UPGRADE-1-B, option A).** `bucle_pool_rt.c`
  serves blocks of up to 256 bytes from sixteen size classes and passes larger
  ones to the C runtime, each block behind a sixteen-byte header naming its
  page. Nothing names it: the runtime, the ARC definers and core lowering keep
  calling the four C names, both diagnostic regimes run as before, and
  `bindProgramAllocator` then renames what is left in every module, wrappers
  included, so the chain is heaptrc → faultalloc → pool → C runtime.
  `materializeBuiltinRuntime` links the allocator into any module that holds one
  of the four names, before its third fragment pass. The optimizer knew `malloc`
  by name and no longer sees it, so the bind states what it knew: `allockind`,
  `allocsize`, `alloc-family` and a `noalias` result on every allocator
  function, and, on a declaration only - a program or unit module's - the
  effects LLVM gives `malloc` and `free`, which let a value be carried across an
  allocation. A definition is never given those effects, because its body
  writes the allocator's own globals and would then be undefined.
- **Pages, not one list per class.** The first version kept one free list per
  class, as the counterfactual it was priced by did, and made knucleotide's
  k = 18 slower: k = 18's keys took k = 12's freed blocks in k = 12's hash order,
  and since the sequence repeats, k = 18's lookups walk the keys in insertion
  order and missed the cache on every compare - 95 ms for that k, against 53 ms
  with reuse switched off. The allocator therefore gives each class 64 KiB pages,
  each with its own free list and live count, resets a page whose last block is
  freed, and returns an empty page beyond a reserve of sixteen to the C runtime.
  k = 18 now takes 49 ms.

## Files changed

- `src/compiler/backend/runtime/fragments/bucle_pool_rt.c`: new, the allocator.
- `src/compiler/backend/runtime/fragments/bucle_rt_alloc.h`: the allocation
  grain and small-block limit, `bucle_rt_alloc_usable`, and the checked door
  `bucle_arc_alloc_sized_checked`.
- `src/compiler/backend/runtime/fragments/bucle_rt_string.h`: the three
  one-block writers and the `data` invariant they keep.
- `src/compiler/backend/runtime/llvm_runtime.cpp`: one definer for
  `bucle_arc_alloc_zeroed` and `bucle_arc_alloc_sized`; the allocator table,
  its declaration before the third fragment pass, `bindProgramAllocator`; and
  both diagnostic passes skipping the allocator's own bodies.
- `include/bucle/compiler/backend/runtime/llvm_runtime.hpp`:
  `bindProgramAllocator` and its calling contract.
- `include/bucle/runtime/arc.hpp`: `bucle_arc_alloc_sized`.
- `src/cli/cmd/compile_engine.cpp`: the bind, last, in the runtime module and in
  every program, unit and standalone module.
- `src/compiler/backend/runtime/runtime_fragment.cpp` and `CMakeLists.txt`: the
  fragment's registration and build.
- `src/compiler/backend/runtime/bucle_abi.json`: `arc_alloc_sized`, and the
  `alloc` domain with its four functions.
- `languages/buchar/runtime/buchar_string_rt.c`,
  `languages/pascalli/runtime/pascalli_string_rt.c`: construction, growth and
  destruction through the helpers.
- `tests/runtime/harvest_runtime_abi.py`: `allocptr` is an optimization fact,
  not a part of a signature.
- `tests/runtime/runtime_abi_baseline.json`: re-harvested; exactly the five new
  symbols added.
- `tests/buchar/cases/compile/t1398_heap_blocks_one_block_strings_and_pool/`:
  strings growing in place and out of their block, copies keeping their text,
  strings of every class and above the largest, a list growing across the class
  limit, and tables freed and rebuilt three times. Heap-balanced.
- `tests/pascalli/cases/compile/heap_blocks_one_block_strings_and_pool_balanced/`:
  `Insert` past a string's block, `Concat` past the class limit, and
  `new`/`dispose` - lowered in the program's own module - beside string
  operations in its runtime module. Heap-balanced, with deep goldens.
- `tests/buchar/cases/compile/t11_string_concat/expected.alloc_fault.txt`: seven
  allocations became four, two per string becoming one; the sites they report
  are unchanged.
- The `expected.ll` of 21 BUCHAR, 232 PASCALLI and 33 BUBAS cases (see
  *Validated*).
- `benchmarks/cross_language/{knucleotide,chudnovsky}/results/ultra5-238v.json`
  and their `content/`: re-recorded with the maintainer's consent.
- `benchmarks/cross_language/knucleotide/README.md`: *What the gap is made of*
  carried to this phase's result.
- `docs/languages/buchar/authoring/benchmarks/cross_language/03_knucleotide_master.md`
  and the pages rendered from both masters.
- `docs/visions.md`: DG-ARC-UPGRADE-1-A and -B with their options.
- `docs/references/development/engineering_constraints.md`: the program
  allocator and the one-block string, as standing rules.
- `docs/todo.md`: the entry, its two gates and its P2 cell removed; classes A,
  S and B freed; `BUCHAR/5-42` added for the shortfall below.
- `docs/references/development/logs/bucle-arc-upgrade-1.spec.md`: the
  specification, moved from `docs/references/phases/` and marked closed;
  `buchar-5-41.spec.md` points to it.
- `docs/references/development/logs/bucle-arc-upgrade-1.md`: this record.

## Generated files regenerated

- `out/generated/` for BUCHAR, PASCALLI and BUBAS with `bucle gen`, before the
  first Dev build. No canonical grammar or language JSON changed, so there is
  nothing to submit; `test.py idempotence --language buchar` confirms it.
- `tests/runtime/runtime_abi_baseline.json` with
  `harvest_runtime_abi.py --write-baseline`.
- The two benchmarks' `content/` with `benchmarks/generate_content.py`, and
  `docs/languages/buchar/benchmarks/cross_language/{knucleotide,chudnovsky}.md`
  with `python tests/docs/render_snippet_docs.py`; no other page changed.
- The moved goldens with `test.py update --deep --force`, their line endings
  restored to the checkout's.
- `out/docs/phase_index.md` with `python tests/docs/generate_phase_index.py`.

## Validated

- Dev and Stable builds: warning-free.
- Dev, complete `parity --deep` of all six suites: BUCHAR compile 1829 passed
  and 1 failed, PASCALLI compile 360, BUBAS compile 150, BUCHAR frontend 203,
  PASCALLI frontend 87 and BUBAS frontend 32 passed. Stable, `parity --deep`:
  BUCHAR compile 1829 passed and 1 failed, PASCALLI compile 360 and BUBAS
  compile 150 passed. The one failure is `t1327_tuple_unpack_widens_literal`,
  the pre-existing BIR drift `BUCHAR/5-41` recorded; it fails identically on a
  Stable tree built before this change and was not rewritten.
- Every moved `expected.ll` was audited by splitting both modules into functions
  and comparing them with the C allocator calls renamed and value, metadata and
  string-constant numbering ignored. No semantic table and no BIR moved, and
  every non-runtime function is unchanged but for renamed calls, except where a
  runtime body is inlined into it. What moved: the four allocator functions and
  `bucle_arc_alloc_sized` were added, and `bucle_arc_alloc` dropped wherever
  only a string had called it; the string constructors, destructors and growth
  sites changed as designed; error reporters differ only in `@str.N`
  numbering; and in a standalone module the allocator is inlined into its
  callers, which is why `bucle_pool_calloc` reads as `bucle_pool_malloc`, a
  `memset` and the allocator's own `calloc` for a large block. `main` moves in
  16 PASCALLI cases: in nine `pascal_string_insert` is no longer inlined into
  it, in four it carries the inlined allocator or string growth, in two the
  in-place append inlined into it is reshaped by the new growth path, and in
  `ptr_alias` the inlined allocator's own stores keep the optimizer from
  carrying a stored value to its print, which it had done across an opaque
  `malloc`; the printed value is the same. In two BUCHAR cases `main` carries
  sparse constructors with the allocator inlined.
- The instruments, before and after, on a string-, list- and assoc-heavy probe:
  HEAPTRC balances at 131 allocations before and 83 after; `--fault-alloc 0`
  counts 141 and 86; and failing each one in turn - all 141, then all 86 - ends
  every run in the out-of-memory diagnostic with exit code 1, with no crash and
  no silent success. t1396 balances at 201 allocations where `BUCHAR/5-41`
  recorded 326.
- Heap balance under `--heaptrc` at `-O 0` and `-O 2` for t1398, the PASCALLI
  case and t1396, each executable run from the shell with exit code 0; without
  `--heaptrc`, the same three and t957 print their goldens at both levels and
  under `--lto thin` and `--lto full`.
- `harvest_runtime_abi.py --check-baseline` reported exactly the five new
  symbols before re-recording; `check_runtime_abi.py`,
  `check_runtime_fragments.py`, `check_runtime_ownership.py`,
  `check_vocabulary_agreement.py` and `check_program_target.py` pass.
- `test.py idempotence --language buchar --build dev`: OK.
- Performance, on the record machine (Ultra 5 238V), each benchmark run with a
  compiler built from the `BUCHAR/5-41` baseline and with this phase's,
  interleaved, `--trials 10`. The per-k probe (minimum of 5 processes) sums
  207.3 → 137.8 ms at 1 000 000 against 115.3 for the all-six counterfactual and
  247.3 for C++, and 50.9 → 31.6 ms at 100 000 against 29.3 and 32.3.
- Every BUCHAR lane that allocates inside its timed bracket - its HEAPTRC census
  grows with the trial count - before and after; the C++ lane's own drift is in
  brackets, being what a lane this phase cannot touch moves by:
  knucleotide, about 203 000 allocations a trial: 51.5 → 31.5 ms at 100 000
  (+4%) and 190 → 144 ms at 1 000 000 (+7%). chudnovsky, about 1 980: 0.262 →
  0.223 ms at 1 000 digits (+4%), 8.59 → 7.53 ms at 10 000 (0%), 336 → 335 ms
  at 100 000 (0%). dijkstra, 8: 0.725 → 0.725 ms (+2%), 23.4 → 24.4 ms (+3%),
  498 → 507 ms (+3%). spectralnorm, 3: 0.306 → 0.306 ms (+1%), 32.2 → 32.0 ms
  (+2%), 994 → 998 ms (0%). heat2d, 2: 0.224 → 0.289 ms (+16%), 2.13 → 2.10 ms
  (+2%), 53.2 → 53.8 ms (-1%). interpreter, 2: 2.31 → 2.31 ms, 55.6 → 54.9 ms,
  1.349 → 1.352 s (each within 2%). matmul, 1: 0.127 → 0.130 ms (-1%), 2.43 →
  2.43 ms (+5%), 187 → 194 ms (+7%). lu, mandelbrot, nbody and
  symbolic_jacobian allocate nothing inside the bracket and moved by no more than
  their C++ lanes did. No benchmark slowed beyond noise.
- Re-recorded with the maintainer's consent, `run.py --build stable --trials 10
  --record ultra5-238v`, from this uncommitted tree: knucleotide, 1.0x C++ at
  100 000 and 0.53x at 1 000 000, where the record said 2.6x and 2.4x;
  chudnovsky, 1.00x, 0.99x and 1.09x at 1 000, 10 000 and 100 000 digits, where
  it said 1.34x, 1.09x and 1.09x. Both previous records dated from 2026-10-21,
  so the change includes the phases between. The records were made before the
  declaration-only effects above were added; the final compiler's per-k probe,
  timed beside the recorded one, sums the same within noise at both lengths.
- `validate_agent_docs.py` and `git diff --check`: clean.

## Remaining risk

- **Deviation from the exit criterion at 1 000 000 bases.** The per-k sums are
  within 7.8% of the all-six counterfactual at 100 000 but 19.5% above it at
  1 000 000. The cause is outside this phase's classes: the allocator is 2% of
  the profile, and the k = 1 to 6 tables, which allocate nothing, run 30 to 45%
  slower than the counterfactual's hand-edited lookup, which `BUCHAR/5-41`
  lowered. `BUCHAR/5-42` owns the analysis and the fix. BUCHAR is below C++ at
  1 000 000; at 100 000 it is at C++, 0.90x in the interleaved run and 1.01x in
  the recorded one, which is within that length's run-to-run noise.
- **A block must never cross allocators.** A pool `free` of a C runtime block
  reads a header that is not there. Every module is bound and no runtime frees
  memory a C runtime function allocated for it; a future emission path that
  skips `bindProgramAllocator`, or a runtime that frees such a buffer, would
  crash rather than leak. The rule is in `engineering_constraints.md`.
- **Memory is held, not returned, below the reserve.** Up to sixteen empty
  64 KiB pages per program are kept for reuse, and a page holding one live block
  holds all of its 64 KiB. A program that frees most of a large structure of
  small blocks keeps its pages until each empties.
- **Single-threaded.** No runtime code starts a thread; one that did would need
  the allocator first.
- **`git status` lists some goldens as modified that are not.** `update --force`
  rewrote every golden of every case it touched in CRLF; their line endings were
  restored to the checkout's and `git diff` shows no change in them, but their
  timestamps moved. Staging clears them.
