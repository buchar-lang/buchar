<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/1-84 - semantics admits what lowering cannot honour

Specification for one open phase. Queue entry: `docs/todo.md`.
Authoring rules: `docs/references/development/work_tracking_contract.md`.

**Status: open, no gate (2026-10-15).** Three small defects. The phase
absorbs `BUCHAR/1-86` and `BUCHAR/1-87`, which have no entries of their own.
Each defect adds its own case and changes no existing golden.

## `range` outside a `for`

Found by `BUCHAR/1-80`; probe `local/playground/buchar/1-80/rangeprint.bu`.
`print(range(3));` and `let r := range(3);` get as far as core lowering, which
reports `internal: call to 'range' has no resolved subprogram symbol`. `range`
can only be the source of a `for`. Expected: semantics refuses the call at its
source position and says so (SG1).

## A `ref` to a number aliases a number of another type

Found by `BUCHAR/1-83`; probe `local/playground/buchar/1-83/refnum.bu`.
With `whole: int`, `def halve(ref x: float)` accepts `halve(ref whole)`. After
`var r: ref[float] = ref whole; r = 7.5;`, `whole` prints
`4620130267728707584`, which is the bit pattern of `7.5`. This happens at
`-O 0` and `-O 2`, in both modes. The `Reference` arm of
`buchar_types_compatible` compares referents by assignment compatibility, so
numeric widening is allowed for an alias, and an alias cannot change a value's
representation. `1-83` fixed only the `variant` referent. Expected: a refusal
at the source position that names both types.

## A typed tuple declaration does not widen its elements

Found by `BUCLE/SYNERR-7`; probe `local/playground/buchar/synerr7/widen.bu`.
`var (u, v): tuple[int, float] = (6, 7);` prints `v` as `3.45846e-323`,
because the `int` bits are read as a `float`. `var t: tuple[int, float] =
(6, 7);` widens correctly, and so does a `float` literal in the same slot.
Expected: the element is converted.

## One rule for both

The last two defects break the same rule. Where compatibility allows numeric
widening, a conversion must actually happen, and where no conversion is
possible, the program must be refused. The `ref` case can only be refused; the
tuple element can be converted.

Where the tuple defect lives (semantics or BUCHAR lowering) has not been read
yet. If it is in lowering, the phase also enters class **L**. If reading it
shows a mechanism unrelated to the `ref` defect, split it back out under its
own code (`BUCHAR/1-86`).

## Order

`BUCHAR/1-85` runs after this phase and gives the new refusals BUCHAR's type
spelling along with every other message.
