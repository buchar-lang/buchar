<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/5-12/STATARRAYCALLFIX - Static-array parameter modes (borrow / ref / own)

**Commit:** `a551a469` (2026-07-23)

Closes a pre-existing gap: a top-level `array[T,n]` parameter was broken in every
mode. A static array decays to a pointer, but the callee prologue bound the
parameter slot to a *pointer-to-pointer* while `impl_buchar_lower_subscript`
treats `slots[sym]` as the element-zero base — so a default read returned stack
garbage, `ref` failed IR verification (read) / silently no-op'd (write), and `own`
was rejected. All three modes now bind the incoming **element-zero pointer** the
subscript path expects, mirroring the fixed-string model the language contract
documents for the analogous decayed aggregate.

- **default (borrow) → immutable borrow.** The prologue binds `slots[sym]`
  directly to the argument's element-zero pointer (alias). Sem marks the
  parameter `isMutable = false` — guarded on `SymbolKind::Parameter` **and** the
  raw `borrow` mode string so the shared `hook_buchar_propagate_name_type` (which
  also runs for `var`/`let` array locals and for `ref`/`own` params) leaves those
  mutable — so the existing "immutable array" subscript-assignment gate and the
  general immutable-binding gate reject both `a[i] = …` and `a = …`.
- **`ref` → mutable write-through.** Same element-zero binding (writes reach the
  caller). The subscript unwraps the sugar's `ref[array]` symbol type to the array
  so the static-array path applies, and the parameter ABI is overridden from
  `sem_to_bir(ref[array])` (a double pointer) to the array's decayed pointer to
  match what the caller passes (`slots[arr]` is element-zero).
- **`own` → independent copy (Model B).** The prologue allocates a fresh
  `[total × elem]` buffer and `memcpy`s the borrowed source into it, so mutation
  stays local. Accepted for **no-ARC element types**
  (`buchar_own_param_type_supported` now includes
  `StaticArray && !transitivelyOwnsArc`); ARC-leaf static arrays remain deferred
  to the 5-12B Slice B ARC-aggregate work (still correctly rejected).

- **Files changed:** `languages/buchar/lowering/src/lower_ops.cpp` (prologue
  `ParamInfo` + element-zero binding for all three modes + `own` buffer copy +
  the `impl_buchar_lower_subscript` `ref[array]` unwrap);
  `languages/buchar/sem/src/json_hooks.cpp` (`buchar_own_param_type_supported`
  accepts no-ARC `StaticArray`; default static-array parameter marked immutable).
- **Generated files regenerated:** none — shared `impl_*` bodies and an existing
  hook; not a new op/hook/grammar, so no `bucle gen`/`submit`.
- **Validated:** full BUCHAR compile harness **388/388** with dynamic ==
  hardcoded, incl. new t404 (borrow read + caller intact), t405 (borrow-mutation
  SG1), t406 (`own` independence), t407 (`ref` write-through); also spot-checked
  multi-dim reads, `own` array-of-records, two `own` array params + a local,
  fixed-string-element arrays, whole-array reassign rejection. Dev + stable
  presets build clean and verified on the stable compiler; PASCALLI sem + BUBAS
  compile green (BUCHAR-only change).
- **Remaining risk:** ARC-leaf static arrays under `own` (deep element copy-in)
  are Slice B; this fix makes that case tractable by giving the array modes
  correct addressing.
