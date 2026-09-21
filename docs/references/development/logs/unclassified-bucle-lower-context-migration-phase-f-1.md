<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCLE lower context migration — Phase F-1

* Created `include/bucle/lower/context.hpp` — `bucle::lower::LoweringContext` with all
  generic lowering state: `Module&`, `Builder`, `sem::Context*`, `val`, `addr`, `slots`,
  `currentFn`, `loopStack` (of `LoopContext`), `blockCounter`, `freshLabel`, `resultSlot`,
  `resultType`, `symToFn`, `labelBlocks`, `lowerExprCallback`, `lowerStmtCallback`.
  `LoopContext` also moved here from the Pascalli tree.
* Updated `languages/pascalli/lowering/include/.../context.hpp`:
  `Context` is now a thin extension — `struct Context : public ::bucle::lower::LoweringContext`
  adding only `Hooks hooks` (Pascalli-specific runtime shim handles used by `BirLowererVisitor`).
* Updated `languages/pascalli/lowering/include/.../lower_hook_registry.hpp`:
  `LoweringHookFn` now takes `::bucle::lower::LoweringContext&` instead of Pascalli's `Context&`.
* Updated `languages/pascalli/lowering/src/lower_hooks.cpp`:
  Added `using LC = ::bucle::lower::LoweringContext;`; all 21 hook implementations and
  all static helper functions changed from `Context& C` / `const Context& C` to `LC& C` / `const LC& C`.
* Updated `languages/pascalli/lowering/src/dynamic_lowerer.cpp`:
  `PascalliDynamicLowerer` now holds `LoweringContext&`; `pascalli_dynamic_lower` constructs
  `LoweringContext C(out, &sem)` directly (no longer needs Pascalli's `Context`). Removed
  `#include <bucle/langs/pascalli/lowering/context.hpp>` from the dynamic path.
* `bir_lowerer.cpp` and `context.cpp` — no changes; `BirLowererVisitor` still uses Pascalli's
  `Context` (which inherits `LoweringContext`) and accesses `C.hooks` normally.
* Validated: zero warnings, clean build; `run_sem.py` → OK (23 tests, all modes).

---
