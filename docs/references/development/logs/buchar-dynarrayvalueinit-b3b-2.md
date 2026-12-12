<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/DYNARRAYVALUEINIT-B3b-(2) - a borrowed ARC element is copied in, not moved

**Commit:** `d5725e7d` (2026-08-26)

`t288_collection_leaf_aggregate_element` was filed as a leak plus a teardown
segfault in the collection-leaf aggregate element path. Both halves of that
description were wrong by the time it was picked up.

The leak was already gone - `BUCHAR/1-22` closed it. What remained was one
defect with a much wider reach than the case that reported it, and it was never
a leak at all: **a double free**.

## The shape

```buchar
var s: string = "abc";
var pair: tuple[string, int] = (s, 99);
```

```llvm
%5 = load ptr, ptr %0          ; borrow s
store ptr %5, ptr %6           ; pair.field0 = s's pointer, NO retain
call @__arc_elem_witness_tuple(i64 2, ptr %1)   ; destroy pair -> release (1->0, freed)
call @bucle_arc_release(ptr %10)                ; release s again -> double free
```

An aggregate literal element position moved its source unconditionally. That is
right for a literal - an owned rvalue whose `+1` the aggregate takes - and wrong
for a variable, whose pointer belongs to the variable. One allocation, two
frees.

This is the mistake `1-22`/DG-1-22-E corrected for declarations, at five sites
that never got the correction. The fix is the same: route the element through
`copyin_arc_decl_value`, which withdraws the registration and moves when that
succeeds, and retains a `string` / deep-clones a collection otherwise. The
record constructor's field arm already did exactly this, which is why a record
with a collection field was correct while the tuple form was not.

## Five sites, found by survey rather than by the case

* the tuple-literal scalar element (`(s, 99)`);
* both static-array literal element stores (`[a, b, c]` over variables);
* the collection-slot path behind an `array[list[int], n]` literal;
* a static-array **lvalue** used as a tuple field (`(arr, 7)`), which bulk-copied
  without copying its leaves in.

## The core dynarray literal was worse: a wrong answer

`var d: dynarray[list[int], 2] = [x, y];` did not merely double-free. It
**aliased**: growing `x` grew `d[0]`, visible in stdout, because the core
literal-population helper moved a borrowed collection element instead of cloning
it. Verified pre-existing against an unmodified HEAD build - `2,3,3,0` there and
`2,3,2,0` here.

Fixing it needed core to obtain a per-kind clone helper for a collection
element, so `DynArrayRuntimeFns` gained `listCloneFn` and `setCloneFn` (Tier B,
both optional - an element kind whose name the language does not supply keeps the
previous move, so a language supplying none is byte-identical). BUCHAR passes
`buchar_list_clone` and `buchar_set_clone`; a dynarray element reuses the
existing `cloneFn`.

## The harness cannot see this class of bug

Worth recording, because it is why the defect survived. `bucle run` on the
unfixed build returns 139 from a shell and **0** from `subprocess`, for the same
command: the teardown crash does not reach the exit code the harness observes.
A program that produces correct output and then corrupts the heap is reported
`OK`, under `--execution exe` and `--execution jit` alike, marker or no marker.
That is a `BUCLE/HARN` gap, not this phase's, and it is now an open entry.

It also bounds what the new cases prove. `t901`, `t902` and `t903` fail against
the unfixed build on stdout, so they carry real regression value. `t900` passes
either way: every element in it is a shared immutable `string`, which reads the
same aliased or copied, so its only symptom is corruption the harness cannot
observe. Its header says so. It still holds the opposite direction - an
over-retain would leak and `expect_heap_balance` would catch it.

## Validated

BUCHAR compile parity 854/854 and 854/854 under `--execution jit`, BUCHAR
frontend 2/2, PASCALLI compile 101/101 and frontend 36/36, BUBAS compile 17/17
and frontend 15/15, harness self-tests 20/20, `test.py idempotence --language
buchar` idempotent with 66 indexed files matching the stable tree.

`t288` now carries `expect_heap_balance` and passes under both execution modes.
Value semantics were checked as well as balance: after `x.append(9)`, the array,
dynarray and tuple copies all stay at their original length.

**Files changed.** `include/bucle/compiler/lowering/ops/lower_ops.hpp`,
`src/compiler/lowering/ops/lower_ops.cpp`,
`languages/buchar/lowering/src/lower_ops.cpp`, four new cases
(`t900_array_literal_arc_variables`,
`t901_array_literal_collection_variables`, `t902_tuple_literal_arc_variable`,
`t903_dynarray_literal_collection_variables`), one
`expect_heap_balance` marker on `t288_collection_leaf_aggregate_element`,
`docs/todo.md`, `docs/done.md`,
`docs/references/development/phase_index.md`.

**Generated files regenerated.** None. `DynArrayRuntimeFns` is a C++ struct
populated by a language provider function, not a JSON-carried op parameter, so
no lowering JSON changed and nothing needed regeneration. Dev/Stable equivalence
was re-verified regardless.

**Remaining risk.** The harness blindness above is the real one: this defect
class is invisible to every lane the suite has, so the four new cases plus the
survey are the only guard, and a future site added in the same shape would not
be caught. A tuple index expression (`p[1]`) is silently dropped - no diagnostic,
no output, no lowering - which is an SG1 violation found while probing and left
untouched as unrelated; it is now an open entry. `impl_populate_dynarray_from_literal`
clones a borrowed element per literal position, so an element repeated in one
literal is cloned once per occurrence, which is correct but not shared.
