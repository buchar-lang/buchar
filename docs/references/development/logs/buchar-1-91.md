<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/1-91 - a standalone array literal releases its elements

**Commit:** `166e4ddc` (2026-11-07)

`def pair() -> array[string, 2]: return ["abc", "defg"]; ::` no longer leaks.
Each call left 4 heap blocks behind under `--heaptrc`; a loop of 1000 calls
left 4000. The entry placed the leak in the return, but it was in the literal:
passing the same literal as an argument leaked the same 4 blocks per call. One
registration closes both.

## Cause

A bracket literal standing on its own - a return value, an argument - is
lowered by the StaticArray arm of `impl_buchar_lower_list_construct` into a
scratch buffer. `store_static_array_literal` moves every owned element into
that buffer, so the buffer owns them, but the arm never registered it as an
owned aggregate rvalue. That breaks the standing rule that such a value
publishes its address and registers on the statement frame. Nothing released
the literal's own references:

- the StaticArray arm of `impl_buchar_lower_return` copies each leaf in for the
  caller and leaves the source to drain, which it never did;
- a borrowed argument only reads the buffer, and an `own` parameter takes its
  own copy.

A declaration, an assignment, a record field and a tuple element were already
balanced. The first two build the literal into their own storage; the tuple
arm withdraws the buffer, which until now was a no-op. Measured before the
change, hardcoded on Stable and hardcoded and dynamic on Dev at `-O 0`; the
first row also at `-O 2`. Each row is one probe program:

| Probe | Blocks left |
| --- | --- |
| `return ["abc", "defg"]`, one call bound | 4 |
| the same, two calls discarded | 8 |
| the same, 1000 calls in a loop | 4000 |
| `return [s + "x", "d" + s]`, one call | 4 |
| `return [list[int](1), list[int](2)]`, one call | 4 |
| a literal returned on either arm of an `if`, 10 calls | 40 |
| one rank-2 and one array-of-arrays literal return | 24 |
| a record and a tuple returned with a literal field or element | 4 |
| `assoc.put(1, ["abc", "defg"])` | 4 |
| one borrowed and one `own` argument | 8 |

## What changed

Class L (lowering), one site.

- `languages/buchar/lowering/src/lower_ops.cpp`: the StaticArray arm of
  `impl_buchar_lower_list_construct` registers its buffer with
  `noteArcAggregateTemp` when the element type owns ARC, after making sure the
  per-type witness exists. This is what the `array[T, n](...)` constructor
  already does for its buffer. A consumer that moves the buffer withdraws it as
  before; every other consumer leaves it to the statement drain.

No core, generator, grammar, semantic or runtime source changed, and no
product needed regenerating.

## Cases

- `t1387_array_literal_return_ownership` (heap-balanced): a literal return
  bound, discarded, inside an expression and in a 1000-call loop; concatenated
  elements; a `list[int]` element type; a return on each arm of an `if`; a
  rank-2 array and an array of arrays; a borrowed and an `own` argument; and,
  as controls, a bound array, a record field and a tuple element. It passed
  parity before its golden was written. On the unchanged compiler it leaks
  4068 blocks.

No existing golden moved.

## Validation

Stable built, all three languages regenerated, then Dev built before the first
Dev build. Dev and Stable warning-free after the change.

- BUCHAR compile `--strategy parity --jobs auto --build dev`: 1818 passed,
  0 failed.
- `t1387` under `--strategy parity` on Dev and on Stable: passed.
- The probes behind the table, by hand under `--heaptrc`, hardcoded and
  dynamic at `-O 0` and `-O 2`: every shape balanced.
- The 51 BUCHAR compile cases declaring an array of strings or collections,
  compiled and run under `--heaptrc` outside the harness: every one exits 0
  with nothing live, apart from three that read fixture files and stop when
  run away from their case directory. All three are `expect_heap_balance`
  cases that pass in the parity run.

## Remaining risk

- **The return still copies rather than moves.** An owned literal's leaves are
  copied in for the caller and the literal's own references then drain, which
  for a collection element means a deep clone and a release. The result is
  correct and balanced. A move would need `consumeArcAggregateTemp` to report
  whether it withdrew anything, which is a core API change outside this phase.
- **Two literal defects of a different kind were found and left open.** An
  array literal passed to `append` or to the `list[T](...)` conversion is
  never filled, and a static array unpacked from a tuple reads garbage. Both
  are wrong answers rather than leaks, and both reproduce on the unchanged
  compiler. Each has its own `docs/todo.md` entry,
  `BUCHAR/CODE-UNASSIGNED-E` and `-F`.
