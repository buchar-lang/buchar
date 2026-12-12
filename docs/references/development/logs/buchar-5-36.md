<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/5-36 - an `array` index past its extent stops the program

**Commit:** `77c0e3c9` (2026-10-22)

A run-time index outside a fixed `array`'s extent now stops the program with a
diagnostic, as every other BUCHAR bounds check does (DG-1-37-C): with
`var xs: array[int, 2] = [1, 2]; var i: int = 2;`, `print(xs[i])` prints
`array index 2 out of range [0, 2)` and exits 1 instead of printing `2` and
exiting 0. No gate was needed: the expected behaviour was the phase's own, and
the mechanism is the one `dynarray`, `list` and string indices already use.

## Cause and blast radius

Both lowering arms that index a static array computed a row-major offset and
a GEP and checked nothing: the bare subscript in `buchar_lower_subscript_impl`
and the record-field subscript `r.xs[i]` in the member-expression lowering.
Every other indexable kind reaches its element through a checked runtime door
(`buchar_dynarray_addrK`, `buchar_list_addr`, `buchar_string_index`). Measured
with `buchar run` on a build without the fix, then with it:

| Access | Before | After |
| --- | --- | --- |
| `print(xs[i])`, `i` = 2, `array[int, 2]` | prints `2`, exit 0 | trap, exit 1 |
| `print(xs[2])`, a literal index | prints `0`, exit 0 | trap, exit 1 |
| `m[0, c] = 9`, `c` = 3, `array[int, 2, 3]` (flat offset inside the buffer) | overwrites `m[1, 0]`, exit 0 | trap, exit 1 |
| `print(g.xs[i])`, `i` = -1, record field | prints `0`, exit 0 | trap, exit 1 |

The literal index is the same defect: semantics does not refuse a constant
index past the extent, so it reaches the same unchecked arm. A compile-time
refusal of a literal past the extent, as `chr` has (DG-1-38-B), would be a
separate semantic rule; this phase makes it a run-time trap.

## What changed

Class H (lowering), with one new runtime symbol.

- `languages/buchar/runtime/buchar_rt.c`: `buchar_array_index` returns an
  axis index unchanged when it lies in `[0, bound)` and otherwise prints
  `array index <i> out of range [0, <bound>)` and exits 1, worded as
  `buchar_dynarray_oob` and `buchar_list_oob` are. An `array` has no header, so
  the caller passes the compile-time extent. The door was first placed beside
  those two in `buchar_collections_rt.c`; that made a program indexing only an
  `array` link the whole collections fragment, ARC registry included, which
  the deep `.ll` goldens showed, so it sits with the payload-free reporters in
  the scalar fragment, which every program that prints already links.
- `languages/buchar/runtime/buchar_abi.json`: the symbol, `visibility: abi`,
  domain `scalar`, state `crt` like the reporters beside it.
- `languages/buchar/lowering/src/buchar_runtime.cpp`: the symbol joins the
  scalar fragment's `provides`.
- `languages/buchar/lowering/src/lower_ops.cpp`: `buchar_static_array_offset`
  is the one checked offset both arms now take. It checks each axis against its
  own extent rather than the flat offset against the product, so `m[0, 3]` of
  an `array[int, 2, 3]` traps although it lands inside the buffer - the rule
  dynarray addressing follows. Indices are widened as a string index is, so a
  narrow-integer index reaches the `i64` parameter correctly.
- `tests/runtime/runtime_abi_baseline.json`: the one new row, re-recorded with
  `harvest_runtime_abi.py --write-baseline` after `--check-baseline` showed it
  as the only difference.

No canonical grammar or language JSON and no generator input changed, so
nothing was regenerated for this phase or submitted.

## Cost

At `-O 2` the inlinable copy (BUCLE/RUNTIME-14) lets the middle end fold the
check away wherever the index is a constant or a loop bound proves it: in
`benchmarks/cross_language/symbolic_jacobian/jacobian_symbolic.bu`, which
indexes static arrays throughout, no call to `buchar_array_index` remains in
`main` or `newton`. A check no fact proves stays, as a dynarray's does
(DG-6-8-A).

## Cases

All four passed parity before their goldens were written.

- `t1355_static_array_index_in_range`: in-range reads and writes, bare, per
  axis of a rank-2 array, a compound assignment, a `uint8` index, a record
  field, a nested `array[array[int, 2], 2]` and a `for` loop, unchanged.
- `t1356_static_array_index_past_extent_trap`: the todo entry's reproduction.
- `t1357_static_array_axis_past_extent_trap`: a write whose second index is
  past its axis while the flat offset stays inside the buffer.
- `t1358_static_array_field_negative_index_trap`: a negative index through a
  record field.

## Goldens re-recorded

27 cases, all with `test.py update --deep --force` after each drift was
classified against the run before this phase; no `stdout`, semantic or error
golden moved.

- BIR, the intended change - each static-array subscript now carries one
  `buchar_array_index` call per axis: `t584`, `t585`, `t761`, `t925`, `t951`.
- `.ll`, this phase's: the door's body is in the scalar fragment every
  program links, so it shifts the numbering of private runtime string
  constants in every deep `.ll` golden. Seven cases moved by that alone
  (`t583`, `t1171`, `t1172`, `t1177`, `t1294`, `t1323`, `t1327`); in the five
  static-array cases above the door's own strings and body appear as well, and
  no call to it remains in user code at the harness's optimization level.
- `.ll`, stale before this phase - the 18 the removed todo entry listed
  (`t585`, `t761`, `t929`, `t931`-`t933`, `t951`, `t956`, `t957`, `t1185`,
  `t1264`, `t1279`-`t1281`, `t1283`, `t1286`, `t1297`, `t1298`), re-recorded
  at the maintainer's choice. Fifteen differed only in constant numbering.
  Three did not, and none of the three changed between the builds before and
  after this phase: `t929` and `t932` carry the sparse runtime's
  negative-extent refusals (`bucle_rt_extent_error`) that an earlier phase
  added without re-recording, and `t1298` declares `llvm.lifetime.start/end`
  at a different place in the module.

The deep `.ll` observation still pins private constant names, so the next
phase that adds a body to an always-linked fragment will move every deep `.ll`
golden again.

## Validation

Dev regenerated for all three languages and built before the first change;
Dev and Stable both built warning-free after it. BUCHAR compile on Dev: 1780
passed, 0 failed under `--strategy parity`, and 1780 passed, 0 failed under
`--deep` hardcoded, against 1758 passed and 18 failed (the stale `.ll` set)
before the phase. BUCHAR compile hardcoded on Stable: 1780 passed. BUCHAR
frontend parity: 201 passed. `check_runtime_fragments.py`,
`check_runtime_abi.py`, `check_runtime_ownership.py` and
`harvest_runtime_abi.py --check-baseline` pass. No canonical JSON or generator
input changed, so nothing was submitted.
