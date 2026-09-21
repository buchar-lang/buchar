<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# PASCALLI/5-11c G4b — cross-unit enum + set materialisation (+ dynamic-pipeline retention fix)

**Commit:** (pending, 2026-07-13)

Third slice of the PASCALLI parity closeout. An imported enum
(`type TColor = (Red, Green, Blue)`) and a set-of-enum (`type TColorSet = set of TColor`)
now cross a `uses` boundary and *work end-to-end* in both pipelines: `c := Green` reads 1,
`c := Blue` reads 2, `s := [Red, Blue]` builds correctly, and `Red in s` / `Green in s`
resolve to 1 / 0 (test `uses_enum_set`). The slice was deferred precisely because a naive
materialisation miscompiled in the dynamic pipeline (enum value → 0; set literal →
missing-terminator IR-verify failure); the root cause turned out to be a latent core
dynamic-pipeline defect, now fixed.

**1 — Materialisation (PASCALLI walker, `module_resolution_pass.cpp`).**
`materialize_type_spec` gains two arms mirroring the in-file ops:
- `EnumTypeASTNode` → `helpers::createEnumType` **and** inject each value name as a
  cross-unit ordinal `Constant` symbol (declaredType = the enum, `constValue` = the
  ordinal keyed on the value's decl node) — mirroring the in-file pair
  `impl_sem_declare_enum_values` + `impl_sem_resolve_enum_type_spec`. The value decl nodes
  stay alive via `retainedModuleAsts`, and the core `impl_load_symbol_value` already
  resolves an enum-value use through `symbol->declNode → constValue[declNode]` (its enum
  fallback), so no lowering change is needed. Set literals `[Red, Blue]` resolve on top
  (their element type comes from the first element's injected enum symbol).
- `SetTypeSpecASTNode` → materialise the element type + `helpers::ensureSetType` over its
  ordinal bounds (mirror `impl_sem_resolve_set_type_spec`).

**2 — Dynamic-pipeline retention fix (core `src/compiler/sem/execution.cpp` — the real
blocker).** `run_dynamic_pipeline` runs the module-resolution bridge in a **separate**
`sem::Context` (`pre`) and hand-copies selected fields into `result.sem`. It never
transferred `retainedModuleAsts` **or** `constValue`, so when `pre` was destroyed at the
end of that block the imported unit ASTs were freed (dangling `declNode` — **DG-5-T
retention was silently defeated in dynamic mode**) and the bridge-stamped enum ordinals
were lost. That is why a cross-unit enum read 0, and a set literal — unable to resolve its
elements — left a block without a terminator (IR-verify failure), in the **dynamic
pipeline only** (a hardcoded-only miscompile; the hardcoded path has no such context hop).
Fix: `std::move` both `pre.retainedModuleAsts` and `pre.constValue` into `result.sem`. This
also hardens DG-5-T retention for every language (BUCHAR included), not just enums.

**3 — P2 save/restore (core `src/compiler/sem/interpreter.cpp`).**
`interpretSemanticPackage`’s `sem = {}` reset now also saves/restores `constValue`, so the
bridge-stamped ordinals survive the reset (rule **P2**, the same treatment
`retainedModuleAsts`/`types` already get). Fixes (2) and (3) are needed together: (2) gets
the data into `result.sem`; (3) keeps it across the interpreter's reset.

**Sem-only golden shift.** `uses_basic` (`mylib` declares `type TMode = (Fast, Slow)`) now
materialises that imported enum — `t0: kind=Enum`, `Fast`/`Slow` `Constant`s, `TMode`
`TypeName` — so `expected.sem.txt` changed. Its `expected.bir`/`expected.ll`/`expected.stdout.txt`
are byte-identical (main never uses `TMode`), and the dynamic and hardcoded sems changed
identically (parity preserved).

**Files changed:** `languages/pascalli/sem/src/module_resolution_pass.cpp` (enum + set arms;
`#include value.hpp`; deferral note replaced), `src/compiler/sem/execution.cpp` (transfer
`retainedModuleAsts` + `constValue` from the bridge context), `src/compiler/sem/interpreter.cpp`
(P2 save/restore of `constValue`). **Regenerated:** no (all hand-written core/sem source,
runs in both pipelines). **Tests:** new `uses_enum_set`; `uses_basic` sem golden regenerated.
**Validated:** `run_sem.py` (both modes green), `run_compile.py` (BUCHAR, both modes — core
changes do not regress BUCHAR), `check_regen_idempotence.py` (dev==stable, no churn), dev
**and** stable release builds. **Remaining risk:** the DG-5-T dynamic-retention fix now keeps
imported unit ASTs alive for the whole `result.sem` lifetime in dynamic mode (previously
freed early); this is strictly more correct and validated across both harnesses, but it is a
broadened lifetime for every language's dynamic compile. G4d/L9c (cross-unit var storage)
remains.
