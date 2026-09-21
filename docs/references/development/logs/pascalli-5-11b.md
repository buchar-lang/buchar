<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# PASCALLI/5-11b — Cross-unit type materialization parity (walker + named types, Stages 1-2)

**Commit:** (pending, 2026-07-12)

Brings PASCALLI to cross-language parity with BUCHAR's 5-11b Stages 1-2: a record type
declared in a unit's `interface` `type` section now crosses a `uses` boundary and the
importer can declare a variable of it and access its fields (test `uses_record`: `TPoint`
→ `p.x`/`p.y` = 3/4, both modes).

**Walker + named types** (`languages/pascalli/sem/src/module_resolution_pass.cpp`, mirroring
BUCHAR): `lookup_named_type` (injected TypeName symbols as the cache, across `us` + prior unit
scopes); `materialize_type_spec` (named `TypeSpecificationItem`, `PointerType`, inline record);
`materialize_named_type` (two-phase records — register the empty shell as a TypeName symbol,
then fill fields, DG-5-P — plus aliases), driven by a pre-pass over the interface's
`TypeAliasDeclarationBlock`s; function-return types materialise (records/named types), a
still-unmaterialisable composite (array/set) keeps the 5-11a diagnostic. Unit `var` composite
exports stay diagnosed (cross-unit var storage is L9c, not done).

**Two supporting fixes:**
- **Core unit-scope fallback.** `impl_sem_set_type_from_scalar_field`
  (`src/compiler/sem/ops/sem_ops.cpp`) resolved a user type name only via the enclosing-scope
  parent chain; added a search of `sem.unitScopes` (mirroring `bindIdentifier`) so an *imported*
  record/alias TypeName symbol resolves. Generic and LA-clean; BUCHAR uses the dimension path
  for type annotations, so it is unaffected.
- **Pervasive PASCALLI case-sensitivity bug (pre-existing, fixed).** `sem.identifiersCaseSensitive`
  is populated as post-pass metadata, so at the module-resolution bridge it still held the `true`
  default: imported symbols were injected case-preserved while resolve-time lookups canonicalise
  with the package policy (`false`), so **every uppercase cross-unit import — function, var, and
  type — silently failed to resolve.** `ModuleResolutionPass::run` now pins the policy to `false`
  before injecting. The `uses_basic` / `uses_transitive` goldens had captured the broken behaviour
  (`Greet` never printed 'hello from mylib', `AProc` never ran) and were **regenerated** to the
  correct output (both-mode-consistent).

**Tests.** New `uses_record` (cross-unit record type). Regenerated `uses_basic` (now prints the
`Greet` body and a resolved `RunCount` 0→1) and `uses_transitive` (now prints `AProc`'s `A`).
Full run_sem.py, run_compile.py, check_regen_idempotence.py green.

**Deferred for PASCALLI (todo.md):** array/set/enum/subrange materialisation; cross-unit var
storage (L9c); the BUCHAR record-lowering gaps (by-value return, nested record access) likely
apply.
