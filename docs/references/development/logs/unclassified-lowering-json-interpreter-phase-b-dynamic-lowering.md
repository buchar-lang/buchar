<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Lowering JSON interpreter — Phase B (dynamic lowering parity)

* Added `bucle_lower` BUCLE-level library (`src/lower/`):
  * `package.hpp/cpp` — `LoweringPackage` model + JSON loader
  * `validator.hpp/cpp` — opcode/mode/hook-declaration validation
  * `execution.hpp/cpp` — `runLoweringPipeline` dispatch (Dynamic/Hardcoded);
    `registerDynamicLowerer` registry mirroring `registerAstToBirLowerer`
* Added traversal callbacks to `lowering::Context` (`lowerExprCallback`,
  `lowerStmtCallback`) — set by the dynamic interpreter; `nullptr` in the
  hardcoded path.
* Added Pascalli-level lowering infrastructure:
  * `lower_hook_registry.hpp` — `LoweringHookFn` type + register/find API
  * `lower_hooks.cpp` — 21 C++ escape hook implementations mirroring
    `BirLowererVisitor::visit()` bodies, using callbacks for child traversal;
    `register_pascalli_lowering_hooks()` registration function
  * `dynamic_lowerer.cpp` — `PascalliDynamicLowerer` interpreter; dispatches
    expr hooks (post-order) and stmt hooks (pre-order, with LabelEntryPoint
    terminator-guard bypass); registered via `registerDynamicLowerer`
* Extended `compile_engine.cpp`:
  * resolves `lower.main` from manifest alongside `sem.main`
  * `run_pipeline_on_ast` calls `runLoweringPipeline` (replaces direct
    `lowerASTtoBIR` call); Dynamic mode uses JSON interpreter, Hardcoded mode
    falls through to existing hardcoded path
* Wired `register_pascalli_lowering_hooks()` into `pascalli_control_panel.cpp`.
* `bir_lowerer.cpp` left untouched — remains the Stable reference.
* CMakeLists.txt: added `bucle_lower` target; added `lower_hooks.cpp` and
  `dynamic_lowerer.cpp` to Pascalli provider adapter.
* Validated: zero warnings, clean build; `run_sem.py` → OK (23 tests, both
  dynamic and hardcoded modes identical output).
