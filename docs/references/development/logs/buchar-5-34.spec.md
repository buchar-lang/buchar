<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/5-34 - the reference-binding conventions BUCHAR/5-33 left standing

Specification for one open phase. Queue entry: `docs/todo.md`.
Authoring rules: `docs/references/development/work_tracking_contract.md`.

**Status: open. S1 and S2 are ungated; S3 opens DG-5-34-A and must not be
implemented before it is resolved.**

## What this is, and what it is not

`5-33` repaired the `ref[T]` write-through and surveyed around it. Three things
that survey turned up were deliberately left outside its contract, because its
subject was the *store* and none of these is that store. They are recorded here
so they are owned rather than inherited by whichever phase next touches class L.

**This is a cleanup slice of three findings that share one file, not one
mechanism.** S1 and S2 are independent defects; S3 is the question S1 raises. A
phase taking only S1 and S2 is a legitimate reading and should say so in its
log; taking S2 alone is not, because S2 is the only one with no relationship to
the other two and would then be stranded again.

All three reproduce on the Stable tree, so none is a regression from `5-33`.

## S1 - a `var h: ref[array[T, n]]` LOCAL does not alias its referent

```buchar
var a: array[int, 3] = [1, 2, 3];
var h: ref[array[int, 3]] = ref a;
print(h[0]);        # prints a garbage pointer, not 1
h[1] = 9;
print(a[1]);        # prints 2 - the write went nowhere
```

`5-12B` binds a `ref a: array[T, n]` PARAMETER's slot directly to the caller's
element-zero pointer, so for that one referent kind the slot already IS the base
address. The parameter path follows that convention and the local reference
declaration path does not: it allocates a slot holding the address, as it does
for every other referent kind.

Every consumer then disagrees with one of the two. `5-33` repaired the two sites
that READ such a slot - `buchar_record_slot_address` and the reference arm of
`impl_buchar_lower_identifier`, which now share one helper - and both follow the
parameter convention, because that is the one the whole-array write-through
needed. Nothing repaired the site that writes the slot.

**What is asked.** Make the local declaration and the parameter prologue agree,
and say in the log which of the two conventions won and why. Subscript read,
subscript write, whole-array write-through and a `ref` pass-through of a local
reference must all behave, and the parameter forms `t1134` already covers must
not regress.

**Not in scope.** No other referent kind changes. `5-33` measured every one of
them through the parameter path and they are correct.

## S2 - `s += "ab"` on a `string` fails IR verification

```buchar
var s: string = "Q";
s += "ab";          # Integer arithmetic operators only work with integral types
                    # %3 = add ptr %1, %2 ... IR verification failed
```

No `ref` is involved; this is the plain local form.
`impl_buchar_lower_aug_assign` selects between `add_i64` and `add_f64` on an
`fp` flag and has no arm for any other kind, so an ARC string pointer reaches an
integer add.

**This is an SG1 violation**, which is what makes it more than a missing arm: a
type error must be a source-located diagnostic before LLVM emission, and raw LLVM
in the output is named in `AGENTS.md` as the signature of a semantic-pass defect.
So the phase decides, and states, one of two things:

- `s += t` on a string MEANS `s = s + t`, in which case the augmented form
  lowers through the same concatenation-and-assign path its binary spelling does
  and semantics accepts it; or
- it has no meaning on a string, in which case **semantics** refuses it with a
  located diagnostic and an expected-error golden.

The binary spelling `s = s + "ab"` works today, which is evidence for the first
reading but not a decision. Whichever is chosen, both modes must agree and the
other compound operators (`-=`, `*=`, `/=`, `%=`) must be refused on a string
rather than left to reach LLVM.

**Check the other non-scalar kinds while here.** The same selector serves every
augmented assignment, so the survey `5-33` did by referent kind is owed again by
target kind: a `list`, `set`, `dynarray`, record or `complex` target of `+=` is
either meaningful, or refused at semantics, and no third outcome is acceptable.

## S3 - the static-array slot convention is stated per site, not enforced

There are now two places that know a `ref` static-array slot must not be
unwrapped. `buchar_record_slot_address` states the exemption in a comment and
the identifier arm reaches it through that helper - which is better than two
copies, and still not a mechanism. Nothing makes a third consumer know it, and
S1 exists precisely because a fourth site does not.

**DG-5-34-A - how a reference slot's convention is carried.** Sketch of the
option space; the phase owes the analysis, not this file:

- **(a) Leave it as documentation.** One helper, one comment, and a note in the
  log. Cheapest, and it is what is there now; S1 is then the argument that it
  does not hold.
- **(b) One accessor pair.** Every read of a reference slot goes through
  `buchar_record_slot_address` and every write through its counterpart, with no
  site touching `C.slots[sym]` for a reference binding directly. Mechanical to
  check by grep, and it does not stop a new referent kind needing a new arm.
- **(c) Normalise the representation.** Make every `ref[T]` slot hold an address
  uniformly, including the static-array case, and pay one load at the element
  paths that today GEP straight from the slot. Removes the exemption instead of
  carrying it, and touches `5-12B`'s parameter ABI - which is why it is a gate
  and not a cleanup.

**(c) is the one that needs approval before any code is written**, because it
changes a calling convention `5-12B` established and `t1134` now pins.

## Class and collisions

Class L (`languages/buchar/lowering/src/lower_ops.cpp`). S3 option (c) would
also reach the parameter prologue in the same file, so it stays within L; none
of the three needs core, and a phase that finds it does has left this
specification and should say so.

The two member-expression defects listed under *Constraints class L carries* in
`docs/todo.md` are NOT part of this phase. They predate `1-35`, they are `assoc`
and `dynarray` faults, and their re-homing is still owed - this phase declines
them for the same reason the three before it did, and taking them on would be a
fourth unrelated subject in one slice.

## Completion

- Both modes agree; parity over every new and changed case.
- A regression case per slice taken, each proven to FAIL on a tree without the
  fix, as `t1129`..`t1135` were.
- S2's decision recorded with its diagnostic golden, or with the cases proving
  the lowering, and the `AGENTS.md` SG1 rule cited either way.
- `t1134`'s parameter forms unchanged.
