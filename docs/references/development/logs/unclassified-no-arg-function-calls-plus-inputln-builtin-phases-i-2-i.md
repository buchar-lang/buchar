<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# No-arg function calls + `inputln` builtin — Phases I-2, I-3, I-4

**I-2 (semantic):** `set_type_and_category_from_symbol` now extracts
`params.front()` (return type) for Function symbols instead of using the
function type itself. `s := greet` resolves `greet` to its return type.
Changed: `src/sem/interpreter.cpp`, `emit_sem_passes.cpp`.

**I-3 (lowering):** `load_symbol_value` uses `symToFn[sym] == currentFn`
to distinguish "write own result slot" (inside the function body) from
"call a different no-arg function" (from outside). Role guard prevents
emitting a spurious zero-arg call for `func_callee` positions.
Changed: `src/lower/interpreter.cpp`, `emit_lower_package.cpp`.

**I-4 (`inputln` builtin):** `BuiltinKind::InputLn` added. Two new sem
opcodes — `bind_builtin_identifier` (marks bare `inputln` with
`resolvedCall.builtin`) and `set_type_from_builtin_call_table` (maps
builtin kind → return type via JSON table). Guard added to
`identifier_type_from_symbol` (`none:[if_bound(resolvedCall)]`) to
prevent the existing rule from overwriting the builtin type with `error`.
`load_symbol_value` extended with `inputFns` map for the lowering.
`read_line()` synthesized in `src/runtime/llvm_runtime.cpp` via `fgets`.
JSON changes: `pascalli_sem.json` (two new tables, two new rules),
`pascalli_lower.json` (`inputFns` on `IdentifierASTNode`).

Five new tests: `proc_noarg_empty_parens`, `proc_noarg_two_calls`,
`func_noarg_returns_string`, `func_noarg_returns_integer`,
`func_noarg_chained` (all pass; chained case validates the `isCurrentFn`
distinction across function boundaries).

Generated and submitted: `passes.cpp` (sem), `lowering_engine.cpp` (lower).
Validated: zero-warning build; `run_sem.py` → OK (28 tests).
`02_how_do_you_do.pas` generates: `call ptr @read_line()` → store → load
→ `call @write_cstr`.
