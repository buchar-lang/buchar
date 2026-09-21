<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/5-12B - `own` parameters: Model B copy-in + scalar/record/tuple support

**Commit:** `e0a9317b` (2026-07-23)

Wraps up the 5-12 `own` parameter feature (the static-array modes then followed in
BUCHAR/5-12/STATARRAYCALLFIX, above). Two parts.

**Model B — uniform callee-owned copy-in.** 5-12 implemented `own` for fixed
strings via *Model A*: a caller-side temporary was checked-copied at the callsite
and its address passed, so the callee mutated the temp. This is converted to
**Model B**: the caller passes the source **by borrow** (identically to a default
parameter) and the **callee prologue** allocates its own slot and performs the
checked copy-in there. Locating the copy-in in the callee gives one copy-in
mechanism that every `own` type reuses. The callsite temp now materialises *only*
for a non-fixed source (a representation coercion shared by all modes); the
now-unused `is_copy_param` core helper was removed.

**Slice A — scalars + reference-count-free `record`/`tuple`.** The
`ParamMode::Copy` sem guard now consults `buchar_own_param_type_supported`, which
accepts fixed strings, scalar value types, and `Record`/`Tuple` with no ARC leaf.
Verified empirically that the callee prologue already gives these an independent,
mutable by-value copy (a default record/tuple param is passed and stored by
value; scalars pass by value regardless), so `own` reuses it with no lowering
change. The rejection message was generalised (`… not yet supported for type
'T'`). ARC-owning collections (Slice C) and ARC-leaf aggregates (Slice B) stay
deferred with a positioned SG1.

- **Files changed:** `src/compiler/lowering/ops/lower_ops.cpp` (callsite
  `collect_call_args`: `own` fixed→fixed passes the source by borrow; removed
  `is_copy_param`); `languages/buchar/lowering/src/lower_ops.cpp` (callee prologue
  `ParamMode::Copy` fixed-string copy-in); `languages/buchar/sem/src/json_hooks.cpp`
  (`buchar_own_param_type_supported` + generalised guard).
- **Generated files regenerated:** none — shared `impl_*` and an existing hook
  body (mirrors 5-12's regen-free property).
- **Validated:** full BUCHAR compile harness **384/384**, dynamic == hardcoded,
  incl. t402 (`own` scalar independence), t403 (`own` scalar record field-mutation
  independence); t388 repurposed from the now-valid `own int` to a still-deferred
  `own list[int]` SG1. IR confirmed the copy is emitted inside the callee. Dev +
  stable presets build clean; PASCALLI sem + BUBAS compile green (core
  `collect_call_args` change is inert for languages that emit no `Copy` param).
- **Remaining risk:** Slice B (ARC-leaf aggregates) and Slice C (ARC collections)
  remain open; both extend the same Model-B callee-prologue mechanism.
