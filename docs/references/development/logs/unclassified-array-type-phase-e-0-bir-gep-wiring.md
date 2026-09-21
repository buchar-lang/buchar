<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Array type — Phase E-0: BIR GEP wiring

Added `Builder::typeArray`, `Builder::alloca_array`, and `Builder::gep` to the
BIR builder; implemented `Op::GEP` lowering and counted-alloca extension in
`bir_to_llvm.cpp`. GEP uses Strategy B (flat element pointer + single index),
matching the approach chosen for the array lowering interpreter in E-3.

Changed:

- `include/bucle/bir/builder.hpp` — declared `typeArray`, `alloca_array`, `gep`
- `src/bir/builder.cpp` — implemented all three; `typeArray` stores count in
  `bits`, element type in `params[0]`; `alloca_array` encodes count as `I.ops[0]`
  on an `Op::Alloca` instruction; `gep` emits `Op::GEP` with `I.ty = ptr(elemTy)`
- `src/lowering/bir_to_llvm.cpp` — `Op::Alloca` handler extended: non-empty
  `I.ops[0]` is used as the count argument to `CreateAlloca`; new `Op::GEP`
  handler calls `CreateInBoundsGEP(elemTy, ptr, {idx})`

Generated files regenerated: no.
Validated: zero-warning release build (14/14); `run_sem.py` → OK (28 tests).

---
