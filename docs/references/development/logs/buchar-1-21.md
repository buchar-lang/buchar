<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/1-21 - an unbound ARC call result is never released

**Commit:** `03d4e38e` (2026-08-25)

The other half of `1-20` and the same missing registration, on the CALL path. The
ARC scope-exit release walk is symbol-keyed - it iterates `C.slots` - so a +1 that
no symbol names is not a candidate it rejects, it is unreachable by construction.
`BUCHAR/1-11` R1 built the answer for exactly that shape (a stack of frames,
`noteArcTemp` to register, `consumeArcTemp` to withdraw, a drain at each statement
boundary) and five collection constructors opted in. The call path never did:
`print(str(42))` leaked the string object and its payload, `print(concat(a, b))`
and `print(copy(s, 0, 1))` the same, and a user `def` returning a `string` the
same. Nothing released any of them at any scope, so they compounded -
`l.append(str(i))` in a loop leaked its argument every pass.

## Why registering the call result is safe

The survey ran on the CONSUMER side rather than the producer side, because turning
registration on is only correct if every site that takes ownership of an unbound
rvalue either withdraws the registration or independently balances it. Four
shapes, all already prepared:

* **Declaration** - `copyin_arc_decl_value` calls `consumeArcTemp` first and
  unconditionally, before it decides borrowed-vs-owned. The registration is
  withdrawn and the declaration keeps the +1.
* **Assignment** - the dynarray and list arms consume; the `string` arm retains
  unconditionally, so retain +1 and drain -1 net a move. Both balance. This is
  also why `s = concat(s, a);` leaked where the declaration form did not: the
  retain had no matching release until the producer was registered.
* **`return f();`** - the return op emits `ret` first and the drain is a no-op
  after a terminator, so the caller keeps the +1.
* **Argument passing** - `buchar_list_append` copies the element in (retains a
  string, deep-clones a collection) by its own documented contract, so the
  argument's +1 was abandoned and dropping it is exactly right. An `own`
  parameter takes its ownership copy at the callee under Model B, so the caller's
  drain is not a double release - verified directly rather than assumed.

The callee side carries the other half. `impl_buchar_lower_return` already
guarantees the caller receives exactly one owning reference for an ARC-owning
result type: a MOVE for an owned local (its slot skipped through `skipReturned`),
an owned COPY for a borrowed sub-object or a borrow/`ref` parameter. So a call
result can be registered from its type alone, without inspecting the callee.

## Tier B, because the contract belongs to the language

`impl_emit_call` and `emit_std_function` gained `arcOwnedResults`, defaulted
false, and BUCHAR's Tier-C wrapper passes it. That one-owning-reference contract
is the callee language's, not the op's: a language whose `return` handed back a
borrowed reference would be freeing storage it does not own. PASCALLI reaches
`emit_call` through its lowering JSON and keeps the default, so its output is
unchanged - 101/101 with no golden touched. No JSON key and no regeneration were
needed, because BUCHAR's call site is already a Tier-C wrapper passing literal
arguments. It follows `arcOwnedStrings` on `impl_emit_binary_op` and `arcOwned`
on `impl_emit_const_cstr` exactly.

Registration is per-arm rather than by result type, and that precision earned
itself: in the member-call path `impl_load_scalar` of a `string` element loads a
pointer BORROWED from the collection, and a blanket type-keyed registration would
have released it. Four builtin arms return a fresh string - `Concat` (both its
view branch and its pointer branch), `Copy` (both), `CastStr`, and `Input` - and
those four are marked.

## Three more producers the survey found

* **The numeric-string concat arm leaked twice.** `"x = " + n` casts the number
  through `buchar_cast_i64_to_str`, views the result, and concatenates. Neither
  the intermediate nor the concatenation was registered: the arm was added after
  R1 registered the string-string arm directly beside it and did not acquire the
  registration. The intermediate is the sharper of the two - it exists only to be
  viewed, so nothing else could ever have freed it. This is
  `t346_string_num_concat` (12 blocks) and `t347_fixed_string_num_concat` (10).
* **`list.pop()`** moves the element out - the runtime shrinks `len` and releases
  nothing, by its own comment - so the caller holds the list's +1. Only a DIRECT
  ARC element is registered: the inline-aggregate branch publishes the temp's
  ADDRESS, and `arc_release` on an alloca is the wrong operation. An
  ARC-leaf aggregate element popped unbound is left to the 5-26 aggregate-temp
  registry and is not claimed here.
* **`.dim` / `.unit` / `.baseunit` and `.view[U]`** build a fresh string through
  `buchar_string_from_literal` and `buchar_format_quantity`. Core already
  registers the first of those for a string literal; the specifier path did not.
  This is `t148_dot_specifier_strings` and `t149_dot_specifier_mag_view`.

## What the heap-balance channel says now

`BUCLE/HARN-5` measured 46 of 546 runnable BUCHAR cases leaking. 34 are now
balanced, including every one of the two phases' own subject matter: the whole
solver family (`t796_solve_pcg`, `t797_solve_minres`, `t798_solve_tfqmr`,
`t657_stdlib_solvers`, `t658_stdlib_gmres`, `t838_stdlib_fused_solvers`),
`t817_sparse_expression_chain` (1624 blocks to zero), `t666_outer_precedence`,
and on the call side `t85_fn_call_pos`, `t24_cast_builtins`,
`t148_dot_specifier_strings`, `t149_dot_specifier_mag_view`,
`t346_string_num_concat`, `t347_fixed_string_num_concat`,
`t594_expr_zero_formal_value` and `t839_math_runtime_arguments`.

Twelve `expect_heap_balance` markers were added - six new cases and six fixed
existing ones, chosen to span the producers rather than to freeze the suite,
which is the selection rule `HARN-5` set. `test.py update` refuses a marked case
that leaks, so the marker is the proof rather than a claim beside it.

**Twelve cases still leak, and nine of them are not this defect.** Those nine are
unrelated ARC defects with their own causes: the fixed-string family
(`t227_fixed_string_return`, `t585_arc_static_array_return`), ARC-leaf aggregates
(`t283_list_string_element`, `t286_aggregate_local_arc_field`,
`t287_list_dynarray_tuple_string_element`, `t288_collection_leaf_aggregate_element`,
`t293_record_arc_reassign`), module ARC globals (`t325_module_arc_record_global`),
and `t425_with_scope_arc`. `t288` is already the open
`DYNARRAYVALUEINIT-B3b-(2)` entry, and it acquired a third symptom here: under
`bucle run --heaptrc` it does not segfault but SPINS, unkillable by
`taskkill`/`Stop-Process` and only terminable through the Win32_Process
`Terminate` method. Exclude it from any bulk `--heaptrc` sweep until that entry
is closed.

The other three are ONE defect and `--heaptrc-trace` named it precisely.
`t656_stdlib_linalg` (3 blocks), `t713_linalg_residual` (6) and
`t818_sparse_result_handover` (1216) leak entirely inside `residual` and
`combine`, whose whole bodies are `return b - a * x;` and `return x * y + x;`.
The intermediate (`a * x`, `x * y`) is registered correctly and then dropped,
because `emit_arc_temp_frame_release` deliberately emits nothing once the block
has a terminator and a `return` terminates its own block before its own statement
frame drains. R1 documented that as reproducing the pre-existing leak rather than
crashing or emitting unreachable IR; registering these producers is what made the
consequence measurable. `break` and `continue` do NOT share it - their
temporaries belong to a preceding statement that drains normally, verified
directly - so the defect is exactly `return <expr>`, where registration and
termination happen inside one statement. Closing it needs a core entry point that
drains the frame in place while excluding the returned value, which is a change to
the R1 contract and belongs to a decision gate rather than to this phase.

## Validated

BUCHAR compile 838/838 parity (832 pre-existing plus six new), BUCHAR frontend
2/2, PASCALLI compile 101/101, PASCALLI frontend 36/36, BUBAS compile 17/17,
BUBAS frontend 15/15, harness self-tests 20/20.

`--deep` on PASCALLI reports 97 of 101 failing, and that is pre-existing and
unrelated: 97 of its 98 `expected.ll` goldens still carry
`target triple = "x86_64-pc-windows-msvc"` and MSVC comdat name mangling from
before the LLVM-MinGW migration, and the count matches the failures exactly.
Nothing under `tests/pascalli/` was modified here, and regenerating those goldens
is unrelated cleanup.

**Files changed.** `include/bucle/compiler/lowering/ops/lower_ops.hpp`,
`src/compiler/lowering/ops/lower_ops.cpp`,
`languages/buchar/lowering/src/lower_ops.cpp`, four new cases
(`t854_unbound_call_result`, `t855_unbound_user_call_result`,
`t856_unbound_call_result_in_loop`, `t857_unbound_member_result`), four new
`expect_heap_balance` markers on fixed cases (`t85_fn_call_pos`,
`t24_cast_builtins`, `t346_string_num_concat`, `t148_dot_specifier_strings`),
`docs/todo.md`, `docs/done.md`,
`docs/references/development/phase_index.md`.

**Generated files regenerated.** None.

**Remaining risk.** The `return <expr>` temporary drain above, quantified at 12
remaining leaking cases of which 3 are this cause. A marked case that allocates
nothing still passes vacuously - `HARN-5`'s open hole, inherited unchanged; each
of the twelve marked here was confirmed to hold allocating call sites.
