<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR 5-2: static array lowering, flat and nested initializers

**Commit:** pending

Implemented operational static arrays (`array[T, n]`, `array[T, n1, n2, ...]`) in
both hardcoded and dynamic compile paths.

Root cause of the broken alloca: `alloca_array_hoisted` stored the element count
as a `ValueId` referencing a `const_i64` instruction emitted *after* the hoisted
alloca, so the LLVM backend saw `countV = null` and produced a scalar alloca
instead of an array alloca. Fixed by adding `alloca_array_const` to the BIR
builder, which embeds the count in `immI64` and requires no forward reference.
Updated `bir_to_llvm.cpp` to read `immI64` when `ops` is empty.

`impl_load_symbol_value` was treating static array slots as pointer-to-pointer
(loading through the slot) instead of exposing the slot directly as the base
pointer. Fixed with a `StaticArray` case matching the existing `Set` pattern.

`impl_buchar_lower_value_decl` now uses `alloca_array_const` and recursively
flattens `ArrayLiteralASTNode` trees (flat `[a,b,c]` and nested `[[a,b],[c,d]]`)
to row-major order, storing each leaf expression at the corresponding GEP offset.

`impl_buchar_lower_subscript` now reads the `INDICES` `SequenceItemASTNode` chain
and computes the row-major flat offset for multi-dimensional access:
`offset = ((i0 * d1 + i1) * d2 + i2) * ...`

Tests t60–t63 rewritten with initializer syntax and golden files added.

**Validation:** release/stable build passed. `python tests/buchar/harness/run_compile.py`
— 56/56 BUCHAR tests pass including new t60–t63.

---
