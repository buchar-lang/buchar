<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/1a - Strings: ARC-managed, Python model (commit pending)

**Commit:** `ef016d5f` (2026-06-02)
**Scope:** `string` type; string literals; `+` concatenation; `==`/`!=` comparison;
`len` builtin; polymorphic `print` for strings; ARC-managed object lifetime via
`BucharString { i64 len, i64 cap, i8* data }`. Dynamic == hardcoded parity verified
across 4 new test cases (t10–t13).

**Key implementation decisions:**

- A1: Own `BucharString` struct in `buchar_runtime.cpp`, independent of PASCALLI.
- B1: `Print` BuiltinKind; `emit_std_function` dispatches to `"PrintString"` key when
  argument TypeKind is String.

**Shared ops extended (backward-compatible):**

- `impl_emit_binary_op`: new `stringConcatFn` parameter; extended string eq to handle
  `==`/`!=` (BUCHAR style) in addition to `=`/`<>` (PASCALLI style); `nTy` fallback
  for string detection when `lTy` is null.
- `emit_std_function(Print)`: new `isStr` branch → `"PrintString"` key with `ptr` argBirTy.

**Infrastructure finding — pre-built packages:**
Both the sem (`languages/buchar/sem/src/package.cpp`, `passes.cpp`) and the lowering
(`languages/buchar/lowering/src/package.cpp`) are pre-built generated packages compiled
into the binary. JSON file edits are not picked up by the dynamic pipeline until
`bucle gen --language buchar` and `bucle submit --language buchar --what sem/lowering`
are run and the project is rebuilt.

**Bug fixed: `impl_buchar_lower_stmt_sequence`:**
Changed from `lowerStmtCallback(stmt)` to `lower_item(C, stmt)` so that
expression-statements (e.g. `print(1)` inside `if`/`while` bodies) route to
`lowerExprCallback` correctly instead of being silently dropped.

**Files changed:**

- `include/bucle/compiler/lowering/ops/lower_ops.hpp` — `stringConcatFn` param, updated comment
- `src/compiler/lowering/ops/lower_ops.cpp` — string concat/eq extension; `Print` string dispatch
- `src/compiler/dyn-lower/interpreter.cpp` — pass `stringConcatFn` in `emit_binary_op` call
- `src/gen/emit_lower_package.cpp` — same for generated hardcoded engine
- `languages/buchar/sem/buchar_sem.json` — `"string"` type, string operators, `"len"` builtin
- `languages/buchar/lowering/src/buchar_runtime.cpp` — `BucharString` struct + all helpers
- `languages/buchar/lowering/src/lower_ops.cpp` — `sem_to_bir` for string; `is_expr_node`; stmt fix
- `languages/buchar/lowering/buchar_lower.json` — `StringLiteralASTNode` hook; concat/eq/print wiring
- `languages/buchar/lowering/src/lowering_engine.cpp` — regenerated (via `bucle gen/submit`)
- `languages/buchar/lowering/src/package.cpp` — regenerated (via `bucle gen/submit`)
- `languages/buchar/sem/src/passes.cpp`, `package.cpp` — regenerated (via `bucle gen/submit`)
- `languages/pascalli/lowering/src/lowering_engine.cpp` — updated to 7-arg `impl_emit_binary_op`
- `languages/buchar/lowering/src/lowering_engine.cpp` — updated to 7-arg + `exec_StringLiteralASTNode`
- `tests/buchar/sem/t10_string_literal/`, `t11_string_concat/`, `t12_string_comparison/`,
  `t13_string_len/` — 4 new test cases with goldens
- `docs/todo.md`, `docs/visions.md` — A1/B1 decisions recorded; A3 vision note added

**Validated:** `python tests/buchar/harness/run_compile.py` — 12/12 OK (8 existing + 4 new).
Dynamic == hardcoded parity confirmed for all string cases.

---
