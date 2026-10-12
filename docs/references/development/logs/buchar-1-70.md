<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/1-70 - `list` elements and bracket literals: typing, narrowing, and refs

**Commit:** `940852d5` (2026-10-11)

One phase for four queued defects about what a collection element position
accepts, and how the slot a bracket literal fills types it. It absorbs the
codes `1-73`, `1-75` and `1-78`, which earlier logs cite; those codes are not
reissued. Five further defects of the same family were found while fixing
these and were fixed here too, at the maintainer's instruction to fix rather
than queue.

## Decision

**DG-1-70-A** - a `for` over a bare bracket literal iterates the `list` that
`:=` infers (BUCHAR/1-10). It was queued as a probable gate. It was settled by
precedent rather than asked: BUCHAR/1-10 already decided what an unslotted
literal is, and DG-INIT-F leaves one answer. The option analysis is in
`docs/languages/buchar/design_visions_and_plans.md`.

## What changed

All semantic changes are in `languages/buchar/sem/src/json_hooks.cpp`, and both
lowering changes in `languages/buchar/lowering/src/lower_ops.cpp`. Each is in a
hook or `impl_` body both modes run.

1. **A `ref` into reallocating storage (was `1-70`).**
   `hook_buchar_resolve_ref_expr` judged only the operand's OBJECT, which for
   the folded `r.items[0]` is the record. It now walks the whole access chain,
   reading a folded member step's container through
   `buchar_member_container_type`. That also closed `ref l[0].x` and
   `ref l[0][1]`: a record or array stored inline in a list is in the list's
   buffer. Before the fix, `ref l[0].x` handed to a callee that appends printed
   `231431072368`.
2. **Element width (was `1-78`).** `buchar_list_elem_compatible` asked
   `areTypesStructurallyEquivalent` first, and that ignores `intWidth`. It now
   decides numeric pairs by `buchar_numeric_assignable`, as
   `buchar_types_compatible` does. Every element position that lacked the
   narrow-literal rule now consults it first: the `set` literal, the `set`
   constructor and `set` methods, and both assoc subscript-key checks.
   Collection conversions share the predicate, so `list[int8](wideList)` is now
   refused, consistent with DG-INIT-C.
3. **A bracket literal as a tuple element (was `1-75`).** The tuple helper
   claimed only a static `array` element. It now hands any bracket-constructible
   element to `buchar_propagate_bracket_literal_expected_type`.
4. **A `for` over a bracket literal (was `1-73`).**
   `hook_buchar_set_for_var_int_type` infers the range through
   `buchar_infer_array_literal_type`. That helper takes an `inForRange` flag so
   that its failures name the `for` remedy rather than "annotate the
   declaration".

Found while fixing these, and fixed:

5. **A tuple literal was unclaimed at a call argument and at every element
   position.** These are list and set literals, constructors and methods, and
   assoc items and methods. `f(("w", [1.5]))` built no list, and
   `[(1, [5, 6])]` was refused.
6. **A record constructor field claimed only a `list` literal, and a field
   default no tuple literal.** On Stable, `R(s = [1])` with a `set`, `dynarray`
   or `assoc` field stopped silently, and `R(a = [3, 1, 4])` for
   `array[int, 2]` read back `0`. Both now take the declaration's full claim
   chain.
7. **Unpacking a tuple's `set` or `assoc` element over-released it.**
   `impl_buchar_lower_tuple_unpack` copied in only `string`, `dynarray` and
   `list`. It now covers every `isArcOwning` kind through `buchar_arc_clone_fn`,
   which is shared with `copyin_arc_decl_value`. The defect was pre-existing on
   Stable for a variable or a constructor source.
8. **A typed array literal in a record constructor was built twice.** Once
   item 6 typed it, the engine's walk built the literal, and the record arm
   rebuilt it, leaking every string element (`t974`, 4 blocks). The arm now
   moves the walk's buffer, as the tuple arm has done since BUCHAR/1-22.
9. **A record field name collided with a later global.** `d: int` in a record,
   and the label in `R(d = 1)`, were reported as uses of a global `d` declared
   below them. Name resolution binds those identifiers. The forward-reference
   walk now skips a field's and an argument's NAME, and the record constructor
   hook unbinds a matched label, which lowering had also read as a load.

## Files changed

- `languages/buchar/sem/src/json_hooks.cpp` - items 1 to 6 and 9.
- `languages/buchar/lowering/src/lower_ops.cpp` - items 7 and 8.
- `tests/buchar/cases/compile/t1246_ref_reallocating_element_chain/` to
  `t1254_for_bracket_literal_uninferable/` - nine new cases: four compile-error
  and five heap-balanced stdout cases.
- `docs/languages/buchar/language_contract.md` - §6: slot typing of bracket
  literals, the element width rule, `ref` into reallocating storage.
- `docs/languages/buchar/design_visions_and_plans.md` - DG-1-70-A.
- `docs/languages/buchar/authoring/buchar_ai_guide_master.md` and the
  generated `overview/buchar_ai_guide.md` - iterating a bracket literal.
- `docs/todo.md` - `1-70` removed with its class H membership and gate row.
  The consolidation that created it is in the same change.
- `docs/references/phases/buchar-1-71.md`, `buchar-1-76.md` - specifications
  for the two consolidated phases still open. The `1-70` one was removed on
  close.
- `docs/references/development/logs/buchar-1-70.md` - this log.

## Generated files regenerated

`bucle gen` for `buchar`, `pascalli` and `bubas` before the first Dev build;
no tracked product changed. `python tests/docs/render_snippet_docs.py`.
`out/docs/phase_index.md`.

## Validated

- Before the fix, Dev and Stable: `1-70/main.bu`, `dyn.bu`, `chain_rec.bu`
  (`231431072368`), `chain_arr.bu` and `nested_field.bu` all accepted the
  `ref`. `1-69/var.bu` printed `44 44`, and `set8.bu` printed
  `true true true`. `1-63/tl2.bu`, `tl3.bu` and `tup_list_b.bu` crashed, and
  `1-73/for_literal.bu` reported *for-in range is not iterable*.
- After it, Dev hardcoded at `-O 0` and `-O 2` under `--heaptrc`: every
  reproduction and probe under `local/playground/buchar/1-70/` prints the
  expected values, heap-balanced, or reports the positioned diagnostic. The
  field-name probe agrees in `--mode dynamic`.
- The first full run surfaced the item 8 leak in `t974` (1336 passed,
  1 failed). It was fixed before the final run.
- `t1246` to `t1254` passed their parity-gated golden update.
- Dev and Stable rebuilt without warnings.
- Dev, `--strategy parity --jobs auto`: BUCHAR compile 1346 passed, 0 failed;
  BUCHAR frontend 201 passed, 0 failed. PASCALLI and BUBAS were not run,
  because every change is in a BUCHAR hook or lowering body that no other
  language links.
- Stable, `--strategy parity`: `t1244` to `t1254`, `t974`, both `t981` cases
  and `t1237`; 15 passed, 0 failed.
- `validate_agent_docs.py` passes after the guide render; `git diff --check` is
  clean.

## Remaining risk

- `set[uint8]` and the other unsigned kinds are still refused as `set` keys.
  This is a diagnosed limitation, not a silent one, and was left alone.
- The `ref` chain rule is conservative. A chain that crosses a list element
  and then a non-list ARC handle, as in `l[0].m["k"]`, is refused too, although
  the map's storage does not move with the list.
- Name resolution still binds a record field's NAME to a same-named variable.
  The two consumers that misread it are fixed; any future consumer of
  `resolvedSymbol` on that node would inherit the binding.
- `t1246` to `t1254` are the next free numbers in this worktree, not ones the
  maintainer assigned. The branch is `claude/BUCHAR/TBA`, not
  `claude/BUCHAR/1-70`.
- Reproductions: `local/playground/buchar/1-70/` (untracked).
