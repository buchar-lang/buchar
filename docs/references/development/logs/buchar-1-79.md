<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/1-79 - an aggregate copy emits the witness it copies through

**Commit:** `6ace5e59` (2026-10-14)

`type tagged = record: v: variant; items: list[int]; ::`,
`var ts: array[tagged, 2]; ... ts[1] = ts[0];` left both elements holding one
list. Found by `BUCHAR/6-12`. On the base build it also leaked one block and
released another twice, and the copied `variant` read back as freed memory.
The maintainer also asked for a fix of a risk `1-78` recorded: core's
assigned-literal marker emitted a type's witness without the `variant` names,
and a witness is emitted once by name.

## The mechanism

A copy of an aggregate whose leaves are more than strings copies those leaves
in through the type's element witness, `__arc_elem_witness_<T>`. Core's copy
sites only looked the witness up (`aggregate_witness_if_defined`). With none
found they copied non-string leaves as bytes, so the two values shared them.
Only BUCHAR's declaration paths emitted a witness, so whether one existed
depended on what had been lowered before:

- `ts[1] = ts[0]`, the queued case: `tagged` is declared only as the array's
  element, and the array's own witness walks its elements inline.
- **Inside a `def`**, which is lowered before the program's own declarations.
  `d = [src[0], src[1]]`, `var d: dynarray[tagged, 2] = [src[0], src[1]]`,
  a static array declared or assigned from such a literal, a tuple literal,
  and `b.t = src[0]` all aliased the source and released it twice.

The literal marker, `emit_collection_elem_mark`, was the one core site that
did emit a witness, and it passed no `variant` names. A body it emitted first
would have stood for every later caller. No probe reached that order, because
BUCHAR's declaration marker always ran first. It is now ruled out by
construction rather than by order.

## The fix

- **Core `ensure_aggregate_witness_from_table`** returns a type's witness,
  emitting it from the Tier-B `collectionCloneFns` table if no site has. It
  passes every name BUCHAR's own emission passes. `emit_collection_elem_mark`
  calls it. So do the two aggregate arms of `impl_assign_value_at`, the
  static-array literal (also ensured for its element type before the copy loop)
  and the element or variable copy. The `dynarray` literal assignment ensures
  its element type's witness before population.
- **The table gained `variant_copyin`, `variant_retain` and
  `variant_destroy`** in both `collectionCloneFns` tables of
  `buchar_lower.json`. The generated `package.cpp` and `lowering_engine.cpp`
  were regenerated and submitted. The dynamic pipeline reads the same JSON, so
  both modes see the same names.
- **BUCHAR `buchar_copy_aggregate`** wraps core's `impl_copy_aggregate`, and
  all nine BUCHAR call sites use it. It emits the witness first, only for a
  borrowed source, a real destination and an aggregate with a non-string leaf.
  A string-only aggregate keeps core's inline walk, and a staging buffer copies
  nothing in, so neither emits a function it did not emit before.
  `construct_dynarray_value` ensures the element witness before core populates
  a literal, rather than only marking the array afterwards.

No op was added. The core helper takes its names from the table, as `6-12`'s
assign doors do.

## Coverage

Two heap-balanced cases, each parity-gated before its golden was written:

- `t1292_aggregate_copy_emits_its_witness` - every `def`-first position above.
  The base build over-releases three blocks.
- `t1293_element_assign_copies_variant_record` - the queued case, with nothing
  else in the program copying a `tagged`. The base build prints a freed
  `variant`, shares the list, leaks one block and over-releases two.

32 probes under `local/playground/buchar/1-79/` ran under `--heaptrc` at
`-O 0` and `-O 2`, with identical output at both levels.

## Files changed

- **Core:** `src/compiler/lowering/ops/lower_ops.cpp`.
- **Language:** `languages/buchar/lowering/buchar_lower.json`,
  `languages/buchar/lowering/src/lower_ops.cpp`, and the submitted
  `src/package.cpp` and `src/lowering_engine.cpp`.
- **Tests:** `t1292`, `t1293`.
- **Documentation:** `docs/languages/buchar/implementation_constraints.md` (a
  copy site emits the witness it copies through); `docs/todo.md`; this log.

## Generated files regenerated

`bucle gen --language buchar`, then `bucle submit --language buchar --what
all`. Of the 66 indexed records, only `package.cpp` and `lowering_engine.cpp`
changed, each in the two table literals alone.

## Validated

- Dev and Stable built with no warnings.
- Dev, `--strategy parity`, every suite because core lowering changed: BUCHAR
  compile 1386/1386, BUCHAR frontend 201/201, PASCALLI compile 271/271,
  PASCALLI frontend 79/79, BUBAS compile 145/145, BUBAS frontend 30/30.
- Stable, `--strategy hardcoded`, built from the submitted products: BUCHAR
  compile 1386/1386.
- Dev, `--strategy hardcoded --deep`: 1376/1386. The ten failures are the
  drift `6-12`, `1-77` and `1-78` recorded. All 19 failing artifacts are
  byte-identical to a build of the sources before `1-77`, and every other deep
  golden passes, so no deep golden moved.
- `harvest_runtime_abi.py --check-baseline` (556 symbols, unchanged),
  `check_runtime_abi.py`, `check_runtime_fragments.py`,
  `check_runtime_ownership.py` and `check_vocabulary_agreement.py` hold.
- `check_examples.py --build dev --filter buchar`: 46/46.
- `test.py idempotence --language buchar --build dev`: OK.
- `git diff --check`: clean. `validate_agent_docs.py` reports only that the
  `1-77` and `1-78` logs still say **Commit:** `pending`; the maintainer's
  closing `sync_log_metadata.py` pass resolves both.

## Remaining risk

- Core sites outside the assignment op still only look a witness up, notably
  `impl_copy_aggregate` itself and the scope-exit and global teardown walks.
  BUCHAR reaches the first only through its wrapper, and the release walks run
  after a declaration has emitted the witness. A language that calls
  `impl_copy_aggregate` directly keeps the old order dependence. PASCALLI
  supplies no clone table, so the table helper emits nothing for it and its
  output is unchanged.
- The branch is based on `1-78` (`0d823b00`), not yet on `integration`.
