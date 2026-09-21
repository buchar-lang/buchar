<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/A - `unit` keyword and strict `dim` enforcement

**Commit:** `66408a5a` (2026-06-12)

**Root-cause fix discovered during Phase A:**
`prefix_decl` grammar used `'=' # ';' : { SETA factor #; }` — the `SETA` ran after `';'` was consumed, so the BGSYN `#` register returned `currentLexeme() = ";"` instead of the number literal. All prefixes were silently stored with scale=1.0, making prefix-based dim expressions appear scale-free. Fix: split the action so `SETA factor #` fires immediately when `#` is consumed (`'=' \n # : { POP RA; SETA factor #; PUSH RA } \n ';'`). This is the same rule as `$` timing: capture registers must be used in the action attached to the terminal that matched them.

**Changes:**
- `languages/buchar/grammar/modules/buchar_declarations.bgsyn` — Added `<unit_decl>` rule (creates `UnitDeclASTNode`, sets `name`, sets `DIM_EXPR`); added to `<top_decl>`. Fixed `<prefix_decl>` action timing: moved `SETA factor #` to run immediately after `#` is consumed.
- `languages/buchar/ast/buchar_ast.json` — Added `UnitDeclASTNode` (fields: `name` scalar, `DIM_EXPR` child) in the `buchar_units` node group.
- `languages/buchar/sem/buchar_sem.json` — Added `declare_unit` rule in `collect_decls` for `UnitDeclASTNode`, calling `hook_buchar_declare_unit`.
- `languages/buchar/sem/src/json_hooks.cpp` — Added `hook_buchar_declare_unit` (stores dim vector + scale from `evalDimResult`, no scale restriction). Extended `hook_buchar_declare_dim` with scale-free enforcement: if `abs(dr.scale - 1.0) > 1e-12`, emit error `"'X': 'dim' declarations must be scale-free ... Use 'unit X = ...' for a scaled unit alias."` and return.
- `languages/buchar/sem/include/bucle/langs/buchar/sem/json_hooks.hpp` — Added declaration for `hook_buchar_declare_unit`.
- Generated and submitted: 59 files via `bucle gen --language buchar` + `bucle submit --language buchar --what all`.
- `tests/buchar/sem/t48_prefix_dim/main.bu` — Migrated `dim km/mm/gram` → `unit km/mm/gram`; golden unchanged.
- `tests/buchar/sem/t142_unit_basic/` — New positive test: `unit` declarations with prefix, numeric scale, and compound expressions; all four `using SI:` variables printed correctly.
- `tests/buchar/sem/t143_unit_scale_in_dim_error/` — New expected-error test: `dim hour = 3600 * second` → scale-free violation.
- `tests/buchar/sem/t144_unit_prefix_in_dim_error/` — New expected-error test: `dim km = kilo * meter` and `dim gram = milli * kilogram` → scale-free violations.

**Validated:** `python tests/buchar/harness/run_compile.py` — 131/131 pass, dynamic == hardcoded (both stable and dev builds).

---
