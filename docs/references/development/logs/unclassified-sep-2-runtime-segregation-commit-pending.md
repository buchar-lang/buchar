<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# SEP-2 — Runtime Segregation (commit pending)

**Goal:** Move all PASCALLI and BUBAS runtime-definer functions out of
`llvm_runtime.cpp` into language-owned files. `materializeBuiltinRuntime`
becomes a dispatcher that calls language-registered callbacks. Core runtime
shrinks by ~1 170 LOC.

**What was built:**

- `include/bucle/compiler/backend/runtime/llvm_runtime.hpp`: Added `#include
  <functional>`, `#include <string>`, and `registerLanguageRuntime` declaration.
- `include/bucle/compiler/backend/runtime/llvm_runtime_helpers.hpp` *(new)*:
  Shared `inline` CRT helpers (`getOrCreatePrintf`, `getOrCreateScanf`,
  `getOrCreateCString`, `cStringPtr`, `getOrCreateStrFn`, `getOrCreateMalloc`,
  `getOrCreateFree`, `getOrCreateMemcpy`, `getOrCreateMemmove`,
  `getOrCreateRealloc`, `getOrCreateF64Fn`) and shared ARC struct/function
  accessors (`getBucleArcHeaderStructTy`, `getBucleArcTypeDescStructTy`,
  `getOrCreateBucleArcAlloc`, `getOrCreateBucleArcRetain`,
  `getOrCreateBucleArcRelease`, `getOrCreateBucleArcRegisterType`).
- `src/compiler/backend/runtime/llvm_runtime.cpp`: Fully rewritten (~400 LOC,
  down from 1 635). Retains generic write helpers (`write_i64/f64/bool/char/newline`),
  read helpers (`read_line/i64/f64`), ARC definers (`bucle_arc_*`), and the
  `LangRuntimeMap` registry (lazy-init pointer + mutex pattern). New
  `materializeBuiltinRuntime` order: generic → language callbacks → ARC. Removed
  all `getPascalStringStructTy`, `definePascal*`, `defineWriteCStr*`,
  `getBubasStringStructTy`, `defineBubas*` functions.
- `languages/pascalli/lowering/src/pascalli_runtime.cpp` *(new)*: All 21
  PASCALLI body-fillers (`definePascalAbs*/Sqrt/Trunc/Round/OrdBool`,
  `defineWriteCStr*`, `definePascalString*`, `definePascalSetFillRange*`) plus
  local helpers (`getPascalStringStructTy`, `getOrCreatePascalString*`).
  Registered via `registerLanguageRuntime("pascalli", …)` at static-init time.
- `languages/bubas/lowering/src/bubas_runtime.cpp` *(new)*: All 23 BUBAS
  body-fillers (`defineBubasPrint*`, `defineBubasPow*`, `defineBubasString*`,
  `defineBubasChr/StrFn/Code/Val/StringCmp`, `defineBubasInput*`,
  `defineBubasReadString*`, `defineBubasSgn/Rnd/RngInit/Error*`) plus local
  helpers (`getBubasStringStructTy`, `getOrCreateBubasString*`, `snprintf`,
  `atof`, `strcmp` getters). Registered via `registerLanguageRuntime("bubas", …)`.
- `languages/pascalli/cmake/pascalli_init.cmake`: Added `pascalli_runtime.cpp`
  to `_PASCALLI_LOWER_SRCS`.
- `languages/bubas/cmake/bubas_init.cmake`: Added `bubas_runtime.cpp` to
  `_BUBAS_LOWER_SRCS`.

**Note:** `write_cstr` IR function name was kept as-is (rename to
`write_pascal_string` deferred to SEP-3b to avoid golden `.ll` churn).

**Parity impact:** None — `materializeBuiltinRuntime` produces identical LLVM IR
in both pipelines; only the internal dispatch chain changed. Global variable
ordering in `.ll` output changed slightly (`.str.nl` now appears before
`.fmt.cstr`); all PASCALLI golden files updated with `update_golden_sem.py
--force`.

**Validated:**

- Release build clean (`cmake --build out/build/clang-release-win -- -j 1`)
- `python tests/harness/python/run_sem.py` → OK (all PASCALLI parity cases)
- `python tests/bubas/harness/run_compile.py` → OK (all 15 BUBAS compile cases)

---
