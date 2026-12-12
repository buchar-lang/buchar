<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/5-41 - assoc string-key lookups without allocation or repeated probing

**Commit:** `1ca7209c` (2026-11-08)

knucleotide's BUCHAR lane ran 2.14x C++ at 1 000 000 bases and 2.67x at
100 000. The analysis that scheduled this phase priced each cost by editing the
lane's own IR, and four of the six lay between an `assoc` operation and its
table: a two-block heap string built for every lookup key, a second hash and
probe after `contains`, two staging copies on every insertion, and an indirect
call to the key witness inside every inlined probe. This phase removes all
four. On the record machine the lane now runs **0.66x C++ at 1 000 000** and
**1.57x at 100 000**; the per-k sums fell from 623 to 201 ms and from 86 to
50 ms, within 9% and 1% of the counterfactual that removed the same costs.

- **Key views (DG-5-41-A, option A).** A string `let` bound to a slice of an
  immutable string - a `let`, or a parameter no write reaches - is lowered to a
  stack payload pointing into the source's bytes when every use is the first
  argument of `contains`, `remove`, `insert` or `put` on a `string`-keyed
  assoc, the single index of a subscript of one, or `.len`. The analysis walks
  the scope that owns the declaration, through the AST visitor's parent edges,
  and refuses any other use and any use inside a nested function. The payload
  sits behind a 16-byte ARC header whose refcount (2^62) no release reaches, so
  the scope-exit release is unchanged and frees nothing. `insert` and `put`
  copy a view into a real string first (`bucle_string_arc_from_bytes`), which
  the statement boundary releases after the table's copy-in. The slice's
  bounds are checked inline with two unsigned compares, and an out-of-range
  slice calls the slice kernel itself, so the trap and its message are the
  allocating slice's.
- **One probe (DG-5-41-B, option A).** `BucharAssoc` gains `memo`, the slot the
  last successful `contains` found. `value_addr` tries it with one key
  comparison and consumes it either way; rehash, `remove`, `clear` and
  assignment clear it. The comparison decides, never the memo.
- **Staging only for aliasing.** `insert` and the new-key path of `put` stage
  their key and value only when one lies inside the table's own key or value
  storage, which a rehash would free. No lowering call can pass such an
  argument - `emit_set_elem_to_ptr` always stages into a stack slot - so the
  copies no longer run. `put`'s replace path keeps its staging: an in-place
  copy-in of a value aliasing its own slot needs it.
- **A direct witness.** `buchar_assoc_contains` and `buchar_assoc_value_addr`
  take the key witness as a third argument, which lowering names statically
  (`assoc_key_witness`); once inlined, the probe calls it directly and the hash
  inlines with it. A null argument falls back to the table's own witness. Only
  these two changed signature: they are the probes a loop inlines, and the core
  `.bud` reader calls `put` by name with the neutral signature.

## Files changed

- `languages/buchar/runtime/buchar_collections_rt.c`: `memo`;
  `assoc_find_with`; `assoc_aliases_storage` and `assoc_insert_new`, shared by
  `insert` and `put`; the witness argument of `contains` and `value_addr`.
- `languages/buchar/runtime/buchar_abi.json`: the two signatures and their docs.
- `tests/runtime/runtime_abi_baseline.json`: re-harvested; exactly those two
  rows changed.
- `languages/buchar/lowering/include/bucle/langs/buchar/lowering/context.hpp`:
  `keyViews`.
- `languages/buchar/lowering/src/lower_ops.cpp`: `assoc_key_witness` and its
  use at the three probe sites; `key_view_use_admitted`,
  `key_view_source_admitted`, `key_view_candidate`, `buchar_try_lower_key_view`
  and `buchar_materialize_key_view`; the view path in
  `impl_buchar_lower_value_decl` and the materialisation in the `insert`/`put`
  arm.
- `tests/buchar/cases/compile/t1396_assoc_string_key_views/`: views through
  every admitted position, over a parameter and an immutable `let`, including
  the empty key; four shapes that must stay strings; the memo against a
  different key, a removal and a rehash; the witness for `int`, record and
  tuple keys. Heap-balanced.
- `tests/buchar/cases/compile/t1397_assoc_key_view_slice_out_of_range/`: a view
  in range, inverted, and out of range, where it traps with t1065's message.
- `benchmarks/cross_language/knucleotide/README.md`: *What the gap is made of*
  rewritten from the counterfactual measurements and this phase's result.
- `docs/languages/buchar/authoring/benchmarks/cross_language/03_knucleotide_master.md`
  and the page rendered from it: a k-mer used only as a key is no longer an
  allocation, and the recorded results predate that.
- `docs/languages/buchar/design_visions_and_plans.md`: DG-5-41-A and -B with
  their options.
- `docs/languages/buchar/implementation_constraints.md`: a string slot may hold
  a key view, and what may receive one.
- `docs/todo.md`: the entry, its two gates and its P1 cell removed; classes L
  and R freed; the worktree note restated for `ARC-UPGRADE-1` alone.
- `docs/references/development/logs/buchar-5-41.spec.md`: the specification,
  moved from `docs/references/phases/` and marked closed; the successor's
  specification points to it.
- `docs/references/development/logs/buchar-5-41.md`: this record.

## Generated files regenerated

- `out/generated/` for BUCHAR, PASCALLI and BUBAS with `bucle gen`, before the
  first Dev build. No canonical grammar or language JSON changed, so there is
  nothing to submit; `test.py idempotence --language buchar` confirms the
  generated products are unchanged.
- `docs/languages/buchar/benchmarks/cross_language/knucleotide.md` with
  `python tests/docs/render_snippet_docs.py`; no other page changed.
- `tests/runtime/runtime_abi_baseline.json` with
  `harvest_runtime_abi.py --write-baseline`.
- The `expected.bir` and `expected.ll` of t957 and the `expected.ll` of t1297,
  with `test.py update --deep --force` (see *Validated*).
- `out/docs/phase_index.md` with `python tests/docs/generate_phase_index.py`.

## Validated

- Dev (`llvm-mingw-release-dev`) and Stable (`llvm-mingw-release-stable`)
  builds: warning-free.
- `test.py run buchar compile --strategy parity --jobs auto --build dev`: 1829
  passed, 0 failed.
- `test.py run buchar compile --strategy parity --deep --jobs auto --build
  stable`: 1828 passed, 1 failed. The failure is
  `t1327_tuple_unpack_widens_literal`, whose BIR now carries five more
  `cast.f64`; it uses no assoc and no slice, its golden was last written by
  `BUCHAR/1-84` on 2026-10-15, and several core phases have landed since. It is
  pre-existing `--deep` drift, the deferred `9-2`'s subject, and was not
  rewritten.
- t957 and t1297, the only assoc cases with deep goldens, passed `--deep` on
  the Stable tree before it was rebuilt with this change and failed on Dev
  after it. Normalised for value numbering, t957's BIR differs by exactly the
  new witness operand of 11 `value_addr` and 2 `contains` calls; its LLVM IR
  additionally inlines `buchar_assoc_insert` at 12 sites, now that it allocates
  nothing; t1297's LLVM IR differs only in TBAA metadata numbering, which the
  `memo` field shifts. Their `stdout` and `sem` goldens did not move. The
  `bir` and `ll` goldens were rewritten and pass `--deep` on both trees.
- t1396 and t1397 pass `parity --deep`. Under `bucle run --heaptrc` in both
  modes t1396 balances 326 allocations and t1397 traps with t1065's message.
  t1396 compiled with `--heaptrc` at `-O 0` and `-O 2` and run from a shell
  exits 0, balanced, with stdout equal to its golden. Exactly the five intended
  bindings become views (one in `kmers`, four in `views`); `kept` and `memo`
  form none. Its k-mer line agrees with Python's `collections.Counter`.
- `harvest_runtime_abi.py --check-baseline` reported exactly the two changed
  signatures before re-recording; `check_runtime_abi.py`,
  `check_runtime_fragments.py` and `check_runtime_ownership.py` pass.
- `test.py idempotence --language buchar --build dev`: OK.
- Performance on the record machine (Ultra 5 238V). The per-k probe (the
  benchmark's `count` timed per k, minimum of 3 processes) sums 622.7 → 201.3 ms
  at 1 000 000 bases against the counterfactual's 185.4 and C++'s 290.6, and
  85.7 → 50.3 ms at 100 000 against 49.9 and 32.9. `run.py --build dev --trials
  10`: BUCHAR 0.206 s against C++ 0.312 s (0.66x) at 1 000 000, and 0.0562 s
  against 0.0359 s (1.57x) at 100 000; every report equals the reference's.
- In the `-O 2` IR of `knucleotide.bu`, `main` holds no indirect call to a key
  witness, and the k-mer loop allocates only on the insert path and on the
  view's out-of-range path, where the slice kernel traps.
- `validate_agent_docs.py` and `git diff --check`: clean.
- PASCALLI and BUBAS were not run: no file either language builds changed.
  The package scope runs all three.

## Remaining risk

- **The view's safety rests on the use analysis.** A view owns nothing and has
  no NUL, so a position wrongly admitted would read freed or unterminated
  bytes. The admitted list is explicit and names member calls by spelling, so
  a future assoc method is refused until it is added; the constraint is stated
  in `implementation_constraints.md`.
- **A parameter source is trusted not to change under the view.** A borrowed
  `string` parameter whose caller's variable the body appends to through a
  module global would already alias in place; the view adds a reader of the
  same bytes, not a new hazard.
- **What remains at 100 000 is the new key**, a string of two heap blocks from
  the CRT heap, which `BUCLE/ARC-UPGRADE-1` owns. The published knucleotide
  record predates this phase, as its page now says; re-recording is that
  phase's.
- **Deviation from the specification:** it asked for a regression case that
  inserts a table's own key or value while forcing a rehash. No BUCHAR program
  can pass such an argument, because lowering stages every key and value in a
  stack slot first, so the aliasing branch is defensive and unreached; t1396
  covers insertion through rehash with ordinary arguments.
