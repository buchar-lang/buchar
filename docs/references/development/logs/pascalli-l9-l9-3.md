<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# PASCALLI/L9/L9-3 - `ModuleResolutionPass`: DFS resolution, parse, symbol injection

**Commit:** `4235023e` (2026-05-18)
**New files:**

- `languages/pascalli/sem/include/bucle/langs/pascalli/sem/module_resolution_pass.hpp` — declares `ModuleResolutionPass : public ASTPass`.
- `languages/pascalli/sem/src/module_resolution_pass.cpp` — implements DFS unit resolution: file discovery (sibling directory), parse via `ProviderRegistry::make("pascalli")`, recursive sub-unit resolution (cycle detection via `inProgress` set, dedup via `resolved` set), top-level decl extraction (Procedure/Function/Var/Const/TypeAlias), `ScopeKind::Unit` scope creation and injection into `sem.unitScopes`. Factory registered via `ModuleResolutionPass::registerFactory()`.

**Files changed:**

- `languages/pascalli/cmake/pascalli_init.cmake` — `module_resolution_pass.cpp` added to `_PASCALLI_SEM_SRCS`.
- `languages/pascalli/interface/src/pascalli_control_panel.cpp` — includes `module_resolution_pass.hpp`; calls `ModuleResolutionPass::registerFactory()`; adds alias `resolve-uses → PascalliModuleResolutionAST`; default pass plan updated to `{ resolve-uses, build-scopes, collect-decls, resolve-names, resolve-builtins, resolve-types }`.

**Generated files regenerated:** No.

**Validated:**

- Clean build.
- `pascalli compile main.pas` (main uses MyUnit which declares `Greet`) → no undefined-symbol error; `main.ll` emitted.
- `uses NoSuchUnit` → `error: unit not found: NoSuchUnit` (exit 5).
- Circular `a uses b, b uses a` → `error: circular dependency: b` (exit 5, no crash).
- `run_sem.py` → OK.

**Remaining risk:** Lowering of `isExternal=true` symbols (L9-4) not yet done — `main.ll` will contain the LLVM IR but the external function declaration may not be correct until L9-4 is implemented.

---
