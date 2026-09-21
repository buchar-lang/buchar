<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Pascalli language completeness — L4 partial: E4-2 (semantic passes)

`include/bucle/compiler/sem/builtin.hpp`: `BuiltinKind::Chr` added.

`src/compiler/sem/helpers.cpp`: `Chr` wired in `builtinKindFromPackage()`.

`src/compiler/sem/ops/sem_ops.cpp`: `Chr` added to kind-name switch; two new ops:

- `impl_sem_declare_enum_values(s, valuesField)` — preorder in `collect_decls` on
  `EnumTypeASTNode`; walks the VALUES sequence; calls `helpers::declareSymbol` with
  `SymbolKind::Constant` and `record=true` (stores in `resolvedSymbol`) for each value
  identifier, registering enum values as bindable constants before `resolve_names` runs.
- `impl_sem_resolve_enum_type_spec(s, valuesField)` — post-order in `resolve_types`;
  collects value names; calls `createEnumType(sem, "enum", valueNames)`; sets
  `resolvedType[EnumTypeASTNode] = enumType`; for each value symbol (looked up via
  `resolvedSymbol[identNode]`): sets `sym->declaredType = enumType` and
  `constValue[identNode] = {Kind::Int, ordinal}`. The `constValue` entry on the
  declaration node is picked up by the E4-0 fallback in `impl_load_symbol_value`.

`pascalli_sem.json` additions:

- `builtinTypes`: `"char"`, `"byte"`, `"shortint"`, `"word"`, `"longword"`.
- `builtins`: `"chr"` → `"Chr"`; `builtinReturnTypes`: `"Chr"` → `"char"`.
- `declarationRoles`: `"enum_value_declaration"`.
- `bind_identifier_uses` `none` list: `match_identifier_role enum_value_declaration`.
- `binaryOperatorTyping`: 11 `"ordinal" × "ordinal"` entries covering arithmetic
  (+, -, *, div, mod → integer) and comparison (=, <>, <, <=, >, >= → boolean).
  These act as a catch-all for all 7 ordinal TypeKinds via the `type_matches_name`
  `"ordinal"` wildcard added in E4-0.
- `collect_decls` pass: `enum_values_collect` rule on `EnumTypeASTNode`.
- `resolve_types` pass: `enum_type_specification` rule on `EnumTypeASTNode`.

Sem artifacts regenerated and submitted. All 48 `expected.sem.txt` goldens
force-updated to include the 5 new builtin type entries in the sem type table dump.

Validated: build clean; `run_sem.py` → OK (48 tests); enum smoke test compiles cleanly.

---
