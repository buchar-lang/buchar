<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Pascalli language completeness — L2 partial: R2-4

**R2-4 — Lowering**

Six files wired; lowering engine regenerated and submitted.

`src/compiler/lowering/bir_to_llvm.cpp` — `TK::Struct` case changed from
`StructType::create` to `StructType::get` (anonymous, uniqued by structure).
This is necessary for correctness: every call with the same field types returns
the identical LLVM type pointer, so the alloca element type and the `Op::GEPStruct`
source type always agree and the LLVM IR verifier accepts the GEP.

`src/compiler/lowering/ops/lower_ops.cpp`:

- `bir_type()`: new `TypeKind::Record` case builds a BIR `TypeKind::Struct` from the
  sem record's `fieldTypes` vector (recursive — nested records work automatically).
- `impl_load_symbol_value`: `record_base` role added to the skip condition alongside
  `array_base`, preventing a spurious struct load when the record variable identifier
  is evaluated during post-order traversal of a field access expression.
- `ensure_slot()`: no change needed — the existing `else` branch (`alloca_ty(bir_type(C, ty))`)
  already handles records correctly once `bir_type` returns a struct type.
- New `impl_lower_field_access(varField, fieldNameField, roleField)`:
  - Gets base pointer from `C.slots[sym]` (variable) or `C.addr[varNode]` (chained).
  - Linear scan over `recTy->fieldNames` to find the field index.
  - Emits `gep_struct(structBirTy, basePtr, fieldIdx)`.
  - Stores result in `C.addr[&node]` always (for `lower_assign` and chaining).
  - Loads scalar field value into `C.val[&node]` for RHS only; record-typed fields
    expose only the address (for further chaining).

`include/bucle/compiler/lowering/ops/lower_ops.hpp` — declared `impl_lower_field_access`.

`src/compiler/dyn-lower/validator.cpp` — `"lower_field_access"` added to `kExprOpcodes`.

`src/compiler/dyn-lower/interpreter.cpp` — dispatch case for `lower_field_access`.

`src/gen/emit_lower_package.cpp` — emitter case for `lower_field_access`.

`languages/pascalli/lowering/pascalli_lower.json` — `FieldAccessASTNode` hook with
`lower_field_access` opcode added.

Generated and submitted: lowering engine.

Validated: zero-warning release build; `run_sem.py` → OK (40 tests, unchanged);
`bucle compile --emit exe` on a Point record program outputs `42` and `7` correctly
(two independent field assignments and reads).

---
