<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/5-12B Slice C — `own` top-level ARC collections (completes the `own` feature)

**Commit:** (pending, 2026-07-24)

Final slice of the `own` (`ParamMode::Copy`) parameter feature: `own` now accepts
the top-level ARC heap collections `string` / `list[T]` / `set[T]` / `dynarray[T]`.
The callee gets an independent value, mutating it never touches the caller, and the
copy is freed at scope exit. With this, every declared type is now handled — the
only rejected case is `view`, a non-owning alias.

- **Sem gate.** `buchar_own_param_type_supported`
  (`languages/buchar/sem/src/json_hooks.cpp`) now accepts `String`/`List`/`HashSet`/
  `DynArray`. `view` is the sole `default: return false` case and gets a *targeted*
  SG1 in `hook_buchar_propagate_name_type` (`an 'own' parameter '…' is not allowed
  for a 'view': a view is a non-owning alias; take 'own' of its backing collection`,
  DG-5-12B-C) rather than the generic "not yet supported" message.
- **Prologue clone-in.** A new `clone_own_collection` helper
  (`languages/buchar/lowering/src/lower_ops.cpp`) produces an owned copy of the
  borrowed argument pointer: a `string` is `arc_retain`ed (immutable, so a retained
  share is an independent value — matching `var s = borrowedString`); a `list`/`set`/
  `dynarray` is deep-cloned via its Tier-B clone fn (`buchar_list_clone` /
  `buchar_set_clone` / `buchar_dynarray_clone`). The def-fn prologue stores the clone
  into the slot for an `own` `isArcOwning` param; `emit_scope_releases` already frees
  it at scope exit (own-mode direct-ARC path from Slice B), balancing the clone. The
  Slice B aggregate-witness copy-in is now guarded to `transitivelyOwnsArc &&
  !isArcOwning`, so a top-level collection takes the clone path and an ARC-leaf
  `record`/`tuple`/`array` takes the witness path — mutually exclusive. Model B is
  unchanged: the caller passes the collection by borrow, the callee owns the clone.
- **Files changed:** `languages/buchar/sem/src/json_hooks.cpp` (gate + targeted view
  diagnostic); `languages/buchar/lowering/src/lower_ops.cpp` (new
  `clone_own_collection` helper, prologue clone-in, and the Slice B witness guard).
- **Generated files regenerated:** none — a relaxed existing sem hook and shared
  `impl_*` lowering; not a new op/hook/grammar, so no `bucle gen`/`submit`.
- **Validated:** full BUCHAR compile harness **396/396** dynamic == hardcoded on both
  dev and stable presets — new t412 (`own list` deep-clone append-independence), t413
  (`own set` add-independence), t414 (`own dynarray` element-mutation independence),
  t415 (`own string` reassignment-independence); t388 repointed from the (now
  accepted) `own list` rejection to the `own view` targeted rejection. PASCALLI sem +
  BUBAS compile green (BUCHAR-only change).
- **Remaining risk:** the `own` feature is complete for all declared types. The
  residuals from Slice B stand (fixed 64-slot ARC registry with per-module
  registration; borrowed-aggregate-return / borrow-param-return would need a
  witness-level retain) — both orthogonal to `own` params.
