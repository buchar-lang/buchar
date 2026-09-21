<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUBAS BIR-5 — Arrays (DIM + subscript access) — complete

**Commit:** pre-commit

**What was built:**

Row-major numeric arrays for BUBAS: `DIM a(n)` and `DIM b(m,n)`, `LET a(i) = v`,
`PRINT a(i)`, and arithmetic on array elements. Both hardcoded and dynamic pipelines.

Design:

- Arrays are stored as flat f64 `alloca_array` in the entry block; base pointer in
  `LoweringContext::arraySlots[name]`; compile-time dim sizes in `::arrayDims[name]`.
  Both maps live on the shared `LoweringContext` so the dynamic path inherits them.
- 1-based BUBAS indexing is mapped to 0-based flat offset:
  `flat = Σ_k (i_k − 1) * stride_k` where strides are products of trailing dim sizes.
- `fptosi` BIR builder op added (`Op::Cast`, i64 dest) to convert f64 indices to i64
  for GEP.  `Op::Cast` handler added to `bir_to_llvm.cpp` (`FPToSI` / `SIToFP`).
- `visit(IdentifierASTNode)` skips scalar-slot creation when the name is in `arraySlots`
  (ARRAY_VAR is a name reference, not a scalar load).

P3 rule compliance — two new ops in all three definition sites:

- `lower_bubas_dim` (stmt): `validator.cpp`, `interpreter.cpp`, `emit_lower_package.cpp`
- `lower_bubas_array_access` (expr): same three files

**Files changed (canonical):**
- `include/bucle/compiler/lowering/context.hpp` — `arraySlots`, `arrayDims` fields
- `include/bucle/compiler/bir/builder.hpp` + `src/compiler/bir/builder.cpp` — `fptosi`
- `src/compiler/lowering/bir_to_llvm.cpp` — `Op::Cast` handler
- `src/compiler/dyn-lower/validator.cpp` — two new op names
- `src/compiler/dyn-lower/interpreter.cpp` — two new op implementations
- `src/compiler/lowering/ops/lower_ops.hpp` / `.cpp` — `impl_lower_bubas_dim`, `impl_lower_bubas_array_access`
- `src/gen/emit_lower_package.cpp` — two new emit cases
- `languages/bubas/lowering/src/bir_lowerer.cpp` — `visit(DimStatement)`, `visit(ArrayAccess)`, skip-array guard in `visit(Identifier)`
- `languages/bubas/lowering/include/.../bir_lowerer.hpp` — two new override declarations
- `languages/bubas/lowering/src/package.cpp` — two new hooks
- `tests/bubas/programs/t11_numeric_array_2d.skip` — removed
- `tests/bubas/compile_golden/t07_input_dim.txt` + `t11_numeric_array_2d.txt` — added

**Validated:**
- release build clean (27 targets)
- `run_parse.py` 15/15 OK
- `run_compile.py` t01–t07/t10/t11 OK both pipelines; t07 output `42\n50\n`, t11 output `10\n20\n30\n100\n200\n300\n400\n`

**Remaining risk:**
- INPUT statement (t07 line 60) is a no-op — lowered in BIR-8.
- String arrays (`DIM a$(n)`) compile fine but string lowering deferred to BIR-6.
- Runtime bounds checking not emitted — out-of-range access is UB at the f64 level.

---
