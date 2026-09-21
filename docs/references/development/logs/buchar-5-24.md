<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/5-24 - declaration-driven construction for ARC-collection globals and locals

**Commit:** `32f238cc` (2026-08-13)

A module-level `var` of an ARC-collection type declared without an initializer was
never constructed: `<module>_init` came out empty, the global stayed null, and the
first use dereferenced it.

```buchar
module ustore;
var g: list[int];                 # no initializer
def touch() -> int:
    g.append(5);
    return g.len;
::
```

```buchar
import ustore;
print(touch());                   # was: segmentation fault. Now: 1
```

**The measured blast radius was larger than the phase recorded, in two directions.**
The specification said `list`, `set` and `dynarray` crash while `string` survives
"because its helpers tolerate a null payload". `string` does not survive: `print(s)`,
`len(s)` and `s + "x"` on a never-assigned string all segfault. And it is not a
global-only defect — a plain local `var s: string;` read before assignment crashes
identically, at program top level and inside a `def`. `string` was the one class-1
kind with **no** default-construction arm anywhere, while `list`/`set`/`dynarray`
locals had one all along. That reframed DG-5-AC from a consistency question with a
golden cost into a second live segfault, and it was resolved by constructing an
empty ARC string at both the global and the local declaration.

**The fix is one construction site per kind, not a fifth copy of the dispatch.**
`emit_class1_default_value` dispatches over the ARC-pointer kinds and delegates to
the same allocator each kind's local declaration path already called
(`emit_list_default_alloc`, `emit_set_default_alloc`, `construct_dynarray_value`,
`emit_sparse_default_alloc`). "A global constructs like a local" now holds because
there is one allocator per kind with two callers, rather than two sites written to
match. 5-8a's narrow `sparseSemTy` arm — which jumped the early return for the two
sparse kinds only — is subsumed and deleted.

**`DeferredGlobalInit` lost four parallel discriminators.** It carried
`fixedSemTy`, `aggregateSemTy`, `dynArraySemTy` and `sparseSemTy`, each a
`const sem::Type*` non-null only for its own class, each selecting one construction
arm. All four were derivable from the resolved type plus the storage class
`storage_class()` had already computed, and keeping them in step by hand is exactly
what let an initializer-less class-1 global fall past every arm. The struct now
carries `semTy` + `storageClass`, and `emit_init` dispatches on that pair.

**The declaration's type node is now carried onto the deferred struct**, which is
the plumbing 5-20's first item specifies: a global's extent `DIMS` expressions can
only be lowered inside `<module>_init`, where the values they name are visible. The
mechanism is in place and used by the sparse and dynarray default-construction
arms. It does **not** close that 5-20 item — a runtime-extent dynarray global is
still declined earlier, by `materialize_type_spec` in the export path, with
*"has a parameter or return type that cannot yet cross a module boundary"*. 5-20
keeps the sem admission and its test.

**Two adjacent defects in the same arm, both approved into scope.**

- *A sparse global's initializer was silently dropped.* The sparse arm fired ahead
  of the initializer path, so `var k: sparsearray[float,3,3] = other;` default-
  constructed and discarded the initializer. It now clones, exactly as the local
  sparse declaration does. This is currently **unobservable** at module scope —
  nothing can be populated before module init runs, so both the old default and
  the new clone are empty — which is why it is recorded here rather than pinned by
  a test.
- *A program's initializer-less top level was held back from promotion.* The guard
  existed because the global path could lower a stated initializer and nothing
  else, so a `def` reading `var l: list[int];` got the borrowed-descriptor
  diagnostic — which named a cause it did not have. Promotion no longer needs the
  guard from either end: class-1 globals default-construct, and a program lowers
  each declaration in place anyway (promotion primes the slot and
  `impl_buchar_lower_value_decl` writes program-lifetime storage with the same
  per-type rules it applies to a frame local). This widens promotion to *every*
  storage class, so an initializer-less scalar, fixed string or record at a
  program's top level also becomes program-lifetime storage; the full suite
  confirmed no golden moved.

**One value-semantics defect fell out of routing class-1 initializers through the
local path's copy-in.** A module global initialized from another global aliased it:
`var b: list[int] = a;` shared one buffer, so appending to `b` was visible through
`a` (`3 + 4` read as `4 + 4`) and `<module>_final` released the same pointer twice.
It now deep-copies per DG-5-N, through the same `copyin_arc_decl_value` the local
declaration uses — borrowed sources copy, owned rvalues move.

## Files changed

- `languages/buchar/lowering/src/lower_ops.cpp` — `DeferredGlobalInit` collapsed to
  `semTy` + `storageClass` + `typeNode`; new `class1_init_value` and
  `emit_class1_default_value`/`emit_empty_arc_string`; `emit_init`/
  `emit_all_releases`/`lower_value` reworked; local ARC-string declaration
  default-constructs; program top-level promotion widened; `emit_list_default_alloc`
  / `emit_set_default_alloc` forward declarations moved to ops scope.
- `docs/todo.md`, `docs/references/phases/buchar-5-20.md`,
  `docs/languages/buchar/design_visions_and_plans.md` (DG-5-AC);
  `docs/references/phases/buchar-5-24.md` deleted.
- Tests: `t630`–`t635` (new). No existing golden changed.

## Generated files regenerated

- None required. `lower_ops.cpp` is handwritten and carries no
  `generated_files.json` record; `languages/buchar/cmake/buchar_init.cmake`
  compiles it from `${BUCLE_LANG_DIR}` in **both** Dev and Stable, so no
  `bucle gen`/`submit` cycle applies to this change.
- `docs/references/development/phase_index.md`.

## Validated

- `cmake --build --preset "build-clang-cl-release-(buchar/dev)"`: clean.
- `cmake --build --preset "build-clang-cl-release-(buchar/stable)"`: clean.
- BUCHAR compile **parity** (dynamic == hardcoded): **616 passed, 0 failed**,
  including the six new cases. BUCHAR frontend parity 2/2.
- PASCALLI compile parity 99/99; BUBAS compile 15/15, frontend 15/15 — run as
  insurance although the change is confined to BUCHAR lowering.
- `test.py idempotence --language buchar`: idempotent, Dev/Stable equivalent
  across all 66 indexed files.

## Remaining risk

- **An untaken-branch or pre-declaration slot still reads null.** Declaration-point
  construction cannot reach a slot whose declaration has not executed; the 5-22
  hoisted null-init keeps that case release-safe, as before. Reading such a slot is
  not expressible for a local, but this is the residue of the string fix, not a
  closed hole.
- **Runtime-extent module globals remain declined at sem** (5-20). The lowering
  plumbing they need is now in place and exercised by compile-time extents only.
- **The sparse-initializer clone is untested**, being unobservable at module scope
  today (see above). It will become observable when a module can populate a sparse
  global before init completes.
- **Program top-level promotion now covers every storage class.** No golden moved,
  but the change is broader than the crash it unblocks: an initializer-less
  top-level declaration that used to be a frame local in `main` is now a BIR global.
- **An empty ARC string costs one allocation per uninitialised declaration**, where
  a null cost none. Unmeasured; the alternative was a segfault on read.
