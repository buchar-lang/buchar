<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/5-33 - a write-through to a `ref[T]` is an ordinary assignment

**Commit:** `9d0af06f` (2026-09-25)

Assigning through a `ref[T]` binding now runs the core assignment engine at the
referent's address, as every other assignment in the language does. It used to
emit a bare store, which took none of the ownership an assignment applies.

## What the defect was

One site: the write-through arm of `impl_buchar_lower_assign` loaded the
referent address, emitted `store_ty`, and returned. That skipped every arm of
`impl_lower_assign`. The BIR for `t = t + "ab";` through a `ref string` said so
plainly:

```
%12 = call ptr @bucle_string_view_concat(...)   ; +1 owned temp
%13 = load.ptr(%2)                              ; the referent's address
store.ptr(%13, %12)                             ; no retain, no release of old
arc.release(%12)                                ; the drain frees what the caller now names
```

The overwritten value leaked and the new one was freed under the caller. The
first append survived reading freed-but-unreused storage; the second did not,
which is why the phase entry recorded "one append is correct, corruption begins
at the second".

**It was never a `string` defect.** The same store served every referent kind,
so the blast radius is the set of arms it skipped. Measured on the submitted
tree, which still carried the defect, against the fixed one:

| Referent | Before | After |
| --- | --- | --- |
| `int`, `float` | correct | correct |
| `complex` | `z = 1.` on `3+4i` answers `1+4i` | `1+0i` |
| `string` | `allocs=12 frees=10`, over-release 1 | `12/12` |
| `string[15]` | prints undecodable bytes | `clobbered` |
| `list[int]` + `set[int]` | `allocs=8 frees=4`, over-release 2 | `8/8` |
| record with a `string` field | `allocs=6 frees=4`, over-release 1 | `6/6` |
| `array[int, 3]` | **segfault** | `7 8 9` |

**It was not parameter-only either.** A `var r: ref[string]` local and a
`let r: ref[string]` local fail identically; the arm is keyed on the binding's
type, not on where the binding came from.

## The fix

`impl_lower_assign`'s tail is now `impl_assign_value_at(C, rhsNode, addrV,
storeSemTy, setFillRangeFn, collectionCloneFns)` in core, and
`impl_lower_assign` resolves its LHS to an address and a type and calls it.
BUCHAR's write-through calls the same helper with the referent's address and
the referent's type. DG-5-33-A records why this rather than teaching core what a
reference means; the reasoning is in
`docs/languages/buchar/design_visions_and_plans.md`.

**The extraction is a move, not a rewrite.** That tail already depended on
nothing but those five things - the RHS *value* is read from `C.val[rhsNode]`
and was never a parameter - so the only substantive edit inside it is the
set-literal fallback, which read its target type off the LHS symbol and now
reads the parameter. For a `ref set` write-through the symbol names the
reference, so reading it there would have been wrong.

**Two decisions stayed in BUCHAR**, and `t1135` pins both. Which meaning an
assignment to a `ref[T]` has is read off the RHS - `h = 10` writes through,
`h = ref b` rebinds - and that test is unchanged and still in the wrapper. And a
`let`-bound reference is writable-through: its immutability governs rebinding,
not the referent, so core's own immutable-binding rejection must never be the
thing that sees it.

**The array row needed a second repair.** 5-12B binds a `ref a: array[T, n]`
parameter's slot directly to the caller's element-zero pointer, so for that one
referent kind the slot already IS the address - but the reference identifier
path unwrapped every kind alike and read element zero as a pointer. That is why
the whole-array assignment segfaulted before reaching any store.
`buchar_record_slot_address` already stated the exemption for the record path;
the identifier path is the second site that needs it, and it now uses the same
helper. A static array's value is its decayed base pointer, so the value arm
publishes the address rather than loading through it. Element access was always
correct - it GEPs from the slot - and `t1134` exercises both halves so a repair
cannot fix one by breaking the other.

**Files changed**

* `src/compiler/lowering/ops/lower_ops.cpp` - `impl_assign_value_at` extracted;
  `impl_lower_assign` calls it.
* `include/bucle/compiler/lowering/ops/lower_ops.hpp` - its declaration.
* `languages/buchar/lowering/src/lower_ops.cpp` - the write-through arm calls
  the helper; the reference identifier path takes 5-12B's static-array
  exemption.
* `docs/languages/buchar/design_visions_and_plans.md` - DG-5-33-A.
* `docs/languages/buchar/stdlib_module_tree.md` - the standing
  "never write to a `ref string` parameter" constraint is lifted and replaced
  by what the defect was.
* `docs/todo.md` - `5-33` removed; the two findings below added as standing
  constraints.
* `tests/buchar/cases/compile/t1129`..`t1135` - seven cases.

**Generated files regenerated**

* None are affected. `languages/buchar/lowering/src/lower_ops.cpp` is
  handwritten and compiled from the language tree in both source modes;
  `out/generated/languages/buchar/lowering/src/` holds only the engine,
  registry and package. No op was added, so `src/gen/emit_lower_package.cpp`
  and the lowering JSON are untouched and no `gen`/`submit` was required.
* The tree was regenerated and rebuilt before the first Dev build regardless,
  per the stale-generated-products rule.

**Validated**

* **Six suites, all under `--strategy parity --build dev`.** buchar compile
  1209/1209 (1202 before the new cases), buchar frontend 198/198, pascalli
  compile 259/259, pascalli frontend 79/79, bubas compile 142/142, bubas
  frontend 30/30. Core lowering is read by all three languages, so PASCALLI and
  BUBAS are the class-K obligation and not a courtesy.
* **Examples corpus 54/54.**
* **A paired stress measurement, same source and same machine.** Two appends
  through a `ref string`, 5000 runs of the emitted exe each: **726/5000**
  corrupt built by the submitted compiler, **0/5000** built by the fixed one.
  The submitted tree is the control rather than a hand-reverted build, so the
  comparison is against a compiler that really has the defect.
* **Every new case fails on the submitted compiler** and passes on the fixed
  one: `t1129` `12/10`, `t1132` `8/4`, `t1133` `6/4` and stdout, `t1135` `7/5`,
  `t1130` and `t1131` on stdout, and `t1134` with **rc=139**. They detect the
  defect returning, not merely its absence.
* **Verified from a shell, not only through the harness.** All seven compiled
  `--emit exe --heaptrc` and run directly from their output directories: exit
  0, stdout matching, and `12/12`, `0/0`, `2/2`, `8/8`, `6/6`, `0/0`, `7/7`.
  The harness cannot see a teardown fault and a premature release is one.
* `check_runtime_ownership.py`, `check_runtime_fragments.py`,
  `check_vocabulary_agreement.py` (516 symbols across 31 fragments),
  `validate_agent_docs.py`, `git diff --check`.

**Remaining risk**

* *A `var h: ref[array[T, n]]` LOCAL is broken and is not repaired here.*
  `h[0]` reads a garbage pointer and `h[1] = 9` writes nowhere, because a local
  reference's slot is an alloca holding the address while 5-12B's convention
  says the slot IS the base. The identifier repair above follows the parameter
  convention, which is the one the whole-assignment defect needed; it does not
  make the local case worse and does not make it right. It is its own defect in
  the reference *declaration* path, and it is recorded as a standing constraint
  in `docs/todo.md` rather than fixed under this phase's contract.
* *`s += "ab"` on a plain `string` fails IR verification* with
  `Integer arithmetic operators only work with integral types` on an `add ptr`.
  It reproduces with no `ref` anywhere, so it predates this phase and is not a
  reference defect - but it is an SG1 violation, since semantics should have
  refused it with a located diagnostic long before LLVM. Recorded, not fixed:
  the augmented-assignment lowering is a different site from the one this phase
  contracted to repair.
* *The static-array slot convention is stated per site, not enforced.* There are
  now two places that know a `ref` static-array slot must not be unwrapped, and
  nothing makes a third one know it. A referent kind added later with its own
  slot convention has the same shape of hole.
* *The survey is by referent kind, not exhaustive over producers.* Every kind in
  the table above is covered by a case, but a referent whose RHS takes a
  producer shape none of the seven exercises would reach the engine's arms
  through a path this phase did not measure.
* *Class L's two member-expression defects in `assoc` and `dynarray` remain open
  and unassigned.* This is the third phase in a row offered them by adjacency
  and the third to decline: the subject here was reference write-through, not
  member expressions. The re-homing decision is still owed.
