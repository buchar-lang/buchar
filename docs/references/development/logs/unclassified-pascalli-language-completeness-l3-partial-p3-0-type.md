<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Pascalli language completeness — L3 partial: P3-0 (type + BIR infrastructure)

`sem::TypeKind::Pointer` added to the enum (after `Record`, before `Procedure`);
`Type::pointeeType` field added to `sem::Type`.

`sem::helpers`: `createPointerType(sem, pointeeType)` and `getPointeeType(type)` implemented
using the existing `sem.createType(...)` pattern. `sem::printer` updated with the `"Pointer"` case.

BIR layer: `Op::PtrNull`, `Op::New`, `Op::Dispose` added to the `Op` enum.
`Builder` gains `ptr_null(ptrTy)`, `new_heap(pointeeTy)`, `dispose_heap(ptrVal)`.
`printer.cpp` maps the three opcodes to `"ptr.null"`, `"new"`, `"dispose"`.

`bir_to_llvm.cpp`: three new opcode handlers —
- `Op::PtrNull` → `ConstantPointerNull::get(cast<PointerType>(lowerType(I.ty)))`
- `Op::New` → get-or-insert `malloc(i64) -> ptr`; size via `M.getDataLayout().getTypeAllocSize`; `CreateCall`
- `Op::Dispose` → get-or-insert `free(ptr) -> void`; `CreateCall`

`lower_ops.cpp` `bir_type()`: `TypeKind::Pointer` case added, returns `C.B.typePtr(bir_type(C, ty->pointeeType))`.

Note: `bir::TypeKind::Ptr`, `Builder::typePtr`, and `lowerType(TK::Ptr)` were already present — no changes needed there.

Validated: `cmake --build` clean (34 targets rebuilt), `run_sem.py` → OK (44 tests, no regressions).

---
