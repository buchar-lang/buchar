<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/5-32 - a module-global initializer drains its ARC temporaries

**Commit:** `12ceca27` (2026-09-25)

A module-level value declaration now releases the ARC temporaries its
initializer produced, as every other statement in the language does. It was the
one place in BUCHAR where a statement did not free what it built.

| Where | Before | After |
| --- | --- | --- |
| `var joined: string = "alpha" + "beta";` at a PROGRAM top level | `allocs=7 frees=7` | unchanged |
| the same line in a `module` file | `allocs=7 frees=3 live=4` | `allocs=7 frees=7 live=0` |

**The change is five lines and the reasoning is all in which five.**
`GlobalValueLowerer::emit_all_inits` now brackets each deferred initializer with
`pushArcTempFrame` / `emit_arc_temp_frame_release`, which is what
`lowerStatement` puts around every other statement-level expression and what
this one site reached the expression without. The temporaries were always
REGISTERED - `noteArcTemp` opens a frame of its own when the stack is empty -
so nothing was missing from the producer side. Nothing drained the frame. That
is why the defect presented as a leak rather than as a wrong answer, and it is
why the fix adds no registration and no withdrawal.

**A program never leaked because its half of the split is the bracketed one.**
`GlobalValueLowerer` documents the two init sites - "deferred into
`<module>_init`" versus "inline in `main`, in place" - and only the deferred
half is unbracketed. `emit_all_inits` has exactly one caller,
`lower_module_program`; a program's top-level declarations are lowered by
ordinary statement lowering, frame and all. So this phase changes what a module
file emits and cannot change what a program emits, which is also why the
before/after table's first row is unchanged rather than merely unmeasured.

**The withdrawal was established per arm rather than assumed, and the answer
was that every arm already withdraws.** This is the part the specification
flagged as unsettled, and it is the part that decides whether the bracketing is
safe rather than only sufficient: the value stored into a class-1 global is
itself a fresh `+1` that `<module>_final` releases, so a drain that freed it
would turn a leak into a use-after-free - the worse failure. It is excluded by
being withdrawn, never by a special case in the drain, and `emit_init`'s arms
reach the same helpers the LOCAL declaration path uses, which is where the
withdrawal already lives:

* class 1 (ARC pointer) - `class1_init_value` routes through
  `copyin_arc_decl_value`, whose first act is `C.consumeArcTemp(storeVal)`. Its
  borrowed path returns a retain or a deep clone, a fresh `+1` that was never
  registered. `emit_class1_default_value` and `construct_dynarray_value`
  likewise hand back values no frame holds.
* class 3 (value composite) - `impl_copy_aggregate` withdraws an owned
  aggregate rvalue with `consumeArcAggregateTemp` and copies a borrowed one in
  through the per-type witness, so the answer genuinely differs *within* the
  arm and is taken from the registry rather than from the AST.
  `buchar_store_variant` and `store_static_array_literal` make the same decision
  per element, the latter through `buchar_value_for_typed_store` ->
  `copyin_arc_decl_value`.
* class 2 (fixed string) - `impl_initialize_fixed_string` copies bytes, so its
  source stays registered and is released by the new drain. Correct, and the
  reason the bracketing is not simply inert here.
* class 0 (scalar) - owns nothing.

`t1127` is the case that holds the class-3 distinction rather than asserting it
in prose: one constructor with an owned field, a borrowed field and a collection
field, every one read back across the boundary.

**Frame granularity is per declaration, not once around the loop.** Again
`lowerStatement`'s shape: each initializer's temporaries die at its own
boundary instead of being held to the end of `<module>_init`. `t1125` carries a
second global whose initializer consumes the first, so the two frames are
distinct rather than nominally so.

The emitted `<module>_init` for the reduction is now symmetric with what the
same expression inside a `def` in the same file has always emitted - the two
literal boxes released, the concatenation stored and not released:

```llvm
  %6 = tail call ptr @bucle_string_view_concat(...)
  store ptr %6, ptr @__buchar.module.3.lib.6.export.6.joined, align 8
  tail call void @bucle_arc_release(ptr %1)
  tail call void @bucle_arc_release(ptr %0)
  ret void
```

**Class L's two inherited defects are declined, for `BUCHAR/1-39`'s reason.**
This phase writes `languages/buchar/lowering/src/lower_ops.cpp` and so became
the active member of class L, whose inheritance rule offers its active member
two open member-expression lowering defects in `assoc` and `dynarray`. They are
member expressions; this is initializer teardown. Adjacency in one 13k-line file
is not a contract, and `1-39` declined the same handoff on the same grounds.
They should be re-homed deliberately - as their own slice, or onto an L phase
whose subject IS member expressions - rather than handed to each arrival in
turn. `todo.md` keeps that as a constraint on class L rather than on any phase.

**Files changed**

* `languages/buchar/lowering/src/lower_ops.cpp` - `emit_all_inits` brackets each
  deferred initializer with an ARC temporary frame, plus the per-arm ownership
  reasoning at the site that depends on it.
* `tests/buchar/cases/compile/t1125_module_global_string_temps` - new; the
  reduction, and a second global so the frames are per declaration.
* `tests/buchar/cases/compile/t1126_module_global_call_result` - new; the
  withdrawn value is a call result, and the unwithdrawn one is its argument.
* `tests/buchar/cases/compile/t1127_module_global_record_arc_fields` - new; the
  class-3 arm, owned and borrowed within one constructor.
* `tests/buchar/cases/compile/t1128_module_global_record_file` - new; a record
  global carrying a `file` opened with `open(path, mode)`, the shape
  `BUCHAR/5-31` measured at `allocs=5 frees=1 live=4` and recorded as risk.

**Generated files regenerated**

* The three language trees were regenerated before the first Dev build, per the
  stale-tree rule. Nothing needed submitting: the change is entirely in
  handwritten language source, and `idempotence --language buchar --build dev`
  reports the 66 indexed files already matching the stable tree.

**Validated**

* `cmake --build --preset build-llvm-mingw-release-dev`: clean, no warnings.
* `test.py run buchar compile --strategy parity --jobs auto --build dev`:
  **1202/1202** - the 1198 that stood at `5-31` plus the four new. The full
  suite rather than a filter, as the specification requires: this changes what
  every module file emits into `<module>_init`, and a wrongly withdrawn value
  is a use-after-free a narrow filter would not reach.
* `buchar frontend` 196/196; `pascalli compile` 259/259;
  `pascalli frontend` 79/79; `bubas compile` 142/142; `bubas frontend` 30/30.
  `pascalli compile` because `GlobalValueLowerer` is BUCHAR's but
  `emit_arc_temp_frame_release` is core's and PASCALLI's unit globals are the
  other caller of the same teardown idea.
* `test.py idempotence --language buchar --build dev`: idempotent, 66 indexed
  files match the stable tree.
* **Negative-tested.** The bracketing was removed and the tree rebuilt: all four
  new cases FAIL, each naming its own leak - `t1125` 10/6, `t1126` 19/13,
  `t1127` 16/12, `t1128` 5/1. Restored, rebuilt, and all four re-run green. The
  cases detect the defect returning, not merely its absence. The four reductions
  were measured the same way before any case existed, and `t1128`'s 5/1 is the
  number `5-31` recorded, reproduced.
* **Verified from a shell, not only through the harness.** All four cases were
  compiled `--emit exe --heaptrc` and run directly: exit 0, and
  `allocs=10 frees=10`, `19/19`, `16/16`, `5/5`. The harness cannot see a
  teardown fault, and a premature release is exactly a teardown fault.
* `check_runtime_ownership.py`, `check_runtime_fragments.py`,
  `check_runtime_abi.py` (537 described symbols against the 500-symbol
  baseline), `check_vocabulary_agreement.py`, `check_license_notices.py`
  (89/89), `check_buchar_socket.py --build dev` (all six properties),
  `validate_agent_docs.py`, `git diff --check`.

**Remaining risk**

* *A premature release is balanced, so the census alone cannot see one.* Freeing
  the stored value early and releasing it again in `<module>_final` is
  `allocs=N frees=N` just as correctness is. Every new case therefore READS what
  the module stored - `t1128` asserts the handle is still open when the importer
  reaches it - but that is coverage of the shapes written, not a general
  guarantee. A class-3 global whose initializer takes a path none of the four
  exercises would fail silently in the direction the census does not report.
* *The arms were established by reading the helpers and by measurement, not by
  a mechanism that keeps them true.* Nothing makes a future arm of `emit_init`
  withdraw what it stores; it is the local declaration path's helpers that do,
  and an arm added without them would be freed under the global. The comment at
  the site says so, which is the same standing obligation every other
  `consumeArcTemp` consumer carries.
* *Class L's two member-expression defects in `assoc` and `dynarray` remain
  open and unassigned.* Declined here deliberately, as above; they are the
  second phase in a row to be offered them and decline, and that is a decision
  about re-homing that no phase in class L should keep inheriting by default.
* *`is_global_storable` admitting a `Record` is untouched.* `5-31` left open
  whether a module should own a process-lifetime handle at all. This phase makes
  such a global stop leaking its initializer's arguments; it does not answer the
  storage question, and `t1128` closes its file explicitly rather than relying
  on any module-level teardown of the handle.
* *`check_license_headers.py` reports one pre-existing failure this phase did
  not touch* - `docs/references/development/logs/pascalli-test-3.md` carries
  neither SPDX tag. It is committed under `ad3bb31d` and is a
  documentation-only diagnostic, so it is reported rather than fixed here.
