<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/5-18 - Collection retyping / conversion (array ↔ list ↔ set ↔ dynarray)

**Commit:** `f0bf0e0c` (2026-07-20)

A collection constructor-call whose single argument is itself a collection is now
a **conversion**: the source is flattened row-major and each element inserted into
a fresh target (`set` deduplicates; `array`/`dynarray` enforce
`product(shape) == source length`). `string` source/target was deferred (a
separate element-typing question); all four array-like kinds — array, list, set,
dynarray — are supported as both source and target.

**Decision gate (approved this session):** defer `string`; full `dynarray`
coverage (source + target + tests). Built in two internally parity-checked slices.

**Disambiguation (the core subtlety):** "single collection arg → conversion" is
too aggressive — `list[list[int]](aListInt)` builds a **one-element** list, not a
flatten. The rule is: convert only when the single collection arg is *not itself*
storable as a target element `T` (`buchar_list_elem_compatible(argTy, T)` is
false). Sem and lowering re-derive this identical predicate, so no context flag is
stored (P2/P5-clean).

**Slice A — list/set targets (no parser regen).** `hook_buchar_resolve_list_/
set_constructor` detect the conversion and validate the source element against `T`
(SG1). `impl_buchar_lower_list_/set_construct` gained a conversion branch that
walks the source (new self-contained `buchar_walk_source_elements`, reusing the
5-17 foreach per-kind bound/addr knowledge without touching `impl_buchar_lower_
for_in`) and appends/adds each converted element. Both modes share these impl
bodies — no regen. Tests t389–t394.

**Slice B — array/dynarray targets (grammar + AST + parser regen).** Grammar:
the `array`/`dynarray` primary-expression branches now parse the full shaped type
by reusing `<array_size_opt>`/`<dynarray_size_opt>`, wrapping it into
`ArrayConstructorASTNode {TYPE, ARGS}` / new `DynArrayConstructorASTNode
{TYPE, ARGS}` (the constructor carries the full type node, so the target sem type —
with shape, incl. 5-19 runtime extents — comes free from the existing type hooks).
`ArrayConstructorASTNode` was repurposed from the retired bare-array reject to
`hook_buchar_resolve_array_constructor`; a shared checker enforces the element type
and, when both counts are static, `product(shape) == source length` (SG1). Two new
Tier-C lowering ops wired through the LA5 sites (`buchar_lower.json` op-decl +
node-map, `dynamic_lowerer.cpp`, `emit_lower_package.cpp`): `array_construct` fills
an inline buffer exposed via `C.addr[node]` (the existing decl-init "whole
static-array copy-by-value" path copies it in — no decl-init change); `dynarray_
construct` allocates a shaped dynarray and produces an owned pointer that the
dynarray decl-init's owned-rvalue path moves. A runtime length guard
(`buchar_collection_convert_length_error`, LA4 runtime, printf + exit(1)) traps
dynamic-length source mismatches. Tests t395–t401 (incl. runtime + two SG1 cases).

**Trap fixed mid-implementation:** `BirBuilder::createBlock` moves the insertion
point, so the length-guard's `cond_br` must branch from a captured predecessor
block (mirroring `impl_buchar_lower_for_in`); the first cut emitted it into the
wrong block → "entry has no terminator" IR-verify failure.

**Files changed (canonical):** grammar `buchar_expressions.bgsyn`; `buchar_ast.json`;
`buchar_sem.json` + `sem/src/json_hooks.cpp` (+ `json_hooks.hpp` hand-sync);
`buchar_lower.json` + `lowering/src/lower_ops.cpp` (+ `lower_ops.hpp`),
`dynamic_lowerer.cpp`, `buchar_runtime.cpp`; generator `src/gen/emit_lower_package.cpp`.
No `buchar_control_panel.cpp` change (new *rules*, not a new pass). **Regenerated +
submitted** AST/parser/sem/lowering products (`bucle gen` + `submit`, idempotent,
dev==stable). **Validated:** full BUCHAR compile harness green (dynamic ==
hardcoded), incl. the 13 new t389–t401 cases; stable preset builds. **Remaining
risk / residuals:** `string` as a conversion source/target; a static-array
constructor used as a free-standing rvalue / function argument (only decl-init and
the dynarray-move path are exercised); element-by-element `array`/`dynarray`
construction is intentionally rejected (use an array literal); numeric-converting
conversions beyond int↔float scalars.
