<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/5-11b Stage 0-1a — Composite cross-module type materialization (function returns)

**Commit:** (pending, 2026-07-12)

First working slice of 5-11b: a module can export, and any importer consume, a **function
whose return type is an arbitrarily-nested container/aggregate composite** (`def make() ->
list[int]`) — the importing `sem::Context` reconstructs an equivalent `Type*` so the call
expression types and lowers correctly. Decisions locked at the gate: DG-5-O = O-C (core
Tier-A builders + per-language walker), DG-5-P = P-A (recursion-ready interning), DG-5-Q =
staged (return types now), DG-5-R = read/borrow, DG-5-T = T-A (retain module ASTs). Full
hardcoded == dynamic parity; no regressions; regen idempotent + dev==stable.

**Stage 0 — infrastructure.**
- **DG-5-T AST retention.** `Context::retainedModuleAsts` (`vector<unique_ptr<BaseASTNode>>`)
  now owns each parsed imported module/unit root; `resolve_module`/`resolve_unit` move the
  root there instead of dropping it, so injected symbols' `declNode` (and, later, 3-3
  `derive` bodies) stay valid. Saved/restored across `interpretSemanticPackage`'s reset
  alongside `types` (rule P2). Also hardens the prior latent dangling-`declNode`.
- **Tier-A composite builders** in `src/compiler/sem/helpers.{hpp,cpp}`: interning
  `ensureListType`/`ensureHashSetType`/`ensureViewType`/`ensureDynArrayType`/
  `ensureStaticArrayType`/`ensureTupleType` (kinds already in the core enum; pure Type
  construction, no language policy). Match json_hooks interning by kind + `params[0]`/shape,
  so a single canonical Type* per shape.

**Stage 1a — BUCHAR walker.** `materialize_type_spec` in `module_resolution_pass.cpp`
recursively lowers a BUCHAR type-spec AST node → `Type*` via the shared builders
(List/Set/View/DynArray/StaticArray/Tuple over scalar and fixed-string leaves; integer
dims read as literals). `inject_export` replaces the four export branches: materialise →
inject; a composite **global** is gated at sem (`is_global_storable`, mirroring 5-1b
`classify`) with an actionable "expose it through a function" message (parity-clean, earlier
than the 5-1b lowering error); a still-unmaterialisable composite (named/record = Stage 2)
keeps the 5-11a diagnostic; scalar/quantity fall back to the scalar resolver.

**Tests.** t316_module_composite_fn_return (module exports `make() -> list[int]`, importer
calls it and prints `l.len` = 4; hardcoded == dynamic). t315 repointed: the `list[int]`
*global* now materialises as a type but is gated at sem for storage — golden is the
storage-focused diagnostic, parity-clean.

**Deferred (recorded in `docs/todo.md` 5-11b):** Stage 1b composite-global *storage* (the
"export variables" headline — 5-1b lowering extension); PASCALLI Stage 1 walker; Stages 2-4
(records need module-level `type` grammar). Discovered pre-existing 5-1b bug (own fix):
module value-globals without *both* explicit `initialization:`/`finalization:` blocks link
to undefined `<mod>_init`/`_final`.
