<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/6-11 - a dynarray's inline store starts on a 32-byte boundary

**Commit:** `428cd0a1` (2026-10-14)

A `dynarray` created with its extents keeps its elements in its own ARC block
(`6-3`), and the store started `round16(40 + 8 rank)` past the payload, behind
a 16-byte ARC header. In a 32-byte-aligned block, which is what the heap
returns for large blocks, a rank-2 or rank-3 store began 16 bytes past a
boundary, so half of every 32-byte vector access spanned two cache lines.
`BUCHAR/BENCHMARK-6` measured this as 15% of `matmul` at `n = 300`. The store
now starts at the first 32-byte boundary past the extents, whatever alignment
the heap gave the block.

## Decision gate

`DG-6-11-A`, resolved by the maintainer as (A'): compute the store's position
from the object's address. The todo entry's (a) used a constant offset rounded
for a 32-byte-aligned block, which would only have swapped the arrays it
misaligns. The options and reasoning are in
`docs/languages/buchar/design_visions_and_plans.md`, *Where a `dynarray`'s
inline store starts*.

## The change

`buchar_collections_rt.c` only. `dynarray_inline_reserve(rank)` is the payload
size ahead of the store: the fixed fields, the extents and 31 bytes of slack.
Every array reserves it, including one created without a store, so the
computed address always lies inside the object or one byte past its end. A
store-less array's null `data` is compared against that address, and an
address further out could equal a neighbouring block's store.
`dynarray_inline_data` rounds the end of the extents up with
`__builtin_align_up`, which clang lowers to `llvm.ptrmask` on the object's own
pointer. The first version cast through an integer instead. That lost the
store's provenance, and the destructor's parameter dropped `readonly` in the
optimized IR. The pointer form keeps `readonly` and also tells LLVM the store
is `align 32`.

Lowering never computes the offset: it reads `data`, and
`kDynArrayFixedHeaderBytes` covers only the header. Both modes therefore run
the same fragment, and parity holds by construction. A store that a resize
moves out of line comes from the allocator, 16-byte aligned, as before.

## Measured

On the i7-10700, not the i5-8350U that the specification measured on. Stable
was built from the base before the edit, so Stable against Dev compares before
and after on one machine. `matmul`, smallest of 20 trials, two runs:

| `n = 300` | before | after |
| --- | ---: | ---: |
| BUCHAR (loop) | 4.43-4.46 ms (1.09-1.10x) | 3.70-3.80 ms (0.94-0.96x) |
| BUCHAR (operator) | 4.22-4.37 ms (1.04-1.07x) | 3.69-3.98 ms (0.94-1.00x) |
| C++ | 4.04-4.06 ms | 3.94-3.96 ms |

The loop lane gains 15%, as the i5-8350U probe predicted.

**`n = 100` is placement, and it is C++'s.** The new record puts both BUCHAR
lanes at 0.73-0.79x C++ there. Built exactly as `run.py` builds it, the C++
binary takes 128-129 µs. The same source built with
`-mbranches-within-32B-boundaries` takes 97 µs, and a build from a relative
source path happened to land at 96.5 µs as well. The BUCHAR lanes take 99-104
µs. The i7-10700 carries the same jump-conditional-code erratum that the README
documents on the i5-8350U. Probes are in `local/playground/cxx/b6_11/`.

## Decisions taken without a gate

- **The record moved to this machine.** The maintainer chose to re-record
  `matmul` on the i7-10700: `results/i7-10700.json` replaces
  `results/i5-8350u.json`. The README's variant table remains the i5-8350U
  measurement from before this phase and now says so.

## Files changed

- **Runtime:** `languages/buchar/runtime/buchar_collections_rt.c`.
- **Tests:** `expected.ll` of `t1185_dynarray_loop_hoist_bir`,
  `t1264_dynarray_alias_facts_bir`, `t1279`, `t1280` and `t1281` (named-type
  hoist and extent-fact cases), `t929_complex_sparse_storage`,
  `t931_complex_linalg_dense`, `t932_complex_linalg_sparse` and
  `t933_complex_linalg_destination_views`. The program module carries the
  inlinable copy of the fragment bodies (P5), so these goldens contain
  `new_shaped` and the destructor. They changed only in those bodies and in
  attribute and value numbering.
- **Benchmark:** `benchmarks/cross_language/matmul/results/i7-10700.json` (new;
  `i5-8350u.json` removed), its `content/` (`results.md`, `provenance.md`,
  `ratio.svg`, `seconds.svg`), and `README.md`.
- **Documentation:** `docs/languages/buchar/authoring/benchmarks/cross_language/08_matmul_master.md`
  and the rendered `docs/languages/buchar/benchmarks/cross_language/matmul.md`;
  `docs/languages/buchar/design_visions_and_plans.md` (DG-6-11-A);
  `docs/references/phases/buchar-benchmark.md` (the defect's constraint
  dropped, and `6-11` taken out of the re-record list); `docs/todo.md` (`6-11` and
  its gate row closed); this log.

## Generated files regenerated

`bucle gen` for BUCHAR, PASCALLI and BUBAS before the first Dev build. No
canonical JSON or generator changed, so nothing was submitted. Benchmark
content was regenerated with `benchmarks/generate_content.py` and the pages
with `render_snippet_docs.py`. The SVGs of every other benchmark, which that
script rewrites with LF endings, were returned to CRLF so they show no change.

## Validated

- Dev and Stable built with no warnings.
- Dev, `--strategy parity`: BUCHAR compile 1374/1374. Only a BUCHAR runtime
  fragment changed, so PASCALLI and BUBAS were not run.
- Stable, `--strategy hardcoded`: BUCHAR compile 1374/1374.
- Dev, `--strategy hardcoded --deep`: before the golden refresh, 18 failures.
  These were deferred `9-2`'s ten cases, failing on the artifacts `9-2`
  records, plus the nine `expected.ll` goldens listed above. `t1185` is one of
  the ten, failing on sem, and also failed `.ll` because of this change. The
  nine were refreshed with `test.py update --deep --force --case <case>` under
  parity. Every other golden the update wrote was restored, so `t1185`'s
  drifted sem golden stays `9-2`'s. After the refresh the same ten fail, on
  the same artifacts.
- `check_runtime_fragments.py`, `check_runtime_abi.py` and
  `check_runtime_ownership.py`: hold.
- `check_program_target.py` fails on `shlb` (x3), identically on the pre-change
  Stable tree. It is the unowned todo entry *Program-target vocabulary omits
  `shlb`*.
- `check_examples.py --build dev --filter buchar`: 46/46.
- `test.py idempotence --language buchar --build dev`: OK.
- `generate_content.py --check`, `render_snippet_docs.py --check`,
  `validate_agent_docs.py`, `generate_phase_index.py`, `git diff --check`:
  clean.

## Remaining risk

- `matmul` and `interpreter` are now recorded on the i7-10700, and every other
  page on the i5-8350U. Absolute times cannot be compared across pages.
- A shaped `dynarray` now uses up to 31 more bytes, and a store-less one
  reserves the same slack. That is negligible for any array a vector loop
  touches.
- An out-of-line store, which an array has after it grows past its capacity,
  is still only 16-byte aligned. No measured loop runs on one.
