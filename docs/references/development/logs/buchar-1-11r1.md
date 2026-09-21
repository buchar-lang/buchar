<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/1-11R1 - releasing an ARC rvalue that no symbol names

**Commit:** `31ad49cc` (2026-08-15)

1-11 shipped the mechanism and registered no producer, because a statement
boundary is too coarse for a temporary produced inside a control-flow condition.
This phase settles the boundary, registers the producers, and closes every row of
the recorded leak surface.

**The boundary is the expression root, opted into.** `stmtArcTemps` became
`arcTempFrames`, a stack; `lowerExprTree` opens a frame only when the caller marks
the root a control-flow test, and drains it in the block that produced it. Six
sites mark: the `if` / `while` / `repeat` / `for` conditions, each `match`
selector, and BUCHAR's for-in `where`. Everything else leaves its temporaries in
the statement frame.

**The polarity was the whole design, and the first attempt had it backwards.**
The flag started as opt-*out* (a construct declaring that it borrows a value
across its own control flow). Registering producers then broke `t289`, `t391` and
`t560` with wrong answers, all from one shape:

```text
decl op -> lowerExprCallback(init)   [depth 0: push frame, lower, DRAIN <- frees it]
        -> copyin_arc_decl_value(...) -> consumeArcTemp   <- too late
```

A statement op lowers its own initializer and only afterwards takes ownership, so
any root that drains on its way out beats every consumer to the value.
`var t: list[int] = list[int]();` freed the list before the declaration owned it.
Inverting to opt-*in* makes a forgotten mark a leak — the pre-existing failure
direction — instead of a free of a live value. It also deleted both special
cases: the `match` subject and the for-in collection stopped needing borrow
handling and are simply not marked.

**Two recorded consume claims did not survive measurement.** Nested append needs
nothing: `buchar_list_mark_*` makes append deep-clone a list element and retain a
string element, so an appended temporary stays independently releasable, and
`list[list[int]](list[int](1,2), list[int](3,4,5))` went to zero with no consume
site at all. Assignment does need one, at the two `impl_dynarray_value_from_init`
move paths; string assignment self-balances through retain/release and needs
nothing.

**What the consume audit actually turned out to be is aggregate element moves.**
An ARC value stored into a static-array element or a tuple field is moved in —
the pointer is stored with no retain — so the container owns it. Three such sites
exist, and the value-decl path duplicates the static-array loop rather than
calling the shared helper, which is why patching only `store_static_array_literal`
left `var texts: array[string, 3] = ["and", "array", "cat"]` reading back garbage.
Instrumenting `noteArcTemp`/`consumeArcTemp` located the live site in one build
cycle after inspection had failed to.

**A null current block crashed the compiler.** `Builder::emit` dereferences `BB`
unconditionally, and a module-global initializer is lowered outside any function,
so draining a frame there segfaulted `bucle` on three module cases. The drain now
treats a null block like a terminated one and drops.

The string surface is Tier B, as required: `arcOwned` on `emit_const_cstr`
threaded through op signature, dynamic interpreter, generator emitter and
`buchar_lower.json`, and `arcOwnedStrings` on `impl_emit_binary_op` set by
BUCHAR's own Tier-C wrapper. PASCALLI's generated engine is unchanged.

## Files changed

- `include/bucle/compiler/lowering/context.hpp`: `arcTempFrames` with
  `pushArcTempFrame` / `noteArcTemp` / `consumeArcTemp`, and
  `releaseExprRootTemps` with its consuming reader.
- `include/bucle/compiler/lowering/ops/lower_ops.hpp`,
  `src/compiler/lowering/ops/lower_ops.cpp`: `emit_stmt_arc_temp_releases` became
  `emit_arc_temp_frame_release` (reverse-order drain, null-block and terminator
  guards); `arcOwned` on `impl_emit_const_cstr`; `arcOwnedStrings` on
  `impl_emit_binary_op`; the two assignment consume sites; the `match` selector
  marks and the four condition marks.
- `src/compiler/dyn-lower/interpreter.cpp`,
  `include/bucle/compiler/dyn-lower/interpreter.hpp`,
  `src/gen/templates/lower/engine_class_frame_begin.tpl`,
  `engine_class_frame_end.tpl`: the depth-0 rule and `exprDepth_`, described once
  per engine so the pipelines agree by construction (P6).
- `src/gen/emit_lower_package.cpp`: the `arcOwned` argument.
- `languages/buchar/lowering/src/lower_ops.cpp`: list and set constructor
  registration, the `arcOwnedStrings` opt-in, the for-in `where` mark, the
  `lower_item` frame, and the three aggregate-element consume sites.
- `languages/buchar/lowering/buchar_lower.json`: `"arcOwned": true`.
- `docs/references/phases/buchar-1-11r1.md` (spec updated then removed),
  `docs/todo.md`.
- Tests: `t670_arc_temp_in_control_flow_test` (new).

## Generated files regenerated

- `bucle gen` + `bucle submit --what all` for all three languages (66 buchar,
  76 pascalli, 47 bubas): the engine template is shared.
- `docs/references/development/phase_index.md`.

## Validated

- Dev release preset builds clean.
- BUCHAR compile **651/651 parity**, frontend 2/2.
- PASCALLI compile 99/99, frontend 36/36; BUBAS compile 15/15, frontend 15/15 —
  required, because the context, the verifier and the engine template are shared.
- Regeneration idempotence OK for all three languages.
- `t670`'s golden was written through the parity-gated update flow.
- Every row of the recorded leak surface measured at **0 blocks** under
  `--heaptrc`, with correct output: `print(s + "y")`, `list[string]("x")`,
  `list[string]("x","y")`, `list[list[int]](...)`, `take(list[int](1,2,3))`,
  `var t: string = s + "y";`.
- Probe suite (`local/playground/buchar/r1_probe_*.bu`) built and measured
  leaking *before* the change — 200 / 202 / 350 / 10 blocks, all exact — and at
  zero after.

## Remaining risk

- **The mark list is a hand-maintained set.** A new control-flow construct that
  evaluates a test in its own block must mark its root, or the temporary is
  released at the statement boundary — the pre-1-11R1 wrong-count shape. Nothing
  enforces this; only `t670` would catch it, and only for the constructs it
  covers.
- **Aggregate element moves are enumerated, not derived.** Three sites consume
  today. A fourth aggregate initializer that moves an ARC value in and forgets to
  consume would free a live value. The duplicated static-array loop is evidence
  this class is easy to miss.
- **Registration is deliberately partial.** Only list/set constructors, string
  literals and string concatenation register. Every unregistered producer leaks
  exactly as before.
- **The recycler is not built.** Frame release still calls `free`. The frames are
  the LIFO discipline a size-bucketed recycler needs, and it is the successor's
  entry point; a true arena is not, because a temporary's fate is unknown when it
  is produced and arena allocation would force a copy-out on every ownership
  transfer, undoing the move semantics 1-11 landed.
