<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/5-11b Stage 2 — Named types & records cross-module

**Commit:** (pending, 2026-07-12)

Unlocks user-defined **record types** across a module boundary: a module declares
`type Point = record: x: int = 0; y: int = 0; ::` and exports a `Point` global; importers
reconstruct the `Point` `Type*`, resolve `var p: Point`, read `p.x`/`p.y`, with correct
values (t319: 3/4, both modes). No grammar change was needed — `<top_decl>` already admits
`<type_decl>`; the blocker was purely sem.

**Module-level type decls.** `is_module_level_declaration` (module_resolution_pass.cpp) now
accepts `TypeDeclASTNode`, so `validate_module_structure` permits a record/alias at module
scope.

**Named-type materialisation (DG-5-O = O-C, DG-5-P = P-A).** New `materialize_named_type`
two-phase-materialises each module `type` decl: create the empty `Record` shell, inject it as
a `TypeName` symbol into the unit scope *before* filling fields (so a self-referential field
resolves to the shell), then materialise each field type via `materialize_type_spec`. A
pre-pass over the module decls runs this in declaration order before value/function extraction.
`materialize_type_spec` resolves a non-builtin named type through new `lookup_named_type`, which
reuses the injected `TypeName` symbols as the interning cache (searching the current `us` then
prior unit scopes — imports resolve DFS-first, so cross-module types are present). Aliases
(`type T = <spec>`) forward to the aliased type.

**Importer type-annotation resolution.** BUCHAR resolves a bare type-name annotation via the
dimension path; the local record-type shortcut walked only the owning-scope parent chain. Added
a **unit-scope fallback** (`json_hooks.cpp`) so `var p: Point` finds an *imported* record's
`TypeName` symbol before falling through to "unknown dimension".

**Record global init fix.** The value-composite deferred init now mirrors the local value-decl
path exactly — `lowerExprCallback(valueNode)` *then* `impl_copy_aggregate` (a record construct
exposes an address; without the prior lowering it copied nothing → a zero record), else store
the SSA struct value (tuple literal).

**Tests.** t319_module_record_global (record type + global cross-module; importer field access;
hardcoded == dynamic). Full run_compile.py / run_sem.py / check_regen_idempotence.py green.

**Pre-existing BUCHAR record-lowering gaps (in-file, orthogonal — recorded in `docs/todo.md`):**
record **by-value function return** emits `ret void` (IR-verify failure), and **nested
record-in-record** field access (`o.a.v`) fails in-file. So cross-module record *function
returns* and nested record fields wait on those; record composition still materialises correctly
(a top-level field like `o.n` reads fine).
