<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/1-93 - an assigned `dynarray[variant]` literal boxes its scalars

**Commit:** `29cad78e` (2026-11-11)

**Kind:** fix

`c = [s, 4]` into a `dynarray[variant, 2]` now boxes each scalar, hardcoded
and dynamic, at `-O 0` and `-O 2`. Before, the first read failed with
`runtime error: variant holds '<invalid>'`. The fix is in BUCHAR's lowering
alone (class L). DG-VARIANT-1-A was not taken first, so the assignment's
literal goes through the declaration's construction, not a core box op.

## Cause

The declaration routes a variant-element literal through BUCHAR's
`construct_variant_dynarray_literal`, which boxes each leaf through
`buchar_store_variant`. The assignment reached core `impl_lower_assign`, whose
literal population stored each scalar raw, because boxing is BUCHAR's. The
entry named a local and a module global. Every other assignment target that
names a `dynarray[variant]` failed the same way, as measured on the
pre-change compiler: a `ref` write-through, a record field, a list element, a
rank-2 array, and a module global assigned at the top level.

## What changed

`languages/buchar/lowering/src/lower_ops.cpp` only:

- `impl_buchar_lower_assign` claims an element-naming array literal assigned
  to a `dynarray` whose element is a `variant`. It resolves the target address
  the way the variant-target arm above it does, so a module global gets its
  frame slot. A `ref` write-through is claimed at the referent's address.
  `c = []` names no element to box and stays on core's path, which already
  ran correctly and balanced.
- `buchar_assign_variant_dynarray_literal` restates core's whole-`dynarray`
  assignment around the declaration's construction. A runtime-extent target
  keeps the shape it has now (1-14), read before the RHS is lowered. The old
  array is released only after the new one is built, so `c = [c[1], c[0]]`
  reads the old elements.
- `construct_dynarray_value` takes the extents an assignment read
  (`knownExtents`), because an assignment has no type node to lower them from.
- `construct_variant_dynarray_literal` now checks the leaf count against a
  runtime extent with the trap core's literal population uses (DG-INIT-B).
  The assignment needed it to keep core's behaviour. It also fixes the
  declaration form: `var c: dynarray[variant, m] = [a, b, c]` with `m = 2`
  had written the third element past the buffer with no diagnostic, because
  `buchar_dynarray_flat_addr` checks no bound. A compile-time extent is
  checked by semantics and emits no guard, so the IR of existing declarations
  is unchanged.

Semantics already refuses an assignment to a `let` binding or to a field of
one (B0049) before lowering, so the new arm, which runs before core's own
immutability check, admits nothing new. No canonical grammar, language JSON
or generator input changed, so nothing was regenerated for the phase or
submitted.

## Cases

- `t1416`, `expect_heap_balance`: a local, the self-referencing swap, a
  module global inside a `def` and at the top level, a `ref` write-through,
  a record field, a list element, rank 2, and a runtime extent.
- `t1417`, `expect_runtime_error`: an assignment longer than its runtime
  extent traps.
- `t1418`, `expect_runtime_error`: a declaration longer than its runtime
  extent traps.

`t1416` fails on the pre-change compiler with the runtime error and `t1418`
runs to completion. `t1417` trapped before as well, because core's
population carried the guard.

## Validation

Both build trees predated the integration merge. Stable was built, all three
languages were regenerated with it, and Dev was built. The probe matrix ran
under `bucle run --heaptrc` in both modes at `-O 0` and `-O 2`, and every
target shape was correct and balanced. Dev and Stable built without warnings.

On Dev under `--strategy parity`, with `--deep` for compile: BUCHAR compile
1850 passed, 0 failed, the three new cases included; PASCALLI compile 372;
BUBAS compile 150; BUCHAR frontend 203; PASCALLI frontend 92; BUBAS frontend
32. No existing golden moved. The `t141` cases also pass on Stable.
