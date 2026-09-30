<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/1-44 - the two member-expression lowering defects

**Commit:** `efc6eee6` (2026-09-30)

Two faults in `impl_buchar_lower_member_expr` and its qualified-subscript
sibling, open and belonging to no phase's contract. Both reproduced on Stable
before this phase and do not after it. Gates: none were reached - each defect
turned out to be a missing arm in an existing dispatch rather than a choice
about where the arm belongs, and the `assoc` one stayed in the language tree on
the evidence below rather than by inheritance.

## Defect 1 - an `assoc` field subscript had no arm at all

The record path of `impl_buchar_lower_member_expr` folds a trailing subscript
into the member expression and then dispatches on the FIELD's type. It carried
arms for `dynarray`/`list` (5-26), `sparsematrix` (5-29) and the inline static
array, and none for `assoc`. The access therefore fell through to the plain
field path, which publishes the field's slot as the address and loads the
field's contents as the value - and an `assoc` field's contents are its ARC
handle.

Both halves of the access were wrong, and only one of them was visible:

* **A read** handed that handle on where the value's type was expected.
  `print(r.m[k])` passed a `ptr` to an `i64` parameter, which IR verification
  caught - this is the half `t1029` recorded and `t1042` declined to assert.
* **A write** stored the element over the handle itself. `r.m[k] = v` overwrote
  the assoc pointer with the value and the next use segfaulted. Nothing caught
  this, because storing an `i64` through a `ptr` is well-formed IR.

This is the same shape 5-26 removed from the dynarray field, one collection
later. The repair is the bare `m[k]` access reached through the field's loaded
handle: a key staged by `emit_set_elem_to_ptr`, then the checked
`buchar_assoc_value_addr`, publishing `C.addr` as well as `C.val` - which is
what makes the subscript assignment correct rather than only the read.

**It was not core's.** The queue entry allowed that this arm might belong in
class K. It does not: the arm dispatches on a BUCHAR `TypeKind::HashMap` field
inside a BUCHAR record-member op and calls a `buchar_assoc_*` runtime entry
point, so LA1 keeps it in `languages/buchar/`. No core file changed.

The language's contract is unchanged and deliberately so: a subscript write
replaces an existing value and an absent key stops the program. That check is
the runtime's, in `buchar_assoc_value_addr`, and the arm adds no second one -
so the field spelling traps exactly where the bare spelling does.

## Defect 2 - a qualified export subscript recursed until the stack ran out

`impl_buchar_lower_resolved_subscript` hands the subscript implementation
`&node` for BOTH the expression and its object, because a qualified member
expression is its own object - its alias base is a namespace token carrying no
runtime value. Every route that implementation takes to a base pointer must
therefore find one without lowering the object first.

An imported global arrives with its external BIR global registered in
`C.symToGlobal` by `predeclare_external_function_stubs`, but with no `C.slots`
entry. That entry is made by core's `ensure_slot`, which only an identifier
lowering calls. So the unqualified `data[i]` arrived with the slot primed by
lowering `data`, and the qualified `t.data[i]` never lowered an identifier and
arrived without it. Both routes past that miss - the static-array one in
`buchar_lower_subscript_impl` and `load_dynarray_ptr` for a dynarray - end in
`C.lowerExprCallback(objNode)`, which for this node re-enters the same member
expression. The compiler died of `STATUS_STACK_OVERFLOW` (`0xC00000FD`) with
nothing printed, which is why it read as an abort with no diagnostic.

A method call on the same export was unaffected throughout, because
`impl_emit_resolved_call` never asks for a base pointer. That asymmetry is what
made the fault look like a property of module exports rather than of the base
pointer, and it is asserted in the new case beside the subscripts.

The repair primes the slot from the registered global - what `ensure_slot` would
have done, and the same registration the module-global declaration path already
performs for a module's own globals, where `GlobalValueLowerer::primeSlots` does
it for a program's own top-level globals and documents the same reason: not
every use goes through `ensure_slot`. Both spellings then compute the base
pointer identically, which is the property that matters: the unqualified one is
known good. One priming covers `array` and `dynarray` together, because both
routes consult `C.slots` first.

**The recursion is also prevented, which is not the same as cured.** The priming
removes today's cause; a guard before the delegation removes the failure mode.
All four routes to a base pointer - the static-array slot read,
`load_dynarray_ptr`, `buchar_view_addr` and the sparse handle - consult
`C.slots` for the object's symbol first and end in `C.lowerExprCallback(objNode)`
when they find nothing, so the slot is the single precondition that decides
whether any of them can terminate. Testing it once before delegating is
therefore equivalent to testing all four. Verified by removing the priming and
rebuilding: the compiler reports

```
error: internal: qualified export 'data' reached a subscript with no storage
registered for it
```

with file, line and column, where the same tree previously exited
`0xC00000FD` naming nothing.

**Writes through an alias are out of scope and stay refused.** An imported
binding is immutable at the importer, and semantics rejects `t.data[i] = v`
before lowering sees it. Only the read spelling ever reached the recursion.

## Defect 3 - the same gap at `view`, found by asking what semantics admits

The two reported defects are instances of one class: semantics admits a field
kind and lowering has no arm for it. That framing is checkable rather than
suggestive, because the admitting side is a single list -
`buchar_subscript_elem_type` in `json_hooks.cpp`, plus the `sparsematrix` arm
beside it in `hook_buchar_resolve_member_type`. Reading the two sides against
each other:

| Field kind semantics admits | Lowering arm before this phase |
| --- | --- |
| `StaticArray` | yes |
| `DynArray` | yes (5-26) |
| `List` | yes (5-26) |
| `SparseMatrix` | yes (5-29) |
| `HashMap` | **no** - defect 1 |
| `View` | **no** - unreported |

`view` was the sixth row and nobody had filed it. It fails exactly as the other
two did: `print(h.w[2])` on a `view` field published the whole
`{ ptr, [N x i64], [N x i64] }` descriptor as the element and passed that struct
to an `i64` parameter. Semantics has admitted the spelling since 5-23.

The arm is the bare view access with one step removed: a view descriptor is
stored INLINE in the record, so the field's own `fieldPtr` already is the
descriptor address that `buchar_view_addr` computes for a bare view.

**The list is now closed, and closed by construction rather than by this
reading.** A folded subscript that matches no arm no longer falls through to the
plain field path - which cannot serve one, since it publishes the field and
silently discards the subscript. It reports instead, naming the field's type.
That is the difference between a defect class that recurred four times and one
that cannot recur silently: the next kind semantics admits without an arm is a
compile error at the site that would have miscompiled it.

Verified by removing the `view` arm and rebuilding, which yields

```
error: internal: no lowering arm for a subscripted 'view<int>[4]' field;
semantics admits this access, so lowering owes it an arm
```

where the same tree previously produced the silent IR failure.

## Files changed

* `languages/buchar/lowering/src/lower_ops.cpp` - the `assoc` and `view` field
  arms and the no-arm guard in `impl_buchar_lower_member_expr`; the slot priming
  and the no-storage guard in `impl_buchar_lower_resolved_subscript`; a forward
  declaration for `buchar_view_elem_addr` beside the two view helpers already
  declared there for this same reason.
* `tests/buchar/cases/compile/t1042_member_bracket_rank_reads/` - the `assoc`
  field read and its subscript replacement, the `view` field at both ranks with
  its write-through to the source, and the comment that had recorded why the
  `assoc` one was absent.
* `tests/buchar/cases/compile/t1029_record_decl_constructs_collection_fields/` -
  the comment stating the defect as live, corrected and pointed at t1042. Its
  assertions are unchanged: `.len` is what proves construction there.
* `tests/buchar/cases/compile/t1152_module_export_alias_subscript/` - new;
  both ranks and both storage kinds through an alias, beside the method call.
* `tests/buchar/cases/compile/t1153_collection_field_aggregate_elements/` - new;
  the inline-aggregate branch of both new arms, which is invisible to IR
  verification because both answers are pointers, so it is asserted through
  chained access and a write that must reach the stored element.

## Generated files regenerated

`bucle gen --language buchar|pascalli|bubas` was run before the first Dev build,
as the preset rule requires. No canonical grammar, JSON or emitter changed, so
the products are unchanged - `test.py idempotence --language buchar` reports
idempotent and all 66 indexed files matching the stable tree. No `bucle submit`
was needed: the change is to handwritten language source, which is already the
canonical authority for it.

## Validated

Dev, `--build dev`:

* `buchar compile --strategy parity` - **1227 passed, 0 failed**
* `buchar frontend --strategy parity` - **201 passed, 0 failed**
* `pascalli compile --strategy parity` - **264 passed, 0 failed**
* `bubas compile --strategy parity` - **145 passed, 0 failed**
* `idempotence --language buchar` - idempotent, 66 files match stable

Stable, `--build stable`:

* `buchar compile --strategy hardcoded` - **1227 passed, 0 failed**
* Both reproducers fixed on the Stable binary too, which is where they were
  reported.

Both new and changed goldens were written through `test.py update`, so each
passed dynamic/hardcoded comparison before acceptance (P6). `t1042` needed
`--force`: `--write-missing` reports `[OK ... golden update; parity]` while
keeping the old file, so the parity line alone does not mean the golden was
rewritten.

Heap balance was measured directly on the new arms rather than inferred: an
ARC-valued `assoc` field read and subscript-replaced reports
`allocs=11 frees=11 live=0`, identical to the bare spelling of the same program,
and the two new cases report `15/15` and `17/17` live=0.

Both guards were verified by making the fault they exist for actually happen -
removing the priming, and removing the `view` arm - rebuilding, and reading the
diagnostic. Neither is asserted from inspection. Neither is a harness case: a
case would have to assert an internal inconsistency that cannot be reached from
source while the code is correct, which is the same reason the original abort
had no case.

## Remaining risk

An earlier draft of this log listed four risks. Three were closed rather than
carried, and one of those turned out to be a live defect rather than a risk -
it is defect 3 above. What follows is what is actually left.

* **One statement of "prime a slot from a registered global" lives in the
  language, where core has another.** Core's `ensure_slot` is `static` and
  unreachable from a language tree, so the registration is restated rather than
  called. This is the file's existing convention, not something this phase
  introduced - `GlobalValueLowerer::primeSlots` already does it for a program's
  own top-level globals, and its comment already gives the reason: not every use
  goes through `ensure_slot`. The drift it invites is now **detected and loud**
  rather than silent: `t1152` asserts the qualified and unqualified spellings of
  the same data against each other, so a core change that altered how a
  global-backed symbol becomes a slot fails that case, and the guard turns the
  failure into a named diagnostic instead of a stack overflow.

  What is left is the duplication itself, and removing it means exposing a core
  entry point - `include/bucle/compiler/lowering/ops/lower_ops.hpp` and
  `src/compiler/lowering/ops/lower_ops.cpp`, which is **class K**, whose other
  active member is `BUCLE/LOWER-1`. That is a core contract change affecting all
  three languages, so it is the maintainer's to schedule and is deliberately not
  taken here.

  **It is carried as `BUCLE/LOWER-2`**, in `docs/todo.md` beside its class-mate,
  with its three options and the class-K gate the maintainer resolves: (A) leave
  the restatement, with `t1152` as the detector - free, one duplicated concept;
  (B) expose `ensure_slot` as a generic core entry point and have all three
  languages call it - one statement, but widens the core surface; (C) give
  `LoweringContext` a member that materialises a slot, making it the context's
  own invariant rather than an op helper's - the cleanest boundary and the
  largest change. (A) is what this phase ships, and declining is a real outcome
  for that phase rather than a failure to do it.

* **The `assoc` and `view` arms are asserted at the element kinds BUCHAR can
  spell today.** `t1153` covers records and static arrays as element values and
  `t1042` covers scalars; a tuple element takes the same
  `is_inline_aggregate_elem` branch as a record and is not separately asserted,
  because the branch does not distinguish them.

* **The no-arm guard reports an internal error, which is the right answer only
  while semantics is the authority on what is indexable.** If a future phase
  admits a field kind at lowering that semantics has not typed, the guard fires
  on correct input. Nothing currently does that, and the guard names the type so
  the diagnosis is immediate, but the guard encodes the direction of that
  dependency and a phase reversing it must revisit it.

* **A view field's lifetime is unchecked, as every view's is.** `h.w` may outlive
  the storage it borrows, and a record field makes that easier to do by accident
  than a frame local does - the field survives as long as the record. This is
  the documented `view` contract (5-23) rather than anything this phase changed,
  and the new arm neither widens nor narrows it.
