<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/5-22/D - Dot-specifier semantic resolution and lowering

**Commit:** `1722445e` (2026-07-27)

**Changes:**
- `languages/buchar/grammar/modules/buchar_expressions.bgsyn` — Refactored `<postfix_suffix>` member-access alternative from `'.' $` (single alternative) to `'.' <member_access_tail>`. Added new `<member_access_tail>` rule with four LL(1)-distinct alternatives: `$` (identifier member names), `'dim'`, `'unit'`, `'view'` (BUCHAR reserved keywords used as PU-D dot-specifiers). The keyword alternatives use `SETB member_name 'dim'` / `'unit'` / `'view'` literal assignment since there is no `$` terminal in those alternatives.
- `include/bucle/compiler/sem/context.hpp` — Added three new fields to `sem::Context`: `dimVecKeyToDimName` (map from `dimStr(vec)` key to dimension name), `dimCanonicalUnit` (canonical unit per dimension name), `dotSpecifierUnits` (unit name for `.mag[U]`/`.view[U]` per `MemberExprASTNode*`).
- `languages/buchar/sem/src/json_hooks.cpp` — Added `dimStrDisplay` helper (space-separated dimension string, no wrapper, exponent 1 omitted). Extended `hook_buchar_declare_basedim` to populate `dimVecKeyToDimName` and `dimCanonicalUnit`. Extended `hook_buchar_declare_dim` to capture `canonRhsName` before override, improved error message for named-unit scale violation, and populate `dimVecKeyToDimName` / `dimCanonicalUnit`. Added full `PhysicalQuantity` branch in `hook_buchar_resolve_member_expr_type`: `.dim`/`.unit`/`.baseunit` store `ConstValue::Kind::String` in `sem.constValue[node]`; `.basemag` resolves to `float`; `.mag[U]` and `.view[U]` validate bracket args, look up unit scale from `dimScales`, check dim compatibility, store unit name in `dotSpecifierUnits`.
- `languages/buchar/lowering/src/lower_ops.cpp` — Added `PhysicalQuantity` branch in `impl_buchar_lower_member_expr`: string specifiers (`.dim`/`.unit`/`.baseunit`) call `buchar_string_from_literal` with the pre-computed string from `sem.constValue`; `.basemag` emits `objVal * typeScale` (using `arrTy->scale` to convert declared-type units to base units); `.mag[U]` emits `objVal * (typeScale / uScale)`; `.view[U]` calls `buchar_format_quantity(scaledVal, unitNameCstr)`.
- `languages/buchar/lowering/src/buchar_runtime.cpp` — Added `defineBucharFormatQuantityBodyIfNeeded`: `buchar_format_quantity(f64 val, ptr unit_cstr) -> ptr` uses `snprintf("%g [%s]", val, unit)` into a 128-byte stack buffer, returns `buchar_string_from_literal(bufPtr, strlen(bufPtr))`. Registered in `materializeBucharRuntime`.
- Generated and submitted: 59 files via `bucle gen --language buchar` + `bucle submit --language buchar --what all`.
- `tests/buchar/sem/t148_dot_specifier_strings/` — New positive test: `dim`/`unit`/`baseunit`/`basemag` specifiers on `energy` and `electronvolt` typed quantities. Variable `en: energy` (not `e`, which is reserved for Euler's number).
- `tests/buchar/sem/t149_dot_specifier_mag_view/` — New positive test: all six specifiers on a `kilometer`-typed quantity; exercises scale correction (`typeScale=1000`), mag[km]=3, mag[m]=3000, view[km]="3 [kilometer]", view[m]="3000 [meter]".
- `tests/buchar/sem/t150_dim_scale_unit_error/` — New expected-error test: `dim length = kilometer;` → error because kilometer has non-unit scale; improved diagnostic names the offending unit and suggests `unit` instead.

**Key design decisions:**
- `<member_access_tail>` factored rule: shared `'.'` prefix is in `<postfix_suffix>`; dispatching on the NEXT token is deferred to `<member_access_tail>` so that all four alternatives (identifier, `dim`, `unit`, `view`) start with distinct tokens (LL(1)-compatible). Putting four `'.'`-prefixed alternatives directly in `<postfix_suffix>` would violate LL(1).
- Scale formula: stored f64 = declared value (not pre-multiplied). `physical_val = stored * arrTy->scale`. `mag[U] = stored * (typeScale / uScale)`.
- Dim lookup: `dimVecKeyToDimName` uses `dimStr(vec)` as the map key (avoids needing `operator<` on `Rational`). First-wins for dim-declared types; `unit`-declared types fall back to the dim-vector key lookup.

**Validated:** `python tests/buchar/harness/run_compile.py` — 137/137 pass (134 prior + t148/t149/t150), dynamic == hardcoded, both dev and stable builds.

---
