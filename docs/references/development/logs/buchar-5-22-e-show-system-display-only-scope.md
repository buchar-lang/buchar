<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/5-22/E - `show SYSTEM:` display-only scope

**Commit:** `25c18289` (2026-07-27)

**Changes:**
- `include/bucle/compiler/sem/scope.hpp` — Added `Show` to `ScopeKind` enum.
- `src/compiler/sem/interpreter.cpp` — Added `"Show"` case to `parse_scope_kind`.
- `src/gen/emit_sem_passes.cpp` — Extended `emit_scope_kind` to map `"Unit"`, `"Using"`, `"Rebase"`, `"Show"` (previously these fell through to `ScopeKind::Block`, silently breaking any hardcoded sem check that walked the scope chain for those kinds).
- `languages/buchar/grammar/modules/buchar_statements.bgsyn` — Added `<show_stmt>` rule (mirrors `<rebase_stmt>` but creates `ShowDeclASTNode`); wired into `<stmt>`.
- `languages/buchar/ast/buchar_ast.json` — Added `ShowDeclASTNode` (scalar `target_name`, child `BODY`).
- `languages/buchar/sem/buchar_sem.json` — `show_scope` rule (scoping band): creates `ScopeKind::Show` scope. `declare_show_block` rule (collect_decls band): calls `hook_buchar_declare_show`. `show_block_assign_check` and `show_block_aug_assign_check` rules (resolve_types band, `control: "continue"`): call `hook_buchar_validate_no_pq_assign_in_show`.
- `languages/buchar/sem/include/bucle/langs/buchar/sem/json_hooks.hpp` — Declared `hook_buchar_declare_show` and `hook_buchar_validate_no_pq_assign_in_show`.
- `languages/buchar/sem/src/json_hooks.cpp` — Implemented `hook_buchar_declare_show` (validates `using` block is active, target system exists, conversion rules exist); `hook_buchar_validate_no_pq_assign_in_show` (walks scope chain for `ScopeKind::Show`, then checks TARGET type; errors if PQ assignment inside `show`). Both registered in `hook_buchar_register`.
- `languages/buchar/lowering/buchar_lower.json` — Added `buchar_lower_show` to `tierCOpcodes` and added `ShowDeclASTNode` node mapping.
- `languages/buchar/lowering/include/bucle/langs/buchar/lowering/lower_ops.hpp` — Declared `impl_buchar_lower_show`.
- `languages/buchar/lowering/src/lower_ops.cpp` — Implemented `impl_buchar_lower_show`: identical to `impl_buchar_lower_rebase` but WITHOUT back-conversion on exit. Shadow slots created with converted values; display `unitNameOverrides` set; BODY lowered; on exit original slots restored and overrides cleared. Stored values are unchanged.
- `languages/buchar/lowering/src/dynamic_lowerer.cpp` — Added `buchar_lower_show` dispatch case.
- `src/gen/emit_lower_package.cpp` — Added `buchar_lower_show` emitter case.
- Generated and submitted: 59 files via `bucle gen --language buchar` + `bucle submit --language buchar --what all`.
- `tests/buchar/sem/t155_show_basic/` — Positive test: `show CGS:` inside `using SI:`; mass 5 kg → 5000 gram, dist 3 m → 300 cm inside show; unchanged outside.
- `tests/buchar/sem/t156_show_nested_using/` — Positive test: single-quantity `show` + surrounding print verifying no mutation.
- `tests/buchar/sem/t157_show_no_rules_error/` — Expected-error: `show CGS:` without `rules SI -> CGS:` present → "show: no conversion rules defined for 'SI' → 'CGS'".
- `tests/buchar/sem/t158_show_assign_error/` — Expected-error: `mass = 7000.;` inside `show` block → "assignment to a physical quantity inside a 'show' block is not allowed".

**Key design decisions:**
- Implementation chosen: Option B (shadow slots without back-conversion), reusing the `rebase` machinery. Shadow slots hold the converted values so `write`/`print` dispatch picks up the correct display value and unit name. On exit, original slots are restored without writing back — mutations inside `show` are silently discarded at the alloca level (and blocked by the sem error for PQ targets).
- `emit_scope_kind` fix: the generator function mapping `scopeKind` strings in sem JSON to C++ enum values was incomplete. `Using`, `Rebase`, and `Show` all fell through to `ScopeKind::Block` in the hardcoded generated sem passes, so any sem hook walking the scope chain for those kinds would never find its target in hardcoded mode. Fixed by adding all missing cases. The dynamic sem interpreter already handled them via `parse_scope_kind`.

**Validated:** 141/141 harness cases pass (dev and stable binaries, dynamic == hardcoded).

---
