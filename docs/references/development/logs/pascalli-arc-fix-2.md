<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# PASCALLI/ARC-FIX-2 - a record or array value parameter owns the strings it holds

**Commit:** `f5298312` (2026-11-08)

A value parameter of a record holding a `string` arrived as a bitwise copy of
the caller's record, and the callee neither retained its strings nor released
them. `b.s := 'x'` therefore released the caller's string, the caller released
it again at exit, and nothing released `'x'`: 2 blocks leaked and 1
over-release, as the entry said. The same held for an element of an array
field, a nested record's field, a whole assignment `b := q`, and an element of
a top-level `array of string` value parameter, which takes a separate branch
of the same prologue.

The survey found two more defects on the same ownership path, both present in
Stable before the phase:

- **A record a call returns by value, passed straight as an argument, was
  never released.** `Show(Make(1))` leaked the result's strings whether or not
  `Show` wrote them. Only a field read off such a result, `Make(1).s`, was
  registered as a statement temporary.
- **Inside its own body a function's record or array result was moved out.**
  `t := Make` in `Make`'s body took the result's strings into `t` without a
  copy-in, and both released them. The result variable was not classified as
  borrowed storage.

## How

The change is core lowering in `src/compiler/lowering/ops/lower_ops.cpp`, class
K. Only PASCALLI reaches the three sites: it alone uses `lower_routine_decl`,
and BUCHAR passes an aggregate argument by address, not through the value
branch of `collect_call_args`.

- **The callee owns its copy.** `copyin_value_aggregate_param` runs after the
  prologue stores a record or copies an inline array into the parameter's
  slot. It copies the ARC leaves in, through the per-type witness when one is
  defined and through `emit_aggregate_arc_walk` when every leaf is a string,
  and adds the parameter to `ownedValueParams`, so `release_scope_slots`
  releases it at exit. This is the rule a by-value `string` parameter already
  followed. The parameter is owned only when the copy-in was emitted, so its
  release can never run unpaired.
- **A `const` record retains too.** It is the same bitwise copy, and
  `BUCLE/STR-APPEND-1` already requires a `const` string parameter to retain:
  with `P(r)` and `const b`, `r.s := r.s + 'x'` inside `P` freed the string
  `b.s` still read. heaptrc reported that as balanced, because it was a read of
  freed memory, not a second free. A `const` inline array is not copied in; its
  slot is the caller's own storage, which it reads live.
- **The caller drains a called record.** In the value branch of
  `collect_call_args`, a record or tuple argument holding ARC leaves that is
  neither borrowed nor already published by address is spilled and registered
  with `noteArcAggregateTemp`, as `impl_lower_field_access` does for a field
  read off a called result. The test is `impl_source_is_borrowed_lvalue`, the
  classifier a record assignment moves by, so an argument and an assignment
  cannot disagree about the same value.
- **A function's result is borrowed storage in its own body.**
  `impl_load_symbol_value` records the result read in `borrowedStorage`, and a
  record result now publishes its slot's address, as an array result already
  did. `t := Make` and `Show(Make)` inside `Make` then copy in.

## Files changed

- `src/compiler/lowering/ops/lower_ops.cpp`: `copyin_value_aggregate_param`
  and its two calls in `lower_subroutine_body`; the caller's spill in
  `collect_call_args`; the result read in `impl_load_symbol_value`.
- New PASCALLI compile cases, both `expect_heap_balance` with `--deep`
  goldens: `value_param_aggregate_write_balanced` (the callee side: a string
  field, an element of an array field, a nested field, an array parameter's
  element, a whole assignment, a read-only and a `const` parameter, a `const`
  record whose caller is rewritten during the call, and a function, three
  times in a loop) and `record_result_argument_balanced` (the caller side: a
  called record passed to a value, a `const` and a two-parameter routine and
  to a function, an array result passed on, and both results copied and passed
  inside their own bodies). The compiler before the phase leaks 22 blocks with
  10 over-releases on the second, and leaked 34 with 27 on the first before
  its `const` call was added.
- `func_string_array_result_balanced` and
  `record_inline_aggregate_fields_balanced`: `expected.bir` and `expected.ll`
  only. Each holds a read-only value parameter, `show` and `ShowBag`, which now
  copies in at entry and releases at exit. Nothing else in either file moved
  except the numbering of string-literal globals.
- `docs/todo.md`.

## Generated files regenerated

- `bucle gen` for all three languages with the rebuilt Stable compiler before
  the first Dev build, because both installed compilers predated the last
  integration merges. No canonical input or generator changed, so nothing was
  submitted.
- `out/docs/phase_index.md` with `python tests/docs/generate_phase_index.py`.

## Validated

- Dev and Stable builds: passed, warning-free.
- PASCALLI compile `--strategy parity --deep`: 337 passed on Dev and 337 on
  Stable. PASCALLI frontend `--deep`: 86 passed on each.
- Because core lowering changed, BUCHAR and BUBAS parity on Dev: BUCHAR compile
  1827 and frontend 203 passed, BUBAS compile 150 and frontend 32 passed.
- `test.py idempotence --language pascalli --build dev`: OK.
- Nineteen reductions of every form above, by hand under `bucle run --heaptrc`
  from the shell, hardcoded and dynamic, at `-O 0` and `-O 2`: each balanced
  with exit code 0. Thirteen of the sixteen measured on the compiler before the
  phase leaked or over-released, and one crashed on `new` leaving its pointee
  uninitialised, which is `PASCALLI/ARC-FIX-1`; that reduction now points at a
  variable instead.
- Both new cases the same way: identical output in all four runs, 244 and 194
  allocations each matched by a free.
- `python tests/docs/validate_agent_docs.py`: OK.

## Remaining risk

- **An owned record rvalue is recognised by exclusion.** The caller's spill
  treats a record argument as owned when the shared classifier does not call
  it borrowed and no address was published for it. In PASCALLI that is a call
  result; a future record-valued expression that is neither, such as a typed
  constant or a cast, would be drained as though it owned its strings. Record
  assignment already rests on the same classifier.
- **heaptrc cannot see the `const` defect.** The read of a freed string was
  balanced and printed the right text, because the block was not reused before
  it was read. The case pins the parameter's balance, not the read itself.
- **A read-only value parameter now retains and releases each string.** It is
  the price of the `string` rule applied to aggregates, and the optimizer does
  not remove the balanced pair from `show` or `ShowBag` in their `expected.ll`.
- **The scope widened beyond the entry.** It named the record field and the
  array-field element. The top-level array parameter, the `const` record, the
  caller's drain and the in-body result read were added because each failed
  the same heap check on the same ownership path, and the caller's drain needed
  the in-body read classified, or `Show(Make)` inside `Make` would have begun
  to over-release.
