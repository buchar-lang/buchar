<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/5-40 - a bracket literal passed to a container is built, and `list.remove` compares by value

**Commit:** `2ac70fa8` (2026-11-07)

`l.append([1, 2])` into a `list[array[int, 2]]` appended a buffer nothing
wrote, and with `array[string, 2]` elements the program crashed;
`list[string](["abc", "defg"])` crashed as well. The entry placed the defect
in lowering, but lowering was correct for every position once it had a type:
semantics never typed a bracket literal standing as a container's argument.
The same gap covered every member and constructor that takes one, so all of
them are fixed here. While probing, `list.remove` turned out never to find an
element that owns a string or a collection, because it compared raw bytes. At
the maintainer's direction that defect is fixed in this phase too
(DG-5-40-A).

The phase was opened as `BUCHAR/5-38`, a code the deferred `bigint` phase
already held, and renamed `BUCHAR/5-40` before closing.

## Cause

**The literal.** A bracket literal has no self-type: the slot it fills types
it, at the parent's semantic hook. The `assoc` `put`/`insert` arguments were
claimed that way, but the `list` and `set` element arguments, `extend`, and
the `list[T](...)` / `set[T](...)` constructors were not. The literal kept a
null `resolvedType`, which every element compatibility test accepts, so it
passed semantics unjudged. Lowering's construct op then saw no type and built
nothing, and the container copied in an unwritten stack buffer. A constructor
whose sole argument was a literal could not see it as a collection, so the
5-18 conversion test missed it and stored the literal's address as one
element.

Measured on the unchanged compiler, hardcoded and dynamic at `-O 0`, in Dev
and Stable:

| Probe | Result |
| --- | --- |
| `l.append([1, 2])`, `list[array[int, 2]]`, print `l[0][1]` | an address |
| `l.append(["abc", "defg"])`, `list[array[string, 2]]` | segfault |
| `list[string](["abc", "defg"])` | segfault |
| `list[int]([5, 6, 7])` | length 1, an address |
| `set[int]([1, 2, 2]).len()` | 1 |
| `set[string](["a", "b", "a"])` | segfault |
| `list[array[int, 2]]([1, 2], [3, 4])`, `l.insert(0, [5, 6])` | addresses |
| `l.remove([5, 6])` against a bound `[5, 6]` | nothing removed |
| `s.add([1, 2]); s.contains([1, 2])`, `set[array[int, 2]]` | `false` |
| `list[list[int]]([1, 2])` | runtime error in `list.clone` |
| `l.extend([3, 4])`, `list[int]` | nothing appended |
| `[Named("nm", 3)]` appended to a `list[array[Named, 1]]` | segfault |
| `l.append([1, 2])` into a `list[int]`, `s.add`, `m.put(1, [1, 2])` | accepted, an address stored |

`array[T, n]([...])` and `dynarray[T, d]([...])` were already refused with a
located diagnostic and are unchanged.

**`list.remove`.** `buchar_list_remove` compared each slot to the argument
byte for byte. A `string` or collection leaf is a pointer, so an equal
element built elsewhere never matched. An equal `array[string, 2]`, record,
tuple or `list[int]` element was silently left in place, with a bound
argument as much as a literal. BUCHAR has no `==` for these types, but a
`set` and an `assoc` key already compare them by value through the per-type
key witness.

## What changed

Classes H (semantics), L (lowering) and R (collections runtime).

- `languages/buchar/sem/src/json_hooks.cpp`:
  - `buchar_claim_element_literal` claims a literal element argument through
    `buchar_propagate_bracket_literal_expected_type`, or refuses it as B0007
    when the element type is one no bracket literal builds. It is called from
    the `list` members `append`, `insert` and `remove`, the `set` members
    `add`, `remove` and `contains`, the `assoc` `put`/`insert`, which now also
    refuse an unbuildable literal, and the element loops of both constructors.
  - `buchar_claim_constructor_source_literal` types a sole literal argument of
    `list[T](...)` or `set[T](...)` before the 5-18 conversion test. The
    literal is one element when it nests no deeper than a `T` literal does,
    and the collection to convert otherwise: `list[list[int]]([1, 2])` holds
    one list, and `list[list[int]]([[1], [2, 3]])` holds two. This is the 5-18
    rule (a sole argument that is itself a valid `T` is an element) read for a
    literal; it needed no new decision.
  - `extend` claims a literal as the list itself.
  - `list.remove` is refused by B0040 for an element that owns a string or a
    collection but is not a valid set key (DG-5-40-A).
- `languages/buchar/runtime/buchar_collections_rt.c`: `buchar_list_remove_with`
  compares through the element type's key witness; ownership and compaction
  are those of `buchar_list_remove`. Declared in `buchar_abi.json`, provided
  in `buchar_runtime.cpp`, recorded in `tests/runtime/runtime_abi_baseline.json`.
- `languages/buchar/lowering/src/lower_ops.cpp`: the `remove` arm calls it for
  an aggregate or collection element whose key witness exists. A `string` and
  a `variant` keep their own variants, and an element owning no ARC that is
  not a valid key keeps the byte compare.
- `docs/languages/buchar/design_visions_and_plans.md` records DG-5-40-A;
  `implementation_constraints.md` states the claiming rule; the B0040 page
  lists the `remove` form.

No core source, grammar, lowering JSON or generated product changed.

## Cases

- `t1390_container_argument_array_literal` (heap-balanced): every claimed
  position with a POD and an ARC element - `append` 100 times in a loop,
  `insert`, `remove`, `extend`, `add`, `contains`, an `assoc` value, a
  function returning a list it filled from literals, and both constructors
  with a sole literal read as a conversion and as one element.
- `t1391_list_remove_by_value` (heap-balanced): `remove` of an equal
  `array[string, 2]`, record, tuple and `list[int]` built elsewhere, an absent
  element, and as controls a record of integers, a `float` and a `string`.
- `t1392_container_argument_literal_errors`: B0007 for a literal into an `int`
  element of a `list`, `set` and `assoc`; B0005 for a wrong count; B0003 for a
  wrong element type in a constructor and in `extend`; B0040 for `remove` on a
  record with a `float` field and on a `list[set[int]]`.

All three passed parity before their goldens were written. On the unchanged
compiler `t1390` and `t1391` segfault at their first literal argument, and
`t1392` reports none of its eight errors. No existing golden moved.

## Validation

Stable built, all three languages regenerated, then Dev built before the first
Dev build. Dev and Stable warning-free after the change.

- BUCHAR compile `--strategy parity --jobs auto`: Dev 1824 passed, 0 failed;
  Stable 1824 passed, 0 failed. An intermediate run with the semantic change
  alone passed 1821 of 1821 on Dev.
- BUCHAR frontend `--strategy parity`: Dev and Stable 203 passed, 0 failed.
- `t951_variant_contract` under `--deep`, the one case whose BIR and LLVM
  goldens call a `list.remove` runtime: passed.
- `test.py idempotence --language buchar --build dev`: OK.
- `t1390` and `t1391` by hand at `-O 2`, hardcoded and dynamic: stdout equal
  to the golden, heap balanced.
- `check_runtime_fragments.py`, `check_runtime_abi.py` (583 described symbols
  against the 579-symbol baseline) and `check_runtime_ownership.py`: pass. The
  harvested baseline gained exactly the `buchar_list_remove_with` row.
- The probes behind the table, by hand under `--heaptrc`, hardcoded and
  dynamic at `-O 0` and `-O 2`, plus a sweep through a function, a 1000-append
  loop, owned string temporaries and nested conversions: every shape correct
  and balanced.

## Remaining risk

- **A conversion from a literal builds the literal first.**
  `list[string](["a", "b"])` builds a temporary list from the literal and
  then copies it into the result. The result is correct and balanced, but it
  costs one extra list per evaluation.
- **`remove` on an element that owns no ARC and is not a valid key compares
  bytes.** A `float` element keeps the IEEE edge cases it always had: `-0.0`
  does not match `0.0`, and a `nan` matches its own bit pattern. A record of
  numerics that carries padding is compared through the padding too. Neither
  was in this phase's scope, and neither changed.
- **A fixed-string element** has no key witness and stays on the byte
  compare, as before.
