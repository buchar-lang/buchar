<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/5-12B Slice B — `own` ARC-leaf aggregates + general scope-exit ARC release

**Commit:** d28a9691 (2026-07-23)

Extends `own` (`ParamMode::Copy`) to `record`/`tuple`/`array` parameters that
transitively own ARC (`string`/`list`/`set`/`dynarray` leaves) — the callee gets
an independent copy, mutating it never touches the caller, and the copy is freed
at scope exit with no leak or double-free. Reaching this required first building a
prerequisite the Slice B plan had assumed already existed, which in turn surfaced
two pre-existing architectural bugs the leak had masked. Done as one program (per
the developer's decision to take the general fix rather than a scoped one).

**Prerequisite — general BUCHAR scope-exit ARC release (Slice B0).** BUCHAR never
released ARC-owning *locals* at scope exit: `impl_buchar_lower_def_fn` /
`impl_buchar_lower_program` own their function/program lowering and — unlike the
core `lower_subroutine_body`/`impl_lower_program` — never called the (core,
anonymous-namespace) release walk. Every local `string`/`list`/`set`/`dynarray`
and every ARC-leaf aggregate leaked; the stdout-only harness never caught it and
parity held because both modes leaked identically. Fix:

- **Expose the walk.** Core `emit_string_scope_releases` → public
  `emit_scope_releases(LoweringContext&, const Symbol* skipReturned = nullptr)`
  (declared in `ops/lower_ops.hpp`); it now also releases `own`/`Copy` parameters
  that own ARC (`sym->kind == Parameter && paramMode == Copy && …`) — the Slice B
  release predicate. Core's own callers pass `skipReturned = nullptr` (PASCALLI
  behaviour unchanged, LA1-clean — the walk keys only on generic
  `isArcOwning`/`transitivelyOwnsArc`/`paramMode`).
- **Wire BUCHAR exits.** `emit_scope_releases` is now called before every `ret` in
  `impl_buchar_lower_return`, the fall-through `ret` in `impl_buchar_lower_def_fn`,
  and the final `ret` in `impl_buchar_lower_program`.
- **Move-on-return.** Releasing every local would double-free a local returned by
  identity (`return xs` hands the caller the same allocation). `impl_buchar_lower_
  return` classifies the ARC-owning return value: a bare identifier bound to an
  owned local/`own` param **moves** (its slot is `skipReturned`, ownership
  transfers); a borrowed sub-object (`r.field`/`a[i]`) is **retained** before the
  release (the caller gets its own +1); an owned rvalue (call/literal/ctor) is
  already fresh. Move-vs-clone is unobservable (the local is dead after `return`),
  so move is chosen — no extra clone, no gate.

**Bug B0-A — cross-module ARC type identity (t316/t320/t322).** The
`@bucle_arc_registry` and `@bucle_arc_count` globals were per-module `internal`
globals and the type id stored in an object header is a per-module registration
index; an ARC value allocated in one
module and released in another indexed the wrong (or empty) registry → wrong/null
descriptor → segfault. Masked until now because cross-module ARC values were never
released. Fix (core `llvm_runtime.cpp`): both globals become `LinkOnceODR` + COMDAT
so the linker folds every module's copy into one shared table — id assignment and
descriptor lookup are process-wide consistent. Functionally inert for a
single-module program.

**Bug B0-B — uninitialised ARC local slots (t293).** A bare `var s: string;` (and a
`record`/`tuple` with ARC leaves, no initializer) left its slot as stack garbage.
Both the reassign/unpack "release the old value" step and the new scope-exit release
read the slot, and releasing a garbage pointer segfaults — it "worked" before only
because a fresh stack page read as zero (UB). Fix (`impl_buchar_lower_value_decl`):
null-init a `String` slot and `memset(0)` a `Record`/`Tuple` slot when there is no
initializer (List/Set/DynArray default-construct or null already; StaticArray
zero-inits via the existing E1 path).

**Slice B — `own` ARC-leaf aggregate copy-in.** With the release in place, the
prologue makes the `own` copy independent via the per-type witness
(`aggregate_arc_op(slot, T, copy-in=0)` — retain a `string` leaf, deep-clone a
`list`/`set`/`dynarray` leaf; it also *emits* the witness so a type appearing only
as an `own` param is covered). Record/Tuple: witness copy-in after the by-value
store; StaticArray: witness copy-in after the buffer `memcpy`. The sem gate
`buchar_own_param_type_supported` now accepts `Record`/`Tuple`/`StaticArray`
unconditionally (Slice A no-ARC + Slice B ARC-leaf); top-level ARC collections
(`string`/`list`/`set`/`dynarray` — Slice C) and `view` stay rejected (SG1).

- **Files changed:** `src/compiler/lowering/ops/lower_ops.cpp` with
  `include/bucle/compiler/lowering/ops/lower_ops.hpp` (expose `emit_scope_releases`
  plus the own-param/skip predicate); `src/compiler/backend/runtime/llvm_runtime.cpp`
  (shared LinkOnceODR/COMDAT ARC registry + count); `languages/buchar/lowering/src/
  lower_ops.cpp` (scope-release wiring at every exit + move/retain-on-return +
  uninitialised-ARC-local null/zero-init + `own` aggregate/array witness copy-in);
  `languages/buchar/sem/src/json_hooks.cpp` (`buchar_own_param_type_supported`
  accepts ARC-leaf aggregates).
- **Generated files regenerated:** none — all edits are in shared `impl_*`/core
  bodies, an existing sem hook, and core runtime materialisation; not a new
  op/hook/grammar, so no `bucle gen`/`submit`. **PASCALLI `.ll` goldens regenerated**
  (91 files) for the intended `internal → linkonce_odr, comdat` ARC-registry
  linkage change — the *only* delta, confirmed across all 91.
- **Validated:** full BUCHAR compile harness **392/392** with dynamic == hardcoded
  on **both** dev and stable release presets (new t408 `own` record+string, t409
  `own` record+list deep-clone, t410 `own` array-of-string, t411 `own` record with
  string+list leaves; previously-crashing t293/t316/t320/t322 now green). PASCALLI
  sem + BUBAS compile green.
- **Remaining risk:** (1) Slice C — top-level `own string`/`list`/`set`/`dynarray`
  (still SG1-rejected). (2) The ARC type registry has a fixed 64-slot table with no
  bounds check and per-module registration is not deduplicated (each module using a
  type consumes a slot); correct for realistic programs, a distant overflow edge —
  registering each type once globally is a possible follow-up. (3) Returning a
  *borrowed aggregate* sub-object by value, or a borrow parameter by identity, would
  need a witness-level retain — untested and deferred. (4) Pre-existing/unrelated:
  BUBAS `frontend` harness shows AST-dump number-formatting drift
  (`value=10.000000` vs `value=10`) surfaced by the rebuild — no file this work
  touched affects the frontend/AST printer.
