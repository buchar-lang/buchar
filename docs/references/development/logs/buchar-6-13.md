<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/6-13 - an append inlines and keeps a loop's hoisting

**Commit:** `28bd87ce` (2026-10-14)

`list.append` was a call of `buchar_list_append`, which LLVM kept out of line
although its body is in the program module: the doubling loop and the checked
reallocation made it too large to inline. After the call a loop reloaded and
re-checked the header of every `dynarray` it subscripted. `BUCHAR/BENCHMARK-7`
measured `dijkstra`'s breadth-first search over a `list[int]` at 1.24-1.4x
C++'s, against 0.73-1.0x over a pre-sized `dynarray`. Forcing the call inline
recovered only a fifth of that gap. The inlined body still copied the element
with an untyped `memcpy` of a size read at run time, and copied it in through
an indirect call on the list's element descriptor.

## Decision gate

`DG-6-13-A`, resolved by the maintainer as (c'): growth out of line in the
fragment, plus a slot door through which lowering stores an element with no
ARC part typed. Plain (b), where lowering emits the capacity test itself, was
rejected because it would restate `BucharList`'s layout in lowering. Scope is
`list`. Set and `assoc` insertion hash their key and have no fixed-size fast
path. The maintainer also chose to re-record `dijkstra` on the i7-10700.

(c') alone left a loop that appends reloading every `dynarray` header after
each conditional append: 1.14-1.16x C++. The maintainer asked for that to be
fixed in this phase. Two existing rules removed it, so neither needed a new
gate: DG-6-3-A's allowlist gained `append`, and the list's counts took
DG-6-5-B's header type. The reasoning for all of it is in
`docs/languages/buchar/design_visions_and_plans.md`, *Appending to a list*.

## The change

**Runtime.** In `buchar_collections_rt.c`, `buchar_list_reserve` keeps only its
capacity test. The doubling and reallocation moved to a `static` helper,
`list_grow`, whose prototype carries `__attribute__((noinline, cold))`. The
attribute is on the prototype because `check_vocabulary_agreement.py` reads
only the specifiers after the last `)` and would take an attributed definition
for an unclaimed external symbol. `buchar_list_append`, `insert` and `extend`
therefore inline their capacity test, and growth stays a call.
`check_runtime_ownership.py` accepts the program module's private copy of the
cold helper. The new `buchar_list_append_slot(list)` reserves, counts the new
slot and returns its address. It is described in `buchar_abi.json`, listed in
the fragment's `provides` vector, and harvested into the ABI baseline.
`BucharList`'s `len`, `cap` and `elemSize` are now `dynarray_header_int`
(`_BitInt(64)`). Size and alignment are unchanged, and nothing outside the
fragment reads the struct.

**Lowering, the store.** In `languages/buchar/lowering/src/lower_ops.cpp`,
`append_list_plain_element` handles an element whose storage is a plain
integer or real: not an inline aggregate, and BIR kind `I` or `F`. Lowering
calls the slot door, marks the slot typed as DG-6-5-A marks a `dynarray`
element, and stores the value with `store_ty`. Two sites use it: the
`.append` method, and `append_list_elements`, which serves the `list[T](...)`
constructor and the bracket literal. Every other element keeps the staging
buffer and `buchar_list_append`.

**Lowering, the allowlist.** `LoopHeaderScan` accepts `.append` on a receiver
of type `list` when every argument is header-inert
(`buchar_header_inert_type`), the rule a builtin call meets. Any other method
still makes the loop unstable. So do an append with a collection argument and
an append on a `ref` receiver, whose type is the reference.

Both lowering edits are language source that both pipelines call, and no op
was added, so no P3/LA5 site changed.

**In the program.** In `dijkstra`'s search, `depth` is read through
`buchar_dynarray_at1` from a header hoisted on loop entry. The slot door
inlines at all four appends, and `len`, the list's store pointer and its
element size stay in registers. An append costs a capacity load, the length
store and the element store, tagged `long long`.

## Measured

All on the i7-10700. The "before" executables were built by the Dev tree before
the change, and every other figure by the same tree after it.

The breadth-first search alone, smallest of 20 trials over five interleaved
rounds, as a ratio to the C++ lane's search, whose queue is a `std::vector`
grown by `push_back`:

| Queue | n = 250 | n = 1000 | n = 2000 |
| --- | ---: | ---: | ---: |
| `list[int]`, before | 0.616 ms (1.04) | 14.9 ms (1.47) | 64.3 ms (1.49) |
| `list[int]`, slot door and cold growth only | 0.368 ms (0.62) | 12.1 ms (1.19) | 50.7 ms (1.18) |
| `list[int]`, final | 0.408 ms (0.69) | 10.9 ms (1.07) | 45.2 ms (1.05) |
| pre-sized `dynarray` | 0.341 ms (0.58) | 7.97 ms (0.79) | 35.6 ms (0.83) |
| C++ | 0.591 ms | 10.1 ms | 43.1 ms |

Measured step by step in one interleaved run, the allowlist took the search
from 1.18x to 1.10x C++ at `n = 2000` and from 1.16x to 1.08x at 1000. The
header type then took it to 1.09x at 2000, within noise, and to 1.02x at 1000.
At `n = 250`, where the search fits in cache,
the final build is about a tenth slower than the slot-door-only one in both
runs that compared them, but still 0.69x C++.

The whole program, smallest of 3 trials over three interleaved rounds, moved
from 27.6 to 26.6 ms at `n = 500` and from 0.601 to 0.573 s at 2000, because
the search is a tenth of a trial. The re-recorded `dijkstra` puts BUCHAR at
1.25x, 1.35x and 1.34x C++ at `n` = 100, 500 and 2000: Dijkstra's heap is
nine tenths of a trial and is unchanged.

## Decisions taken without a gate

- **Two follow-ons on established rules.** The allowlist entry meets the rule
  `implementation_constraints.md` sets for any addition: an append with
  header-inert arguments writes only the list and cannot change a `dynarray`
  header. The header type repeats DG-6-5-B for the same aliasing reason. Both
  constraints now name the list.
- **The BUD list read and `list[T](collection)` keep the copying append.**
  The gate's recommendation named the BUD list read as well. Its element is
  built by a witness into a zeroed staging slot, in core lowering, and an
  input-bound loop does not show the cost. Both sites still gain the inlined
  capacity test.
- **The tag on the slot store.** The slot is registered with
  `mark_typed_address`, which binds every list kernel to DG-6-5-A's rule. All
  of them read an element as bytes.
- **The record moved to this machine.** `results/i7-10700.json` replaces
  `results/i5-8350u.json`. The README's variant table and its `n = 100` note
  stay the i5-8350U measurements and now say so. Its breadth-first paragraph is
  re-measured.

## Files changed

- **Runtime:** `languages/buchar/runtime/buchar_collections_rt.c`,
  `languages/buchar/runtime/buchar_abi.json`,
  `languages/buchar/lowering/src/buchar_runtime.cpp`,
  `tests/runtime/runtime_abi_baseline.json`.
- **Lowering:** `languages/buchar/lowering/src/lower_ops.cpp`.
- **Tests:** new `tests/buchar/cases/compile/t1285_list_append_plain_element/`
  (`main.bu`, `expect_heap_balance`, `expected.stdout.txt`) and
  `t1286_list_append_slot_bir/` (also `expected.sem.txt`, `expected.bir`,
  `expected.ll`). `t1286` pins both sides of the allowlist rule: a loop that
  appends an `int` keeps `buchar_dynarray_at1`, and one that appends a
  `list[int]` falls back to `buchar_dynarray_addr1`.
  `t1283_collection_assign_door_bir`'s `expected.bir` and `expected.ll` were
  refreshed. Its list literals take the slot door, and its `.ll` no longer
  reloads the list's `len` after the element store.
- **Benchmark:** `benchmarks/cross_language/dijkstra/results/i7-10700.json`
  (new; `i5-8350u.json` deleted from the working tree), its `content/`
  (`results.md`, `provenance.md`, `ratio.svg`, `seconds.svg`) and `README.md`.
- **Documentation:** `docs/languages/buchar/authoring/benchmarks/cross_language/10_dijkstra_master.md`
  and the rendered `docs/languages/buchar/benchmarks/cross_language/dijkstra.md`;
  `docs/languages/buchar/design_visions_and_plans.md` (*Appending to a list*);
  `docs/languages/buchar/implementation_constraints.md` (DG-6-5-A's rule
  extended to the slot, the allowlist's `append`, the list's header type);
  `docs/references/phases/buchar-benchmark.md` (the constraint dropped, `6-13`
  out of the re-record list); `docs/todo.md` (`6-13` and its gate row
  closed); this log.

## Generated files regenerated

`bucle gen` for BUCHAR, PASCALLI and BUBAS before the first Dev build. No
canonical JSON or generator changed, so nothing was submitted. ABI baseline by
`harvest_runtime_abi.py --write-baseline`. Benchmark content by
`benchmarks/generate_content.py`, after which the other benchmarks' SVGs it
rewrote with LF endings were returned to CRLF and dropped out of the diff.
Pages by `render_snippet_docs.py`.

## Validated

On the final tree:

- Dev and Stable built with no warnings.
- Dev, `--strategy parity`: BUCHAR compile 1379/1379, BUCHAR frontend 201/201,
  PASCALLI compile 271/271, PASCALLI frontend 79/79, BUBAS compile 145/145,
  BUBAS frontend 30/30.
- Stable, `--strategy hardcoded`: BUCHAR compile 1379/1379.
- Dev, `--strategy hardcoded --deep`: 1369/1379. The ten failures are the ten
  the Stable tree failed before the change (deferred `9-2`'s drifted goldens).
  `t1283` failed first on BIR and `.ll` from the slot door, and then on `.ll`
  from the header type. Each time it was refreshed under parity, and its diff
  showed only that change.
- `t1285`'s output matched the pre-change Stable compiler's byte for byte.
- `check_vocabulary_agreement.py`, `check_runtime_fragments.py`,
  `check_runtime_ownership.py`, `check_runtime_abi.py` hold;
  `harvest_runtime_abi.py --check-baseline` matches after recording the one new
  symbol.
- `check_examples.py --build dev --filter buchar`: 46/46.
- `test.py idempotence --language buchar --build dev`: OK.
- `validate_agent_docs.py` reports stale commit metadata in the `6-10`, `6-11`
  and `6-12` logs, which still say `pending` for committed phases. It predates
  this phase, and `sync_log_metadata.py` repairs it.

## Remaining risk

- `check_runtime_fragments.py` check 11 pins the `dynarray` header's alias tag
  only. Nothing fails if a list count is read through an `int64_t*`, which
  would put two tags on one field.
- At `n = 250` the final search is about a tenth slower than the slot door
  alone, and the cause was not isolated.
- `t585_arc_static_array_return`, one of `9-2`'s drifted goldens, now also
  differs by its seven list appends taking the slot door. `9-2`'s refresh will
  take that with the rest.
- `dijkstra`, `lu`, `matmul` and `interpreter` are recorded on the i7-10700,
  and every other page on the i5-8350U.
