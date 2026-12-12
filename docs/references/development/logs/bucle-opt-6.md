<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCLE/OPT-6 - a program's functions are internal

**Commit:** `87f9cdeb` (2026-10-15)

`bir_to_llvm` made a defined function internal only in a unit module, and
there only when it was not exported, so every function of a program module was
external and LLVM would not inline one called once from a hot loop. Found by
`BUCHAR/BENCHMARK-7` (`dijkstra`) and `BUCHAR/BENCHMARK-8`
(`symbolic_jacobian`); `--lto=full` recovered both.

## The gate

`DG-OPT-6-A`, resolved (a) by the maintainer: internal linkage at the linkage
site in lowering, rather than LLVM's internalize pass in the executable
pipelines (b) or no change (c). The analysis is in `docs/visions.md`, *A
program's functions are its own*.

## The change

Step 1 of `bir_to_llvm` keeps a defined function external only when it is
`main`, or a unit's export; a declaration-only stub stays external as before.
A unit module is unchanged. Both compilation modes share the site, so parity
holds by construction. Program globals keep external linkage.

The entry's checks, made before the change:

- **The JIT** looks up `main` alone (`jit.cpp`); `resolveSymbolsInJIT` resolves
  host CRT symbols. Five programs with internal functions - PASCALLI mutual
  recursion and a procedure value, a BUBAS `DEF FN`, two BUCHAR cases - give
  their stdout golden under `bucle run`.
- **The sampling profiler** takes `T` and `t` symbols from `llvm-nm`. In
  `dijkstra.exe` after the change, `heap_push` is `t __bucle.src.9.heap_push`
  and `heap_pop` is inlined into `main`.
- **HEAPTRC's name table** takes every defined function whatever its linkage;
  an inlined function no longer appears as a frame of a leak trace. No golden
  holds a trace.
- **The unwind audit** already reads entries relocated against a section
  symbol, because runtime bodies were internal before.
- **LLVM goldens.** The `expected.ll` goldens are optimised standalone IR, so a
  user function called once disappears from them.

## Measured

Every cross-language BUCHAR lane, built by the unchanged compiler (Stable at
`6ff76a43`) and the changed one (Dev), at `-O 2`, interleaved, smallest of five
rounds of three trials on the i7-10700; every answer agrees between the
builds:

| Program | Change | Program | Change |
| --- | ---: | --- | ---: |
| `jacobian_hand` 100 | -18.9% | `knucleotide` 10^6 | +0.3% |
| `jacobian_symbolic` 100 | -10.5% | `lu` 100 | +1.1% |
| `dijkstra` 500 | -3.3% | `lu` 300 | +0.5% |
| `dijkstra` 2000 | -3.2% | `mandelbrot` 1000 | +1.1% |
| `pi` 10^4 | -1.1% | `matmul` 300 | +1.0% |
| `heat` 300 | -1.5% | `matmul_operator` 300 | +2.2% |
| `heat_units` 300 | +1.9% | `nbody` 10^6 | +0.2% |
| `interpreter` 10^5 | +0.1% | `spectralnorm` 1000 | -1.1% |

- **`dijkstra`.** At `n = 2000`, 0.599 s to 0.567 s; `--lto=full` gave the
  unchanged compiler 0.564 s, so the change recovers what LTO did. The
  i5-8350U's tenth was measured before `BUCHAR/6-13`. At `n = 100`, 15
  interleaved rounds put the change 4% faster (0.82 ms against 0.85 ms).
- **`symbolic_jacobian`.** `residual`, `jacobian` and `solve` are inlined into
  `newton`, `lattice` into `main`. Hand-written 0.481 s to 0.392 s, derived
  0.487 s to 0.434 s, against C++'s 0.437 s.
- **The two Jacobian lanes now part.** Before, the derived lane ran at 0.99x
  to 1.03x the hand-written one; after, 1.08x to 1.13x in six interleaved
  rounds. The two inlined `newton`s count the same `fmul`, `fdiv`, `load`,
  `store` and `fneg`; the derived one has a pair of `fsub`s packed by SLP into
  one 2-wide `fsub` with inserts and extracts, a 2-wide `phi` across the loop,
  and its `sin` and `exp` later. Each lane's optimised IR, codegen only by
  clang, gives 0.388 s and 0.433 s, so the split is in the IR, not in
  placement. Clang's `-O2` over the same unoptimised IR gives 0.436 s and
  0.447 s, and with `-fno-slp-vectorize` 0.424 s and 0.440 s. Not attributed
  further.

Records, re-recorded with Dev at their defaults on the i7-10700:

- `dijkstra`: 1.21x C++ at `n = 100`, 1.33x at 500, 1.26x at 2000 (was 1.25x,
  1.35x, 1.34x). The first `--record` run gave 1.75x at `n = 100`; it was run
  again, and the README now says how far that size moves.
- `symbolic_jacobian`: derived 1.01x, 1.02x, 1.01x C++ and hand-written 0.90x,
  0.91x, 0.90x at `side = 22`, 47 and 100. The record was the i5-8350U's
  (1.11x, 1.07x, 1.16x derived); the maintainer chose to replace it with the
  i7-10700's, as for `interpreter`.

## Goldens

The deep goldens had drifted. Default compile runs compare stdout and errors
only, so `expected.ll`, `expected.bir` and `expected.sem.txt` are checked only
under `--deep`, and the last phase to run the deep gate whole was
`BUCLE/PARITY-1`. The update rewrites a golden whole, so the drift could not be
left behind; each was classified against the unchanged Stable compiler.

- **This phase:** 52 PASCALLI and BUBAS `expected.ll`, and BUCHAR's `t584`,
  `t956` and `t1294`, differ only by the change: user functions inlined and
  removed, or `internal` (`fastcc`), and attribute groups renumbered.
- **Stale before it**, and refreshed: 30 PASCALLI and BUBAS `expected.ll`
  (renumbered strings and labels, x86-64-v3 vector stores, reordered `phi`s,
  and `BUCHAR/6-9`'s string adapters in the 15 `fixed_string_*` cases), 22
  BUCHAR cases' `.ll`, `.bir` and `.sem.txt` (value parameters now immutable,
  `BUCHAR/1-79`'s copy witnesses, `-0.0` negation, renumbering), and three
  `expected.bir` (`-0.0` negation from `BUCLE/LOWER-3` in BUBAS `t26` and
  PASCALLI `std_functions`; a constant shift count materialised twice in
  PASCALLI `bitwise_integer_ops`). The pre-change compiler emits each of them
  byte for byte; no stdout, error or heap golden changed.

Three files the update tool rewrote - `t932`'s `expected.alloc_fault.txt`,
`string_insert_delete_unique`'s `expected.stdout.txt` and `expected.sem.txt` -
are byte-identical to their checkout; Git lists them until its index is
refreshed.

## Files changed

- `src/compiler/lowering/bir_to_llvm.cpp` - the linkage condition and its
  comment.
- `tests/**/expected.ll` (105), `expected.bir` (14), `expected.sem.txt` (6) -
  above.
- `tests/runtime/program_instruction_baseline.json` - re-recorded; below.
- `benchmarks/cross_language/dijkstra/` - `results/i7-10700.json`, `content/`,
  and the README's linkage paragraph and `n = 100` note.
- `benchmarks/cross_language/symbolic_jacobian/` - `results/i7-10700.json` in
  place of `results/i5-8350u.json`, `content/`, and the README's results,
  derived-Jacobian and gap sections.
- `docs/languages/buchar/authoring/benchmarks/cross_language/10_dijkstra_master.md`,
  `11_symbolic_jacobian_master.md`, and the rendered pages.
- `docs/visions.md` - `DG-OPT-6-A`.
- `docs/references/development/engineering_constraints.md` - the linkage
  constraint.
- `docs/references/bir/bir_module_model.md` - the linkage rule.
- `docs/references/phases/buchar-benchmark.md` - the finding as it now stands;
  `OPT-6` out of the re-record recommendation.
- `docs/todo.md` - the entry, its now-empty part heading and the gate row
  removed.
- `docs/references/development/logs/bucle-opt-6.md` - this log.

## The instruction baseline

Default, `--lto thin` and `--lto full` each failed on the same two mnemonics,
once each, and on nothing else; all three come from one function, `t1223`'s
`guarded_tail`, now internal. Both were read by their bytes and are
VEX-encoded:

| Mnemonic | Encoding | Extension |
| --- | --- | --- |
| `vpslld` | `c4 c1 39 72 f0 1f` (xmm, by 31) | AVX |
| `vpmovsxdq` | `c4 42 7d 25 c0` (xmm to ymm) | AVX2 |

Together they widen a 32-bit lane mask to 64-bit lanes. `--write-baseline`
recorded 278 mnemonics, +2 -0; no EVEX-encoded instruction in any
configuration.

## Generated files regenerated

`bucle gen` for `buchar`, `pascalli` and `bubas` before the first Dev build;
no canonical input or generator changed, so nothing was submitted.
`benchmarks/generate_content.py` (only `dijkstra`'s and `symbolic_jacobian`'s
content changed; the SVGs it rewrote with LF endings elsewhere were returned to
CRLF and are unchanged). `tests/docs/render_snippet_docs.py` (only
`dijkstra.md` and `symbolic_jacobian.md` changed). `out/docs/phase_index.md`.

## Validated

- Dev, `--strategy parity`, after the golden updates: BUCHAR compile 1389,
  PASCALLI compile 272, BUBAS compile 146, each with `--deep`; BUCHAR frontend
  201, PASCALLI frontend 79, BUBAS frontend 30 - all passed, 0 failed. Before
  them, `--deep` failed 25 BUCHAR, 74 PASCALLI and 11 BUBAS cases, and the
  unchanged Stable compiler fails 22 of the BUCHAR 25 the same way.
- Every golden update passed its parity gate.
- Stable rebuilt with the change, `--strategy hardcoded`: BUCHAR compile 1389,
  BUCHAR frontend 201, PASCALLI compile 272, PASCALLI frontend 79, BUBAS
  compile 146, BUBAS frontend 30 - all passed, 0 failed.
- `check_program_target.py` on Dev: `--write-baseline` exit 0 (278 mnemonics,
  41581 unwind entries, no EVEX); then the default audit again, exit 0.
- `check_runtime_fragments.py`: the mechanism holds. `check_runtime_abi.py`:
  560 described symbols agree with the 556-symbol baseline.
  `check_runtime_ownership.py`: the invariant holds.
- `bucle run` on five programs with internal functions: stdout as golden.
- Dev and Stable build without warnings. `git diff --check`: clean.
  `validate_agent_docs.py`: one error, not this phase's - `bucle-lower-3.md`
  and `bucle-opt-5.md` still say **Commit:** `pending` for `457438da` and
  `6ff76a43`, which `sync_log_metadata.py` would fill in. That is the
  maintainer's pass, as `OPT-5` left it.

## Remaining risk

- **The Jacobian lanes' split is not explained.** The derived lane is at C++'s
  time and the hand-written one a tenth below it; the IR difference is named,
  its cost is not. A benchmark that compares two spellings of one program can
  now show a schedule difference neither spelling causes.
- **A program object exports nothing but `main`.** Nothing in the repository
  links against a program's functions; an outside workflow that did would
  break at link time, not silently.
- **HEAPTRC traces lose inlined frames.** A leak inside a function inlined into
  its caller is attributed to the caller.
- **The deep goldens drift between phases.** Nothing runs `--deep` by default;
  this phase found 55 stale. The next phase to change IR will pay again unless
  the deep gate is run at each phase's close.
- **No test observes inlining.** A regression to external linkage shows in
  the `.ll` goldens under `--deep` and in the benchmarks, not in a default run.
