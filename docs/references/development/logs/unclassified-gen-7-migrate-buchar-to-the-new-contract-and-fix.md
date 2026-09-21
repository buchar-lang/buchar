<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# GEN-7 — Migrate BUCHAR to the new contract and fix language bugs (commit pending)

**Scope:** Closed BUCHAR audit defects BU3, BU4, BU6; applied contract migration
(wiring wrapper, cmake); fixed root cause of all BUCHAR type-dispatch bugs; added
documentation and two new test cases. BU5 (let immutability) deferred to BUCHAR-1b.

**What was built:**

- `languages/buchar/lowering/buchar_lower.json` — BU3: fixed `BoolLiteralASTNode` args
  from legacy `fieldName`/`literalValue` to `{"value": {"kind":"scalar_field","name":"text"}}`;
  BU4: added `"PrintF64": "buchar_print_f64"` and `"PrintBool": "buchar_print_bool"` to
  `builtinFns`; added `dynamicLowererFn`/`dispatcherFn` to extensions for registry wiring
- `src/compiler/lowering/ops/lower_ops.cpp` — BU4: `emit_std_function` Print case now
  type-dispatches: `isReal → getFn("PrintF64")`, `isBool → getFn("PrintBool")`,
  else `getFn("Print")`
- `src/compiler/sem/helpers.cpp` — root cause fix: `builtin_type_kind` lacked mappings
  for BUCHAR short names; added `"bool"→Boolean`, `"float"→Real`, `"int"/"int8"/"int16"/
  "int32"/"int64"→Integer`, `"uint*"→Longword`; fixes type dispatch for all BUCHAR
  numeric/bool expressions in both dynamic and hardcoded pipelines
- `languages/buchar/interface/src/provider_adapter.cpp` — BU6: removed duplicate no-op
  AST-to-BIR stub registrar and `BucharControlPanelRegistrar`
- `languages/buchar/lowering/src/dynamic_lowerer.cpp` — removed `static` from dispatcher
  and DynamicLowerFn; removed `BucharLowerRegistrar` (wiring moved to generated wrapper)
- `languages/buchar/manifest.json` — cmake to `generatedSources`; `lowering_registry.
  generated.cpp` to `generatedSources`; `cmake` + `lower-registry` artifacts added
- `bucle gen init + submit lower-registry/cmake` → `lowering_registry.generated.cpp`
  and `cmake/buchar_init.cmake` promoted
- `bucle gen lower + submit lowering` → updated `package.cpp` / `lowering_engine.cpp`
- `tests/buchar/sem/t07_bool_literal/` — tests `true`/`false` literals; expected:
  `"true\nfalse\n"` via `buchar_print_bool`
- `tests/buchar/sem/t08_float_print/` — tests float print; expected: `"3.14\n1.5\n"`
  via `buchar_print_f64` with `%g` format
- `docs/languages/buchar/readme.md` — BUCHAR language documentation (overview, type
  table, test instructions, known limitations)
- `docs/todo.md` — BUCHAR-1b task added for BU5 (let immutability)

**Validated:**

- All 8 BUCHAR test cases pass (dynamic and hardcoded parity)
- `run_sem.py` OK; BUBAS compile harness OK
- `buchar_print_bool` called correctly for bool args; `buchar_print_f64` for float args
- Idempotence script shows pre-commit diffs only (same files in cycle 1 and cycle 2 —
  no new changes introduced by the second gen+submit)

**Remaining risk / deferred:**

- BU5 (let immutability) deferred to BUCHAR-1b; `let` bindings are currently mutable
  at runtime despite the `isMutable=false` default
- BU2 (unhooked nodes warning): `BasedimDeclASTNode`, `DimDeclASTNode`,
  `LetSymbolicDeclASTNode`, `ForASTNode`, `UnsafeASTNode` still silently vanish from
  BIR (empty steps were rejected by the lowering validator; a proper `warn_unimplemented`
  Tier C op is deferred to BUCHAR-2/3)

---
