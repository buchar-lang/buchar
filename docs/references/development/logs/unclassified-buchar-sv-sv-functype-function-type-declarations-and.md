<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR-SV / SV-FUNCTYPE — Function type declarations and first-class function references

**Commit:** (pending)

**Grammar + AST (SV-FUNCTYPE/1):**
- `languages/buchar/grammar/modules/buchar_types.bgsyn` — Added `'def' '(' <def_type_spec_rhs>` alternative in `<type_expr>` and new helper rule `<def_type_spec_rhs>` (handles zero-param and one-or-more-param forms via BGSYN linked-list pattern with RD register). `SequenceItemASTNode` chain for PARAMS.
- `languages/buchar/ast/buchar_ast.json` — Added `DefTypeSpecASTNode` with fields `PARAMS` (child, nullable) and `RETURN_TYPE` (child).
- Generated and submitted: all parser/AST/lexer files (59 files via `bucle submit --what all`).

**Semantics (SV-FUNCTYPE/2):**
- `languages/buchar/sem/buchar_sem.json` — Added `def_type_spec_type` rule (postorder, `break_node_rules`) in `resolve_types` at position [5], before `type_decl_resolve`. Added `validate_typed_call` rule at end of `resolve_types` [37]. `validate_typed_call` fires `hook_buchar_validate_typed_call` on `CallASTNode` after types are fully resolved.
- `languages/buchar/sem/src/json_hooks.cpp` — Added `hook_buchar_resolve_def_type_spec`: walks PARAMS `SequenceItemASTNode` chain, collects resolved param types, calls `ensureRoutineType` to intern a `TypeKind::Function` type, stores in `resolvedType[node]`. Updated `hook_buchar_resolve_dim_type`: extended TypeName scope walk to also return the declared type when `declaredType->kind == TypeKind::Function` (previously only Record). Updated `hook_buchar_propagate_name_type`: added SV4a guard (Function-kind symbol in inferred-type `let` → error) and function-reference compatibility fix (uses `sym->declaredType` for type-compat check instead of `resolvedType[valueNode]` when VALUE is a Function-kind symbol). Updated `hook_buchar_validate_call`: defers Variable/Parameter symbols with null `declaredType` (types not yet resolved at `resolve_builtins` time) instead of pre-emptively reporting "not callable". Added `hook_buchar_validate_typed_call`: fires in `resolve_types`; reports "not callable" for Variable/Parameter callees whose `declaredType` is known and is not Function/Procedure.
- `languages/buchar/sem/include/bucle/langs/buchar/sem/json_hooks.hpp` — Declared `hook_buchar_resolve_def_type_spec` and `hook_buchar_validate_typed_call`.
- Generated and submitted: `languages/buchar/sem/src/passes.cpp` and 5 companion sem files (twice — first submit missed `def_type_spec_type` in passes.cpp; second regeneration after discovering the gap).

**Lowering (SV-FUNCTYPE/3):**
- `languages/buchar/lowering/src/lower_ops.cpp` — `sem_to_bir`: added `TypeKind::Function` branch, returns `typePtr(typeFnV(retTy, paramBirTypes))`. `impl_buchar_lower_identifier`: added guard before Pi/Euler check — intercepts Function-kind symbol in non-callee value position and emits `fn_addr(name, fnPtrTy)` to take the function's address rather than delegating to `impl_load_symbol_value` (which applies the Pascal zero-arg-call idiom).

**Test cases:**
- `tests/buchar/sem/t132_fn_as_value_error/` — `let answ := answer;` (bare fn name, inferred type) → SV4a error: `'answer' is a function and cannot be used as a plain value`.
- `tests/buchar/sem/t135_functype_valid/` — `type FloatFn = def(float) -> float; let f: FloatFn = my_sin; print(f(0.0));` → compiles and runs; output: `0`.

**Validated:** `python tests/buchar/harness/run_compile.py` — all 110 cases pass (dynamic == hardcoded). t130 and t131 ("not callable" error tests) continue to pass unchanged.

---
