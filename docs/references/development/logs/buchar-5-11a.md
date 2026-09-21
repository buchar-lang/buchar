<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/5-11a - Cross-module non-scalar export diagnostic

**Commit:** `f8e7a5c2` (2026-07-12)

The scalar-only cross-context type-resolution gap (`resolve_external_type` handles only a
simple named scalar; every composite export got `declaredType == nullptr/Error` and fell through
to codegen as silent memory-level type confusion) is now closed on the *safe* side. Per the 5-11
decision gate, **Option C** was chosen: diagnose the limitation now, defer full composite `Type*`
materialization to a separately-gated **5-11b**. When a module/unit exports a `var`/`let`/`def`
(return type) whose type spec is genuinely composite, `ModuleResolutionPass` emits a semantic
error and skips injecting that one symbol; scalar exports in the same module still resolve. Both
pipelines produce the identical diagnostic because the pass runs in both (P1) — no new op, no
generation change.

**Composite classification (the trap avoided).** "Non-scalar" is a node-type allowlist plus a
resolved-kind check, *not* "resolve returned null" — because `string[N]` fixed-strings and
dimensioned scalar `quantity` also fail the scalar-name lookup yet must keep crossing boundaries
(t234 exports `string[16]` globals). BUCHAR flags `Array`/`StaticArray`/`DynArray`/`List`/`Set`/
`Tuple`/`View`/`QuantityArray` type-spec nodes, plus any `PrimitiveTypeASTNode` whose name is a
non-builtin (record/enum/alias → `Error`-kind). PASCALLI flags `ArrayTypeSpecification`/
`RecordTypeSpecification`/`SetTypeSpec`/`PointerType` nodes plus non-builtin named specs. Enum/
subrange ordinals and fixed-strings are intentionally *not* flagged.

**Files.** `languages/buchar/sem/src/module_resolution_pass.cpp` and
`languages/pascalli/sem/src/module_resolution_pass.cpp` — added `is_composite_type_spec` +
`diagnose_nonscalar_export`, threaded the module/unit name into `extract_decls_from_seq`.
Message: *"only scalar globals and scalar-returning functions can be imported"*. Tests: BUCHAR
`t315_module_nonscalar_export_error` (`list[int]` module global; hardcoded==dynamic golden,
scalar `scale` still imports); PASCALLI `uses_nonscalar_export_error` (`array[1..3] of Integer`
interface var; `harness.skip` convention, verified manually in both modes). Full `run_compile.py`,
`run_sem.py`, and `check_regen_idempotence.py` green; no golden churn.
