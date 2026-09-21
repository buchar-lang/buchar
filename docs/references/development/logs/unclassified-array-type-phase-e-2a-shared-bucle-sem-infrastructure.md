<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Array type — Phase E-2a: Shared BUCLE sem infrastructure: TypeKind::Array

Added `TypeKind::Array` to the semantic type enum and array-specific fields to `sem::Type`.

Changed:

- `include/bucle/sem/type.hpp` — added `Array` to `TypeKind` enum; added `lowBound`,
  `highBound` (`long long`), and `elementType` (`const Type*`) to `struct Type`
- `include/bucle/sem/helpers.hpp` — declared `createArrayType(sem, elemTy, low, high)`
  and `getArrayElementType(arrayType)`
- `src/sem/helpers.cpp` — implemented both; `createArrayType` calls `sem.createType(Array)`
  and sets the three array fields; `getArrayElementType` returns `nullptr` for non-arrays

Generated files regenerated: no.
Validated: zero-warning release build; `run_sem.py` → OK (28 tests).

---
