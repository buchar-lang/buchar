<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/1-30 - collections that were never constructed

**Commit:** `3b7c8bba` (2026-09-08)

The ungated half of the phase: every ARC leaf a DECLARATION leaves behind is now
built. The gated half - what a null ARC handle should do when it is met - is
recoded as `1-33` with DG-1-33-A, unchanged in substance.

The queue entry described one gap and the evidence showed three, all of them the
same mistake made in three places. 5-26 wrote the construction step once per
container, and the copies disagreed about which leaf kinds they build:

- A record's fields were built by the record CONSTRUCTOR only, so `var b: bag =
  bag();` worked and `var b: bag;` left every field null. A declaration is the
  record's construction just as much as a constructor call is, and the
  static-array declaration a few branches away in the same function had always
  known that. This is the reported defect; `bucle run` shows it as a silent drop
  because the harness cannot see a crash through `subprocess`.
- A `string` leaf was excluded from the shared walk "to its own declaration
  path" (5-24) - which a field and an element do not have. The static array's own
  element constructor built its `string` elements, so `var a: array[string, 2];`
  produced null elements while `a = []` on the same variable produced empty ones,
  from two functions that were otherwise the same function.
- The dynarray element loop ran for the four collections only, so
  `dynarray[string, 2]` and a dynarray of an ARC-owning record left one null
  pointer per slot.

There is one walk now, `construct_arc_value_at`: it constructs the leaf at the
address it is given and recurses into an aggregate's members, over the ARC-owning
types uniformly. The second static-array constructor is deleted rather than
corrected, because two constructors that must agree about a leaf kind is the
shape that disagreed here. The dynarray loop calls the same walk, which is what
lets an inline-aggregate element be built at all - it has no class-1 default
value to store. Addressing is unchanged, so every leaf is still constructed at
the address the copy-in and destroy witnesses visit.

Rationale: `docs/languages/buchar/design_visions_and_plans.md`, "One constructor,
and one leaf set".

**Files changed** - `languages/buchar/lowering/src/lower_ops.cpp`; five compile
cases t1029-t1033; BUCHAR's `design_visions_and_plans.md`; phase tracking.

**Generated files regenerated** - none moved. `bucle gen` was run for buchar,
pascalli and bubas before the first Dev build per the stale-`out/generated` rule.
No grammar, language JSON, template or emitter changed, so no `bucle submit` was
required. The phase index was regenerated.

**Validated** - BUCHAR compile parity 1007/1007 on Dev, including the five new
cases, each of which was parity-gated before its golden was written. BUCHAR
compile hardcoded 1007/1007 on Stable, which is the tree this change actually
edits. BUCHAR frontend parity, PASCALLI compile parity, BUBAS compile and
frontend parity all pass. Both release presets build. Every new position is
heap-clean under `--heaptrc` (`allocs == frees`, `live=0`), including the
module-global, nested-record, static-array-of-string, and runtime-extent
dynarray forms. Documentation validation and `git diff --check` pass.

**Remaining risk** - Three neighbouring defects were found and deliberately not
fixed, none of them a construction gap: each reproduces from the constructor as
well as from a declaration.

- A plain field's DEFAULT is applied by the constructor and not by a
  declaration, so `var b: bag;` leaves `tag: int = 7` at zero. This is now more
  visible, because the crash that used to precede the read is gone. Whether a
  bare declaration runs field defaults is a language-contract question and wants
  a gate of its own; t1029 writes `tag` before reading it rather than recording
  either answer as a golden.
- An `assoc` reached through a record field cannot be subscripted: `b.ages[2] =
  33` crashes and reading one back emits a pointer where the print helper takes
  an `i64` and fails IR verification. Construction of the field is correct - the
  member-subscript path is not. t1029 counts `b.ages` rather than indexing it.
- `d.resize(n)` on a `dynarray` with ARC elements zero-fills the grown slots, so
  the first read of one segfaults. That is growth, not declaration, and it is
  `1-33`'s subject together with the 5-3 shrink residual recorded beside it in
  `buchar_dynarray_resize`.

An empty `string` leaf costs one allocation per uninitialised field or element
where a null cost none, which is 5-24's accepted trade applied to the member
position; the alternative is the segfault this phase removes. A sparse member
stays unconstructed and remains a located rejection at semantics rather than a
null handle.
