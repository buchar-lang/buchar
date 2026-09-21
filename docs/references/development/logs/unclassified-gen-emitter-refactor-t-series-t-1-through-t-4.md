<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Gen emitter refactor — T-series (T-1 through T-4)

Eliminated dual-maintenance risk between the dynamic lowering interpreter and the
hardcoded/transpiled code generator. Opcode logic now lives in a single source of
truth (shared `impl_*` functions); both execution modes call identical implementations.
Template infrastructure provides compile-time embedding of `.tpl` boilerplate.

**T-1 — Lowering ops sublayer + shared impl functions**

Moved `LoweringContext` and `LoopContext` from `src/compiler/dyn-lower/` to
`include/bucle/compiler/lowering/context.hpp`; backward-compat forwarding header left
in `include/bucle/compiler/dyn-lower/context.hpp`. Created `bucle_lower_ops` CMake
static library (`src/compiler/lowering/ops/`); wired into `bucle_lower` and generated
hardcoded language targets. Implemented all 22 `impl_lower_*` / `impl_emit_*` functions
in `src/compiler/lowering/ops/lower_ops.cpp` (opcode logic extracted verbatim from the
interpreter). Refactored `src/compiler/dyn-lower/interpreter.cpp`: each opcode case
extracts JSON args at runtime then calls the corresponding `impl_*` function. Refactored
`emit_lower_step_body` in `src/gen/emit_lower_package.cpp`: each opcode case now emits a
single-line call to the shared impl function; ~700-line string-building body collapsed to
~25 one-liners.

**T-2 — Template infrastructure + lowering emitter boilerplate extraction**

Created `src/gen/embed_templates.py`: scans `src/gen/templates/`, converts each `.tpl`
file to a `constexpr const char*` constant in namespace `bucle::gen::tpl`, writes
`embedded_templates.hpp` to the CMake binary dir. Added `find_package(Python3)` +
`add_custom_command` + `bucle_gen_templates` custom target in `CMakeLists.txt`; wired
as a build-time dependency of `bucle_cppgen`. Extracted four `.tpl` files:

- `src/gen/templates/lower/engine_static_helpers.tpl` — `collect_post_order_impl`,
  `collect_post_order`, `block_has_terminator`, `node_type_matches`
- `src/gen/templates/lower/engine_class_frame_begin.tpl` — `GeneratedLowerer` class
  opening, constructor, destructor, `lowerExprTree`, `lowerStatement`
- `src/gen/templates/lower/engine_class_frame_end.tpl` — `private:` member, `};`,
  namespace close, `generated_lower_entry` free function
Updated `emit_lower_engine_source` to use the embedded template constants.

**T-3 — Semantic pass ops sublayer + shared impl functions**

Promoted `SemOpState` struct (`{package, sem, currentNode, enclosingScope}`) to
`include/bucle/compiler/sem/ops/sem_op_state.hpp`. Implemented all 23 `impl_sem_*`
functions in `src/compiler/sem/ops/sem_ops.cpp`; file folded directly into `bucle_sem`
(avoids circular dependency — Option Y). Extracted `src/gen/templates/sem/pass_helpers.tpl`
(`nmatch`, `own_scope`, `ident_role_eq`, `collect_children`). Refactored
`src/compiler/sem/interpreter.cpp`: local `ExecState` → `SemOpState`; each opcode calls
the shared `impl_sem_*` function. Refactored `emit_step_body` in
`src/gen/emit_sem_passes.cpp`: each opcode now emits a single-line `impl_sem_*` call.
Generated `passes.cpp` regenerated and promoted for Pascalli.

**T-4 — Opcode conformity enforcement**

`validateLoweringPackage` and `validateSemanticPackage` were already called from the gen
command path and both interpreter execution paths — conformity infrastructure already
existed. Updated `src/compiler/dyn-lower/validator.cpp`: `kExprOpcodes` and `kStmtOpcodes`
pruned from a stale pre-F-series set to exactly match the 22 current lowering opcodes.
Verified: injecting an unknown opcode in Pascalli's lower JSON produces exit code 3 with
a clear diagnostic.

Validated across all phases: zero-warning release build; `run_sem.py` → OK (29 tests).

---
