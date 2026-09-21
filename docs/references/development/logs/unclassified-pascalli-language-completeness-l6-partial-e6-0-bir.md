<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Pascalli language completeness — L6 partial: E6-0 (BIR infrastructure)

New `Op` variants and builder helpers for procedure-variable / indirect-call support.

`include/bucle/compiler/bir/instruction.hpp`: added `Op::FnAddr` and `Op::CallIndirect`
to the `Op` enum. `FnAddr` reuses the existing `callee` field (function name) and `ty`
(pointer-to-fn type). `CallIndirect` lays out `ops[0]` = callee pointer ValueId,
`ops[1..]` = argument ValueIds, `ty` = function type (not pointer; LLVM `CreateCall`
needs the function type directly).

`include/bucle/compiler/bir/builder.hpp` + `src/compiler/bir/builder.cpp`:

- `fn_addr(name, fnPtrTy)` — emits `Op::FnAddr`; stores function name in `callee`,
  pointer-to-fn type in `ty`.
- `call_indirect_v(fnTy, fnPtr, args)` — emits `Op::CallIndirect`; derives `hasResult`
  from the function type's return position (`params.back()` convention).

`src/compiler/lowering/bir_to_llvm.cpp`: both ops handled in the LLVM lowering switch.
`Op::FnAddr`: looks up `M.getFunction(callee)`; `llvm::Function*` is-a `llvm::Value*`
and is stored directly as the SSA result. If the name is not yet declared, a void-fn
stub is inserted so the IR remains valid. `Op::CallIndirect`: unwraps the BIR function
type via `lowerType`, builds the arg list from `ops[1..]`, emits
`B.CreateCall(fnTy, fnPtr, args)`.

Validated: release build clean; `run_sem.py` → OK (60 tests, no regressions).

---
