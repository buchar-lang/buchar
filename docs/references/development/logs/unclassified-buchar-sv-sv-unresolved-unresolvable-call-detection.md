<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR-SV / SV-UNRESOLVED — Unresolvable call detection

**Commit:** (pending)

**New `validate_call` rule in `resolve_builtins`:**
- `languages/buchar/sem/buchar_sem.json` — Added `validate_call` rule to `resolve_builtins` (after `bind_builtin_call`); fires `hook_buchar_validate_call` on every `CallASTNode`.
- `languages/buchar/sem/src/json_hooks.cpp` — Added `hook_buchar_validate_call`: skips if `resolvedCall` is set (builtin resolved), callee is Function/Procedure-kind, TypeName-kind (record constructors), or function-typed variable; skips `range` (for-loop pseudo-function handled at lowering level only); emits `"'name' is not callable"` for all remaining cases. Registered in `registerBucharSemExtensions`.
- `languages/buchar/sem/include/bucle/langs/buchar/sem/json_hooks.hpp` — Declared `hook_buchar_validate_call`.
- Generated and submitted: `languages/buchar/sem/src/passes.cpp`.

**New test cases (t130–t131, expected-error):**
- `t130_pi_not_callable` — `var x := sin(pi()/2);` → `'pi' is not callable`.
- `t131_int_not_callable` — `var x: int = 5; var y := x();` → `'x' is not callable`.

**Note:** The type-enriched form `"'x' has type int and is not callable"` is deferred to SV4b because `declaredType` is not yet set at `resolve_builtins` time (`resolve_types` runs after).

**Validated:** `python tests/buchar/harness/run_compile.py` — all 131 cases pass (dynamic == hardcoded).

---
