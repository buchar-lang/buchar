<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR-SV / SV-RESERVED — Reserved builtin name enforcement

**Commit:** (pending)

**New semantic pass — `validate_reserved_names`:**
- `languages/buchar/sem/buchar_sem.json` — Added `validate_reserved_names` pass between `collect_decls` and `resolve_names`; updated `resolve_names.requires` to declare the new dependency. Pass fires a `hook_call` on `ProgramASTNode` root.
- `languages/buchar/sem/src/json_hooks.cpp` — Added `validate_reserved_names_walk` static helper (uses `getField("name",…)` on `IdentifierASTNode` to read the scalar string field, not `getToken().lexeme` which is empty for parsed identifier nodes); added `hook_buchar_validate_reserved_names` public hook that builds `reservedValues`/`reservedFunctions` sets from `s.package.tables["valueBuiltins"]`/`["builtins"]`; updated `check_forward_refs_walk` to accept `reservedValueNames` parameter and suppress forward-ref noise for reserved names; registered the hook in `registerBucharSemExtensions`.
- `languages/buchar/sem/include/bucle/langs/buchar/sem/json_hooks.hpp` — Declared `hook_buchar_validate_reserved_names`.
- `languages/buchar/interface/src/buchar_control_panel.cpp` — Added `registerAstPassAlias("buchar", "validate-reserved-names", "BucharValidateReservedNamesAST")` and inserted `"validate-reserved-names"` between `"collect-decls"` and `"resolve-names"` in `registerDefaultAstPassPlan`.
- Generated and submitted: `languages/buchar/sem/src/passes.cpp`, `out/generated/languages/buchar/sem/src/passes.cpp`.

**Pre-existing test updates** (three tests used `e` as a variable name, now a reserved constant):
- `tests/buchar/sem/t84_assign_pos/main.bu` — renamed `var e` → `var g`.
- `tests/buchar/sem/t87_quantity_assign_pos/main.bu` — renamed `let e` → `let en`.
- `tests/buchar/sem/t116_dim_float_dimensionless_add/main.bu` — renamed `var e` → `var sum`.
- All three goldens regenerated.

**New test cases (t125–t129, expected-error):**
- `t125_reserved_let_e` — `let e: float = 4.2;` → `'e' is a reserved builtin constant`.
- `t126_reserved_var_e` — `var e: float = 4.2;` → `'e' is a reserved builtin constant`.
- `t127_reserved_def_sin` — `def sin(x: float) -> float: return x;.` → `'sin' is a reserved builtin function`.
- `t128_reserved_def_sin_recursive` — self-recursive `sin` redeclaration → same error, no stack overflow.
- `t129_reserved_forward_ref_message` — `var one1 := ln(e); var e: float = 4.2;` → reserved constant error on declaration site; no cascading forward-ref noise.

**Validated:** `python tests/buchar/harness/run_compile.py` — all 129 cases pass (dynamic == hardcoded).

---
