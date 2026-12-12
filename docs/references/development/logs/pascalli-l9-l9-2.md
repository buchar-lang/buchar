<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# PASCALLI/L9/L9-2 - BUCLE semantic model: `ScopeKind::Unit`, `Context.unitScopes`, `bindIdentifier`

**Commit:** `80b437ec` (2026-05-18)
**Files changed:**

- `include/bucle/compiler/sem/scope.hpp` — `Unit` added to `ScopeKind` enum (between `Global` and `Routine`).
- `include/bucle/compiler/sem/context.hpp` — `sourceFilePath` (string) and `unitScopes` (`vector<const Scope*>`) added to `Context`.
- `include/bucle/compiler/sem/execution.hpp` — `sourceFilePath` added to `SemanticExecutionOptions`.
- `src/compiler/sem/execution.cpp` — hardcoded path: `pm.semanticContext().sourceFilePath = options.sourceFilePath` before `runOnAST`; dynamic path: `result.sem.sourceFilePath = options.sourceFilePath` before `interpretSemanticPackage`.
- `src/compiler/sem/helpers.cpp` — `bindIdentifier`: after `lookupSymbol` returns `nullptr`, scans `sem.unitScopes` using the file-local `canonical_name` helper.
- `src/cli/cmd/compile_engine.cpp` — `semOpt.sourceFilePath = baseInputPath` set in `run_pipeline_on_ast` before `runSemanticPipeline`.

**Generated files regenerated:** No.

**Validated:** Clean build; `run_sem.py` → OK.

**Remaining risk:** `unitScopes` is always empty until L9-3 populates it — `bindIdentifier` extension is inert but correct.

---
