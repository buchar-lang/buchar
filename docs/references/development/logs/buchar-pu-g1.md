<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/PU-G1 - Abstract dimension names + dim-only type annotation enforcement

**Commit:** `94da7a74` (2026-06-15)

**Changes:**

- `include/bucle/compiler/sem/context.hpp` — Added `std::unordered_set<std::string> dimDeclaredNames` field to `sem::Context`. Tracks names declared with the `dim` keyword only; used as the discriminant for the new type-annotation enforcement check.

- `languages/buchar/sem/src/json_hooks.cpp` — `hook_buchar_declare_dim` now inserts the dim name into `sem.dimDeclaredNames`. New hook `hook_buchar_validate_typed_decl_type_is_dim` checks that any TYPE child of `VarValueDeclASTNode`, `LetValueDeclASTNode`, or `GroupedValueDeclASTNode` is a `dim`-declared name; emits an error if a `unit` name or raw `basedim` name is used as a type annotation. Compound-expression types bypass the check (guard: name not found as standalone key in `dimVectors`).

- `languages/buchar/sem/include/bucle/langs/buchar/sem/json_hooks.hpp` — Declaration for `hook_buchar_validate_typed_decl_type_is_dim` added.

- `languages/buchar/sem/buchar_sem.json` — `"dimDeclaredNames"` added to `preserveContextFields`. `hook_buchar_validate_typed_decl_type_is_dim` registered in the `resolve_types` band on `VarValueDeclASTNode`, `LetValueDeclASTNode`, and `GroupedValueDeclASTNode` (fires after `hook_buchar_propagate_name_type` so the type is already resolved).

- `src/compiler/sem/execution.cpp` — Added `result.sem.dimDeclaredNames = std::move(pre.dimDeclaredNames);` to the bridge-pass transfer block (P1/P2 parity rule).

- `src/compiler/sem/interpreter.cpp` — Added `dimDeclaredNames` to the P2 save/restore block around `interpretSemanticPackage`'s `sem = {}` reset.

- `src/compiler/lowering/ops/lower_ops.cpp` — Two print sites (multi-arg noeol path and legacy single-arg path) now perform a `dimCanonicalUnit` lookup after resolving `unitName` from the argument type. This maps abstract dim names (e.g. `"force"`) to their canonical concrete unit names (e.g. `"newton"`) so `print(f)` where `f: force` displays `10 [newton]` rather than `10 [force]`.

- `languages/buchar/stdlib/SIUnits.bu` — Full restructure. All 18 previously `dim`-declared derived quantities changed to `unit` declarations in cascade dependency order (newton → pascal → joule → watt → coulomb → volt → farad → ohm → henry → tesla → weber → hertz → lumen → lux → becquerel → gray → sievert → katal). Added 7 abstract `dim` declarations for SI base quantities (`length`, `mass`, `time`, `current`, `temperature`, `amount`, `luminosity`) and 18 abstract `dim` declarations for derived quantities (`force`, `pressure`, `energy`, `power`, `charge`, `voltage`, `capacitance`, `resistance`, `inductance`, `magnetic_flux_density`, `magnetic_flux`, `frequency`, `luminous_flux`, `illuminance`, `radioactivity`, `absorbed_dose`, `dose_equivalent`, `catalytic_activity`).

- **~40 test source files updated** — All tests with physical quantity type annotations revised to use abstract `dim` names (`mass`, `length`, `force`, etc.) instead of raw `basedim` or `unit` names. Tests with local dim declarations changed from `dim newton = ...;` to `unit newton = ...; dim force = newton;` pattern.

- **~20 test golden files updated** — Stdout goldens revised where SI-base stored values differ from previously scaled values; error goldens revised for new type-name references, line/column shifts caused by added `dim` declarations.

**Validated:** `cmake --build --preset "build-clang-cl-release-(buchar/dev)"` succeeded; `python tests/harness/python/run_sem.py` reported OK (all 150 test cases, dynamic == hardcoded).

**Remaining risk:** Stable preset (`clang-cl-release (buchar/stable)`) not validated in this session; `run_compile.py` not run. Validate both before submission.

---
