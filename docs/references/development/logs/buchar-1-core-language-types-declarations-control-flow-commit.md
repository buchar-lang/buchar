<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/1 - Core language: types, declarations, control flow (commit pending)

**Commit:** `dbbc12e8` (2026-06-17)
**Scope:** `bool`, `int`/`int*`/`uint*`, `float`. `string` deferred. No dimensions,
no symbolic expressions. First BUCHAR programs compile and produce correct output
through both dynamic and hardcoded pipelines.

**Settled decisions:**

- D1: Built-in `print(expr)` (Python-style). D2: `string` deferred to BUCHAR-1b.
- D3: Type names as flat strings. D4: Integer arithmetic promotes to `int` (i64).
- D5: `uses` silently ignored. D6: `tests/buchar/harness/run_compile.py` harness.

**What was built:**

- `languages/buchar/sem/buchar_sem.json` — 5 passes (build_scopes, collect_decls,
  resolve_names, resolve_builtins, resolve_types), builtin types, operator typing
  tables, `print` builtin mapped via `BuiltinKind::Print`.
- `sem/src/json_hooks.cpp` — `hook_buchar_propagate_name_type`,
  `hook_buchar_resolve_def_fn_type`, `hook_buchar_integer_promotion_warn`; all
  registered with `registerSemStateHook` for dynamic path.
- `languages/buchar/lowering/buchar_lower.json` — node hooks for all BUCHAR-1 AST
  nodes (literals, expressions, types, declarations, control flow, statements).
- `lowering/src/context.cpp` — BUCHAR context subclass.
- `lowering/src/lower_ops.cpp/.hpp` — 6 BUCHAR Tier C ops (`buchar_lower_program`,
  `buchar_lower_value_decl`, `buchar_lower_def_fn`, `buchar_lower_return`,
  `buchar_lower_stmt_sequence`, `buchar_lower_seq_item_decl`).
- `lowering/src/dynamic_lowerer.cpp` — `buchar_dynamic_lower` registered; Tier C
  opcodes and dispatcher registered.
- `lowering/src/buchar_runtime.cpp` — `buchar_print_i64/f64/bool` LLVM materializers
  registered via `registerLanguageRuntime("buchar", ...)`.
- `lowering/src/lower_hooks.cpp`, `lowering_engine.cpp` (generated + supplement added
  to `src/gen/emit_lower_package.cpp`).
- `languages/buchar/cmake/buchar_init.cmake` — CMake wiring; replaces the old
  hand-written provider adapter block in `CMakeLists.txt`.
- Interface: `buchar_control_panel.cpp`, `lowering_entrypoint.cpp` — pass aliases,
  lowerer registration.
- `tools/buchar/commands/compile_command.cpp/.hpp` — `buchar compile` subcommand.
- `tests/buchar/sem/t01..t06/` — 6 test cases (hello_int, arithmetic, bool, if,
  while, def_fn) with expected output.
- `tests/buchar/harness/run_compile.py` — hardcoded == dynamic parity harness.

**Infrastructure fixes (core, shared):**

- `src/compiler/sem/builtin.hpp` — `BuiltinKind::Print` added.
- `src/compiler/sem/helpers.cpp` — `builtinKindFromPackage` maps `"Print"`.
- `src/compiler/sem/ops/sem_ops.cpp` — `extract_identifier_like_text` now also
  checks field `"name"` (BUCHAR IdentifierASTNode convention).
- `src/compiler/lowering/ops/lower_ops.cpp` — `collect_sequence_items` falls back
  to VALUE child (BUCHAR ArgItemASTNode); `impl_emit_binary_op` handles `"=="` /
  `"!="` operators; `emit_std_function` handles `BuiltinKind::Print`; `impl_emit_call`
  falls back to `symToFn` name-lookup when resolvedSymbol is absent.
- `src/gen/emit_lower_package.cpp` — BUCHAR Tier C supplement added alongside the
  existing BUBAS supplement; BUCHAR context type and includes emitted.
- `buchar_ast.json` — `IdentifierASTNode` gained `role` field; `DefParamASTNode.name`
  changed from scalar to `NAME: child`.
- Grammar — callee IdentifierASTNode gets `SETA role 'func_callee'`; `<top_decl>`
  accepts `<stmt>` as final alternative (script-style top-level statements).

**Validated:**

- `tests/buchar/harness/run_compile.py` → 6/6 OK (hardcoded and dynamic parity).
- `python tests/harness/python/run_sem.py` → OK (PASCALLI parity, no regressions).
- `python tests/bubas/harness/run_compile.py` → OK (BUBAS, no regressions).

---
