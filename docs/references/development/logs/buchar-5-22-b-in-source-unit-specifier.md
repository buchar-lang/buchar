<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/5-22/B - `in` source unit specifier

**Commit:** `44c8c975` (2026-07-25)

**Changes:**
- `languages/buchar/ast/buchar_ast.json` — Added optional `SOURCE_UNIT` child to `VarValueDeclASTNode` and `LetValueDeclASTNode`.
- `languages/buchar/grammar/modules/buchar_declarations.bgsyn` — Added `<source_unit_opt>` rule (two alternatives: `'in' <dim_expr>` and `empty`; both normalize the stack by wiring TYPE+VALUE+optional SOURCE_UNIT and leaving just the decl node). Changed `<var_type_init_opt>` first alternative to `'=' <expr> <source_unit_opt> ';' : { }`. Changed typed `let` path in `<let_decl_fork>` to `<type_expr> '=' <expr> <source_unit_opt> ';' : { }`.
- `include/bucle/compiler/sem/context.hpp` — Added `sourceUnitScales: unordered_map<const BaseASTNode*, double>` to `sem::Context` (BUCHAR-PU-B side-table; key = decl node, value = src_scale / decl_scale).
- `languages/buchar/sem/src/json_hooks.cpp` — Added `hook_buchar_apply_source_unit`: validates SOURCE_UNIT dimension compatibility with declared PhysicalQuantity type; records factor in `sourceUnitScales`. Handles base dims (no `dimScales` entry) by defaulting to scale 1.0.
- `languages/buchar/sem/include/bucle/langs/buchar/sem/json_hooks.hpp` — Added declaration for `hook_buchar_apply_source_unit`.
- `languages/buchar/sem/buchar_sem.json` — Added `hook_buchar_apply_source_unit` step to both `let_value_decl_type` and `var_value_decl_type` rules (runs after `hook_buchar_propagate_name_type`).
- `languages/buchar/lowering/src/lower_ops.cpp` — Added `sourceUnitScale` field to `DeferredGlobalInit`. In `lower_global_value`: reads scale from `sourceUnitScales`, applies to folded constant or stores in deferred struct. In `emit_deferred_inits`: emits `mul_f64(val, const_f64(scale))` when scale ≠ 1.0. In `impl_buchar_lower_value_decl`: applies `mul_f64` scale factor from `sourceUnitScales` to local variable value before store.
- Generated and submitted: 59 files via `bucle gen --language buchar` + `bucle submit --language buchar --what all`.
- `tests/buchar/sem/t145_in_unit_basic/` — New positive test: `var d: kilometer = 5000.0 in meter`, `var m: gram = 0.5 in kilogram`, `var energy: joule = 1.0 in electronvolt`.
- `tests/buchar/sem/t146_in_unit_incompatible/` — New expected-error test: `var bad: joule = 1.0 in meter` → dimension mismatch error.
- `tests/buchar/sem/t147_in_unit_multi/` — New positive test: three declarations with `in` (var, let, var); exercises centimeter, electronvolt, kilometer source units.

**Validated:** `python tests/buchar/harness/run_compile.py` — 134/134 pass, dynamic == hardcoded (both stable and dev builds).

---
