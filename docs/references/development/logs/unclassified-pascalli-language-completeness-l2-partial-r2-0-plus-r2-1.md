<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Pascalli language completeness — L2 partial: R2-0 + R2-1

**R2-0 — BIR struct body + `Op::GEPStruct`**

`TypeKind::Struct` in `bir_to_llvm.cpp` previously created an opaque LLVM struct with no
body and no GEP support. `Op::GEP` (single-index array GEP) cannot represent struct field
access, which requires a two-index `{i32 0, i32 fieldIdx}` form.

- `include/bucle/compiler/bir/instruction.hpp`: added `Op::GEPStruct` to the `Op` enum.
- `include/bucle/compiler/bir/builder.hpp`: declared `typeStruct(name, fieldTypes)` and
  `gep_struct(structTy, ptr, fieldIdx)`.
- `src/compiler/bir/builder.cpp`: `typeStruct` builds `TypeKind::Struct` with `name` and
  `params = fieldTypes`. `gep_struct` emits `Op::GEPStruct` with `I.ty = structTy`
  (the struct type, used by lowering for `CreateInBoundsGEP`) and `I.immI64 = fieldIdx`.
- `src/compiler/lowering/bir_to_llvm.cpp`: `TK::Struct` branch in `lowerType` now sets
  the struct body from `T->params` via `StructType::create(ctx, fieldTys, name)`.
  `Op::GEPStruct` handler emits `CreateInBoundsGEP(structTy, ptr, {i32 0, i32 fieldIdx})`.
- `src/compiler/bir/printer.cpp`: added `Op::GEPStruct → "gep.struct"` to `opName()`.

**R2-1 — `TypeKind::Record` in sem (BUCLE infrastructure)**

- `include/bucle/compiler/sem/type.hpp`: added `TypeKind::Record` to `TypeKind`; added
  `fieldNames: vector<string>` and `fieldTypes: vector<const Type*>` to `sem::Type`.
- `include/bucle/compiler/sem/helpers.hpp` + `src/compiler/sem/helpers.cpp`:
  added `createRecordType(sem, typeName, fieldNames, fieldTypes)`,
  `getRecordFieldType(type, fieldName)`, and `getRecordFieldIndex(type, fieldName)`.
  Field lookup is a linear scan over `fieldNames` (correct for typical Pascal record sizes).

Validated: zero-warning release build; `run_sem.py` → OK (40 tests, unchanged).

---
