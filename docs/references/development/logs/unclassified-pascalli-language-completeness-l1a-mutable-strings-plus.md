<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Pascalli language completeness — L1a: mutable strings + Insert/Delete

String representation changed from bare `i8*` to heap-allocated `PascalString { i64 len, i64 cap, i8* data }`.
`Insert` and `Delete` builtins added. Assignment uses copy-on-assign (free old + deep copy); string variable
slots and string-returning function result slots are null-initialised so the first free is null-safe. Scope-exit
cleanup is deferred to L1b (ARC). All existing string tests pass; three new golden tests added.

**`include/bucle/compiler/sem/builtin.hpp`** — `BuiltinKind::Insert` and `BuiltinKind::Delete` added.

**`src/compiler/sem/helpers.cpp`** — `builtinKindFromPackage`: "Insert"/"Delete" mappings added.

**`src/compiler/backend/runtime/llvm_runtime.cpp`** — four old static-buffer string functions replaced with
eleven new `pascal_string_*` heap-string functions. `write_cstr` updated to load `data` from the struct.
`getPascalStringStructTy` helper added (early in file; shared by all string functions). Internal functions
`pascal_string_alloc` and `pascal_string_copy` use lazy declaration (self-declared only when a caller is in
the module) to avoid polluting non-string programs' IR.

**`src/compiler/lowering/ops/lower_ops.cpp`** — five changes:

- `impl_emit_const_cstr`: emits `pascal_string_from_literal(global_cstr, len)` instead of bare `const_cstr`.
- `ensure_slot`: String-typed variable slots are `alloca`-ed and null-initialised.
- Result slot for string-returning functions null-initialised (prevents crash on first assignment inside function).
- `emit_std_function`: Length/Concat/Copy/Pos renamed to new function names; Insert/Delete cases added.
- `impl_lower_assign`: String LHS intercept — frees old value, deep-copies new via `pascal_string_copy_heap`.
- `impl_emit_binary_op`: String `=` / `<>` now use `pascal_string_eq` (content comparison, not pointer comparison).
- `impl_lower_call_stmt`: Insert/Delete detected by both `resolvedCall.builtin` and name-based fallback.

**`languages/pascalli/sem/pascalli_sem.json`** — `"insert": "Insert"`, `"delete": "Delete"` added to `builtins` table.

**`languages/pascalli/sem/src/package.cpp`** — same entries added to the compiled-in package (hardcoded path).

**`tests/pascalli/sem/string_insert_basic/`** — golden: Insert at mid-string and at end.

**`tests/pascalli/sem/string_delete_basic/`** — golden: Delete from mid-string and at end.

**`tests/pascalli/sem/string_mutation_chain/`** — golden: Delete then Insert then Delete chain.

All existing goldens force-refreshed (IR changes from new string representation). `run_sem.py` → OK.

---
