<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUBAS BIR-6 — String operations (ARC-managed) — complete

**Commit:** pre-commit

**What was built:**

ARC-managed string variables and all string runtime functions for BUBAS.
String type is `BubasString = { i64 len, i8* data }` (16-byte payload). Memory model:
`arc_release(old); store(new)` on assignment; fresh allocations have rc=1.

String type detection uses a `"kind"` field added to `StringTypeASTNode` (returns `"string"`)
and `NumericTypeASTNode` (returns `"numeric"`), enabling the generic `lower_ops.cpp` layer
to distinguish identifier types without including BUBAS AST headers or using RTTI.

ARC body-filler ordering in `materializeBuiltinRuntime` fixed: BUBAS string functions
(which declare `bucle_arc_alloc`/`bucle_arc_register_type`) must run BEFORE the ARC
body-fillers; previously the ARC fillers ran first and found nothing to fill.

Functions materialized: `bubas_string_from_cstr`, `bubas_string_concat`, `bubas_chr`,
`bubas_str_fn`, `bubas_code`, `bubas_val`, `bubas_string_cmp`, `bubas_string_alloc`,
`bubas_strings_init`, `bubas_string_arc_destructor`. `bubas_print_string` updated to
extract `data` field (field 1) from `BubasString*` via struct GEP.

P3 compliance: 6 new opcodes in all three definition sites simultaneously.

**Files changed (canonical):**

- `include/bucle/compiler/lowering/context.hpp` — `strSlots`, `isStr` fields
- `src/compiler/backend/runtime/llvm_runtime.cpp` — 10 new materializers + ordering fix
- `src/compiler/lowering/ops/lower_ops.hpp` / `.cpp` — 6 new `impl_lower_bubas_*` functions; fix `impl_lower_basic_print`
- `src/compiler/dyn-lower/validator.cpp` — 6 new op names (P3)
- `src/compiler/dyn-lower/interpreter.cpp` — 6 new dispatch cases (P3)
- `src/gen/emit_lower_package.cpp` — 6 new emit cases (P3)
- `languages/bubas/ast/src/bubas_values.cpp` — `"kind"` field on `StringTypeASTNode` / `NumericTypeASTNode`
- `languages/bubas/lowering/include/.../context.hpp` — 7 `ensure_*` hook declarations
- `languages/bubas/lowering/src/context.cpp` — 7 hook implementations
- `languages/bubas/lowering/include/.../bir_lowerer.hpp` — `visit(StringUnaryFunctionASTNode)` + `ensureStrVarSlot`
- `languages/bubas/lowering/src/bir_lowerer.cpp` — string visitors + `ensureStrVarSlot`
- `languages/bubas/lowering/src/package.cpp` — 6 updated/new nodeHook mappings
- `tests/bubas/programs/t09_string_ops.skip` + `t12_string_var.skip` — removed
- `tests/bubas/compile_golden/t09_string_ops.txt` + `t12_string_var.txt` — added

**Validated:**

- release build clean (all targets)
- `run_compile.py` t01–t12 OK both pipelines (t08 no golden — pre-existing)
- `run_sem.py` (PASCALLI) all OK — ARC ordering change didn't regress PASCALLI

**Remaining risk:**

- Self-assignment (`a$ = a$`) incurs spurious arc_release; deferred to BIR-8.
- Temporaries (string literals used for print only) leak at rc=1 on exit; deferred to BIR-8.
- String slices (`t13/t14/t15`) still `.skip` — deferred to separate BIR-6b or BIR-7.

---
