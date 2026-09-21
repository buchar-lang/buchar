<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Array type — Phase E-3: Pascalli array lowering

New lowering opcode `lower_array_access` added to `src/lower/interpreter.cpp` and
transpiled in `src/core/cppgen/emit_lower_package.cpp`. For `ArrayAccessASTNode`:
reads `ARRAY_VAR` symbol's slot (base ptr), evaluates `INDEX` expression, subtracts
`lowBound`, calls `Builder::gep(elemBirTy, basePtr, offset)`. For `array_assignment_lhs`
role, stores the element pointer in `C_.addr[&node]` (for `lower_assign` to pick up);
for `array_element_rhs`, loads the element and stores in `C_.val[&node]`.

`ensure_slot` extended (both interpreter.cpp and emitter) to detect `TypeKind::Array`
and call `Builder::alloca_array(elemTy, count_i64)` instead of scalar `alloca_ty`.
Count = `highBound - lowBound + 1`.

`lower_assign` and its transpilation fixed to use `resolved_type(C_, lhsNode)` when
`resolved_symbol` is null (happens for `ArrayAccessASTNode` LHS), giving correct store
element type for array element assignments.

`load_symbol_value` extended (interpreter + transpiler): skip load emission when role
is `array_base` — the `lower_array_access` opcode fetches the base pointer directly
via `slot_for`, making the load unnecessary.

Added to `languages/pascalli/lowering/pascalli_lower.json`: `ArrayAccessASTNode` hook
using `lower_array_access`.
Added to `src/lower/validator.cpp`: `"lower_array_access"` in `kExprOpcodes`.

New end-to-end test: `tests/pascalli/sem/array_basic/` — declares
`array[1..3] of integer`, writes 10/20/30, reads and prints all three. Expected output:
`10\n20\n30`. Golden bootstrapped and passes.

Generated and submitted: `lowering` artifact (`lowering_engine.cpp`, `package.cpp`).
Validated: zero-warning build; `run_sem.py` → OK (29 tests, up from 28).

---
