<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/5-22/C - Dot-specifier grammar and AST + `.dimensions(n)` positional form

**Commit:** `0ddedc51` (2026-07-27)

**Changes:**
- `languages/buchar/grammar/modules/buchar_expressions.bgsyn` — Extended `<member_call_opt>` with a third branch `'[' <expr_sequence> ']'` that sets `bracket_kind="[]"` and wires `BRACKET_ARGS` on the `MemberExprASTNode`. The `'(' arg_list_body ')'` branch sets `bracket_kind="()"`. Design decision: `()` = positional args, `[]` = association/named args (Wolfram-style).
- `languages/buchar/ast/buchar_ast.json` — Added `bracket_kind` scalar field and `BRACKET_ARGS` child to `MemberExprASTNode`.
- Generated and submitted: 59 files via `bucle gen --language buchar` + `bucle submit --language buchar --what all`.
- `languages/buchar/sem/src/json_hooks.cpp` — Extended `hook_buchar_resolve_member_expr_type` `dimensions` branch: when `ARGS` child is present (`.dimensions(n)` form), resolves to `int` instead of `array<int>[N]`. Plain `.dimensions` (no args) retains the existing pointer-to-array form.
- `languages/buchar/lowering/src/lower_ops.cpp` — Extended `impl_buchar_lower_member_expr` `dimensions` branch: when `ARGS` child is present, lowers the index expression, checks `constValue` for a compile-time integer, and emits `const_i64(dims[k])` directly. Falls back to runtime GEP into a hoisted `i64[N]` array for non-constant indices. Plain `.dimensions` (no args) retains the existing alloca-pointer path.
- `tests/buchar/sem/t63_static_array_len/main.bu` — Migrated all `.dimensions[n]` occurrences to `.dimensions(n)` form.

**Validated:** `python tests/buchar/harness/run_compile.py` — 134/134 pass, dynamic == hardcoded (both stable and dev builds).

---
