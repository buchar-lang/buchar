<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Pascalli language completeness — L7 partial: E7-0 (set type infrastructure)

`include/bucle/compiler/sem/type.hpp` — `TypeKind::Set` added between `Subrange` and
`Procedure`. The existing `Type` struct fields cover everything a set type needs:
`elementType` (base ordinal type), `lowBound`/`highBound` (element ordinal range).
No new struct members required.

`include/bucle/compiler/sem/helpers.hpp` — two new declarations:

- **`ensureSetType(sem, elementType, low, high)`:** Finds or creates a `TypeKind::Set`
  type structurally interned on `(elementType*, low, high)`.
- **`setWordCount(setType)`:** Returns `W = ceil((high - low + 1) / 64)`. Safe fallback
  returns 1 for non-Set types. Used by both the semantic layer and lowering.

`src/compiler/sem/helpers.cpp` — both functions implemented after `createSubrangeType`.

`src/compiler/lowering/ops/lower_ops.cpp` — two additions:

- `#include <bucle/compiler/sem/helpers.hpp>` added to the include block.
- **`bir_type` case `TypeKind::Set`:** Returns `typePtr(typeI64())` — the pointer type
  for the word-array slot. (Scalar loads on a Set variable never happen; the slot pointer
  is used directly for GEP and word-level loads, analogous to Array.)
- **`ensure_slot` branch `TypeKind::Set`:** Emits `alloca_array(typeI64(), W)` where
  `W = setWordCount(ty)`. Placed alongside the existing Array branch.

Release build clean; `run_sem.py` → OK (72 tests, no regressions).

---
