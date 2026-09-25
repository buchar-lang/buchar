<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/5-32 - a module-global initializer drains its ARC temporaries

Specification for one open phase. Queue entry: `docs/todo.md`.
Authoring rules: `docs/references/development/work_tracking_contract.md`.

**Status: open, ungated.** The fix shape is determined by an existing
discipline rather than chosen: `lowerStatement` already brackets every
statement with the frame this site is missing. What needs care is the
withdrawal, not the bracketing.

## What is asked

A module-level value declaration must release the ARC temporaries its
initializer produced, as every other statement in the language does.

## What happens now

One statement, written twice, allocating the same seven blocks:

| Where | Result |
| --- | --- |
| `var joined: string = "alpha" + "beta";` at a PROGRAM top level | `allocs=7 frees=7 live=0` |
| the same line in a `module` file | `allocs=7 frees=3 live=4` |

Measured on the Dev tree at `BUCHAR/5-31` (2026-09-25), and identically on
Stable, so it predates that phase and every phase that found it.

The emitted `<module>_init` says it plainly - two literal boxes made, neither
released, only the concatenation stored:

```llvm
define void @__buchar.module.2.gl.9.lifecycle.4.init() {
entry:
  %0 = call ptr @buchar_string_from_literal(ptr @.str.lit.2, i64 5)
  %1 = call ptr @buchar_string_from_literal(ptr @.str.lit.5, i64 4)
  ...
  %6 = call ptr @bucle_string_view_concat(...)
  store ptr %6, ptr @__buchar.module.2.gl.6.export.6.joined
  ret void
}
```

The same expression inside a `def` in the same file emits
`bucle_arc_release(%3)` and `bucle_arc_release(%2)` before its `ret`.

## Why

`GlobalValueLowerer::emit_init` in `languages/buchar/lowering/src/lower_ops.cpp`
calls `C.lowerExprCallback(d.valueNode)` directly. Every other statement-level
site reaches an expression through `lowerStatement`, which pushes an ARC
temporary frame and calls `emit_arc_temp_frame_release` after the statement op
has run. The deferred-init path bypasses that entirely.

The temporaries *are* registered: `noteArcTemp` opens a frame on its own when
the stack is empty. Nothing ever drains it. So this is a missing release, not a
missing registration, which is why it presents as a leak rather than as a
wrong answer.

A program does not leak because its top-level declarations are lowered inline
in `main` by ordinary statement lowering - the split `GlobalValueLowerer`
documents as "init site: deferred into `<module>_init`" versus "inline in
`main`, in place". Only the deferred half is unbracketed.

## The part that is not the bracketing

**The initializer's RESULT must not be drained.** For an ARC-pointer global
(`storage_class` 1) the value stored into the global is itself a fresh `+1` -
`%6` above - and the global owns it until `<module>_final` releases it through
`is_arc_pointer_global`. A drain that frees it would turn a leak into a
use-after-free, which is the worse failure.

`consumeArcTemp` is the withdrawal, and its return value answers "was this an
OWNED rvalue?" from the registry rather than from the AST. The phase must
withdraw the stored value on every arm of `emit_init` that transfers ownership
into the global, and must not withdraw on an arm that copies. The arms are
already separated by `storage_class`; what each one does with ownership is what
this phase has to establish, per arm, rather than assume:

- class 1 (ARC pointer) - stores the pointer; transfers.
- class 3 (value composite) - `impl_copy_aggregate` moves an owned rvalue and
  copies a borrowed one, so the answer differs *within* the arm.
- class 2 (fixed string) - `impl_initialize_fixed_string` copies bytes.
- class 0 (scalar) - owns nothing.

**Frame granularity.** Push and drain per deferred initializer rather than once
around `emit_all_inits`, so each declaration's temporaries die at its own
boundary. This is what `lowerStatement` does and needs no separate argument;
one frame around the whole of `_init` would hold every module's temporaries to
the end of initialization for no benefit.

## Cases owed

Every one is a module case with `expect_heap_balance`, and every one fails
today. The corpus has none, which is why the defect survived: no existing
module case gives a global an initializer that builds a temporary.

1. A `string` global from a concatenation - the reduction above, and the one
   that proves the defect is not about handles.
2. A global whose initializer CALLS a function returning an owned value, so the
   withdrawn value is a call result rather than an operator result.
3. A record global with an ARC field, built by a constructor - the class-3 arm,
   where borrowed and owned differ within one site.
4. A record global carrying a `file`, initialised with `open(path, mode)` - the
   shape `BUCHAR/5-31` measured at `allocs=5 frees=1 live=4`. Its two leaked
   temporaries are the path and the mode string.

Run `--heaptrc` from a shell on each rather than trusting the harness, which
cannot see a teardown fault.

## Validation

```powershell
cmake --build --preset build-llvm-mingw-release-dev
python tests/harness/test.py run buchar compile --strategy parity --build dev
```

The full compile suite rather than a filter: this changes what every module
file emits into `<module>_init`, and a wrongly withdrawn value is a
use-after-free that a narrow filter would not reach. `pascalli compile` too -
`GlobalValueLowerer` is BUCHAR's, but `emit_arc_temp_frame_release` is core's
and PASCALLI's unit globals are the other caller of the same teardown idea.

## What this unblocks

`BUCHAR/7-17` - the served plot, in the narrow sense that it removes a
restriction rather than a blocker. `BUCHAR/5-31` made a handle cross an
`import`, so `7-17` can hold a `listener` in a record the module hands back.
What it cannot do until this phase lands is open one in a module-level global,
because the `open`/`listen` call's string arguments are exactly the temporaries
that leak. `7-17`'s entry states that restriction.

More generally, it removes the one place in the language where a statement does
not free what it built.

## Class L, and the two defects that come with it

This phase writes `languages/buchar/lowering/src/lower_ops.cpp`, so it becomes
the active member of class L, and L's inheritance rule hands its active member
two open member-expression lowering defects in `assoc` and `dynarray`.

**Decline them, as `BUCHAR/1-39` did, and for its reason.** They are member
expressions; this is initializer teardown. Adjacency in one file is not a
contract, and `todo.md` already records that they should be re-homed onto an L
phase whose subject IS member expressions, or taken as their own slice. Say so
in the phase log rather than leaving the next reader to re-derive it.
