<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/1-57 - `insert` and `delete` copy a shared string before writing it

**Commit:** `22bbb7cd` (2026-10-11)

`var t: string = s; insert("!", s, 1);` printed `!abc !abc`: `t` changed with
`s`. Assignment shares a string's payload by retaining it, and core's
`Bk::Insert` and `Bk::Delete` wrote that payload in place with no uniqueness
test. The phase found the same through a list element, a returned global, a
`ref` parameter, a `for ref` element and `insert(s, s, n)` on a shared `s`, and
one case worse than the entry recorded: deleting a byte from a string that is
also a `set[string]` key rewrote the key in place, and the set then found
neither `"key"` nor `"ey"`. PASCALLI's `Insert` and `Delete` reach the same core
arms and did the same, and its `string_aliasing` case recorded the shared write
as its expected output.

## Decision

**DG-1-57-A, resolved by the maintainer: a door in BUCLE's string fragment,
called by core before every in-place write, in every language.** The other
options were the same door opted into through `lower.json`, which would have
kept PASCALLI's defect by configuration; a BUCHAR-owned door in class S, which
reverses DG-6-9-A for two mutators; and a copy at assignment, which changes
every sharing site and makes every `t = s` linear in the string. The record is
in `design_visions_and_plans.md`, *Writing a shared string*, with a pointer in
PASCALLI's design document.

The phase code collided: `docs/references/phases/buchar-1-57.md` was the
specification of `1-60` (`xor`, `nand` and the shifts), with gates DG-1-57-A to
E. At the maintainer's direction it is now `buchar-1-60.md` with DG-1-60-A to E,
and the `1-60` entry links it. The `1-52` log's mention of "DG-1-57-D" is a log
and keeps the name it was written with.

## The repair

`bucle_string_arc_unique(s)` returns `s` when it is null or its count is 1, and
otherwise copies it exactly through the `bucle_string_arc_from_bytes` adapter
and releases the caller's reference. It consumes the reference it is handed and
returns the one to store, which is `bucle_string_arc_append`'s contract, so the
store needs no retain or release.

In core, `Bk::Insert` already had the store-back the door needs: `ArcEnsure`
materializes PASCALLI's null string and stores the handle through the target's
lvalue address. That lookup is now `string_target_address`, and the arm runs
ensure (when the language names one), then the door, then one store. `Bk::Delete`
gains the door and the store. Both apply to a `TypeKind::String` target only; a
`string[N]` is inline storage and has no payload to share. The target's address
comes from `C.addr` first, so a `ref` parameter and a `for ref` element are
replaced where they live, not in a local slot.

BUBAS resolves neither builtin, so it never reaches the door and still defines
no adapter. A PASCALLI program that calls `Insert` or `Delete` now links BUCLE's
string fragment where it did not before, so its LLVM module gains the six
adapter definitions, `bucle_arc_refcount` and the door: the one-off cost of a
shared algorithm, which a PASCALLI program concatenating strings already paid.

## Files changed

- `src/compiler/backend/runtime/fragments/bucle_string_rt.c` -
  `bucle_string_arc_unique`.
- `src/compiler/backend/runtime/bucle_abi.json` - its description.
- `src/compiler/backend/runtime/runtime_fragment.cpp` - its `provides` entry.
- `src/compiler/lowering/ops/lower_ops.cpp` - `rt::kArcUnique`,
  `string_target_address`, `make_arc_string_unique`; the `Bk::Insert` and
  `Bk::Delete` arms.
- `tests/runtime/runtime_abi_baseline.json` - one row,
  `bucle_string_arc_unique`, `ptr(ptr)`; harvested, 543 symbols.
- `tests/buchar/cases/compile/t1225_string_insert_delete_unique/` - new,
  heap-balanced: assignment, list element, `set` key, `record` field, returned
  global, `ref` parameter, `for ref` over shared elements, a source that is the
  shared target, and a unique string written repeatedly.
- `tests/buchar/cases/compile/ai278_string_value_semantics/` - new guide case.
- `tests/pascalli/cases/compile/string_insert_delete_unique/` - new,
  heap-balanced, with `--deep` goldens: assignment, `var` parameter, array
  elements, a unique string.
- `tests/pascalli/cases/compile/string_aliasing/expected.stdout.txt` - `t`
  now prints `hello`, its value before the `Insert` into `s`. This is the
  decision, not a weakened assertion: the case asserted the defect.
- `expected.bir` and `expected.ll` of the eight PASCALLI cases that call
  `Insert` or `Delete` on a heap string: `array_heap_string_element`,
  `default_heap_string_local`, `fixed_string_operations_extended`,
  `record_heap_string_field`, `string_aliasing`, `string_delete_basic`,
  `string_insert_basic`, `string_mutation_chain`.
- `docs/languages/buchar/authoring/buchar_ai_guide_master.md` and the
  generated `docs/languages/buchar/overview/buchar_ai_guide.md` - a string is a
  value under `insert` and `delete`.
- `docs/languages/buchar/design_visions_and_plans.md` - *Writing a shared
  string - DG-1-57-A*.
- `docs/languages/pascalli/design_visions_and_plans.md` - *Writing a shared
  heap string*.
- `docs/references/phases/buchar-1-57.md` renamed to `buchar-1-60.md`, its
  title and gate codes with it.
- `docs/todo.md` - rebased onto the maintainer's revision in `integration`:
  the `1-57` entry, its class K and S memberships, its wave-3 slot and its row
  in the gates table removed; the class-K bullet keeps only
  `PASCALLI/APPEND-1`; the `1-60` entry and its gates-table row name its
  renamed specification and DG-1-60-A to E.
- `docs/references/development/logs/buchar-1-57.md` - this log.

## Generated files regenerated

`bucle gen` for BUCHAR, PASCALLI and BUBAS before the first Dev build, per
policy - but with a Dev binary built before `1-52` merged, whose generator did
not yet emit `1-52`'s `unsignedIntegers` lowering parameter. Generation and the
build succeeded; the first suite run then failed `ai277` and `t1222_uint64`
with signed output. All three languages were generated again with the current
binary and Dev rebuilt (90 objects), and every result below is from that tree;
the PASCALLI goldens written in between pass against it unchanged. The phase
changes no canonical grammar or language JSON. `bucle_rt_abi.h` is regenerated
from `bucle_abi.json` by the build. The BUCHAR AI guide was re-rendered with
`render_snippet_docs.py`.

## Validated

- Dev and Stable built clean; neither build log carries a warning.
- Reproduction, `local/playground/buchar/1-57/alias.bu` and
  `local/playground/pascalli/1-57/alias.pas`: before the change every BUCHAR
  case and the PASCALLI one wrote through the shared payload, on Dev and
  Stable alike. After it, every value is right in the hardcoded lane at `-O 0`
  and `-O 2`, and `--heaptrc` balances (BUCHAR 49/49, PASCALLI 6/6). `t1225`
  compiled by the pre-change Stable binary fails eight of its ten lines.
- Goldens of `t1225`, `ai278` and `string_insert_delete_unique` written by
  `test.py update --write-missing`, parity-gated; the eight PASCALLI cases
  re-recorded with `--deep --force`, parity-gated, line endings restored to
  each file's checked-out form.
- Dev, `--strategy parity --deep`: BUCHAR compile 1295/1310, the 15 being the
  pre-existing deep goldens under *Remaining risk*, with no stdout or runtime
  difference; BUCHAR frontend 201/201; PASCALLI compile 250/265, the 15
  pre-existing `.ll` goldens under *Remaining risk*; PASCALLI frontend 79/79;
  BUBAS compile 145/145; BUBAS frontend 30/30.
- Stable, `--strategy parity`: BUCHAR compile 1310/1310, PASCALLI compile
  265/265, BUBAS compile 145/145.
- `test.py idempotence --build dev` for BUCHAR, PASCALLI and BUBAS: OK.
- `check_runtime_fragments.py`, `check_runtime_ownership.py`,
  `check_vocabulary_agreement.py`: clean. `check_runtime_abi.py`: 547 described
  symbols agree with the 543-symbol baseline. `harvest_runtime_abi.py
  --check-baseline`: matches, 543 symbols, the one added row being the door.
  `bucle run --check-runtime-fragments`: 85/85 externals resolve under JIT. No
  `.buex` was left in the repository root.
- `validate_agent_docs.py` and `git diff --check`: clean.

## Remaining risk

- **A `--deep` PASCALLI `.ll` golden was stale before this phase, in 15 cases
  this phase does not touch** (`fixed_string_basic` and fourteen others). The
  pre-change Stable binary produced byte-identical differences: string
  constants and attribute groups renumbered in BUCLE's string fragment, most
  likely by `1-52`'s two symbols, whose validation ran without `--deep`. Left
  as found. The eight cases this phase re-recorded absorbed the same
  renumbering, since their `.ll` had to change; their `.bir` differs from the
  pre-change output by exactly the door calls and one store per `Delete` of a
  heap string, checked by canonicalizing SSA numbers.
- **Fifteen BUCHAR `--deep` goldens were stale before this phase**: 6 `sem`,
  7 `bir` and 10 `ll` differences in `t583`, `t585`, `t761`, `t925`, `t929`,
  `t931`-`t933`, `t951`, `t957`, `t1171`, `t1172`, `t1177`, `t1185` and
  `t1208`. None calls `insert` or `delete`, none emits the door, and this phase
  changes no semantic code. The `ll` differences are the same renumbering of
  the string fragment's constants; `t1171`'s `bir` lost a literal's store into
  its slot, which is literal lowering. Each golden predates `6-9`, `1-51` and
  `1-52`, which all landed on 2026-10-10. Stdout is right in every one. Left as
  found.
- **An unretained borrow still defeats the count.** 1-58 retains every borrow
  of a top-level ARC handle in BUCHAR; a borrow that does not retain makes a
  shared payload look unique, and the write shows through it, as it did before.
  PASCALLI `const` string parameters were not examined for this.
- **`t1225` is the next number by the high-water rule in `todo.md`**; no
  number was assigned to the phase. It was `t1223` until `BUCHAR/6-8` landed
  `t1223` and `t1224` in integration while this phase was open.
