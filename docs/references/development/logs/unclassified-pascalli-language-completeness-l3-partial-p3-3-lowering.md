<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Pascalli language completeness — L3 partial: P3-3 (lowering)

Five new lowering ops implemented in `src/compiler/lowering/ops/lower_ops.cpp`,
declared in `include/bucle/compiler/lowering/ops/lower_ops.hpp`:

- `impl_lower_deref` — `deref_lhs`: stores pointer value into `C.addr[node]` so
  `impl_lower_assign` finds the write address; `deref_rhs`: emits `load_ty(pointeeBirTy, ptrVal)`.
- `impl_lower_address_of` — exposes the variable's alloca slot address as `C.val[node]`.
- `impl_lower_nil` — emits `ptr_null(bir_type(nilSemTy))`; LLVM 23 opaque pointers
  make all `ptr` types interchangeable so nil and any pointer type compare correctly.
- `impl_lower_new_stmt` — calls `new_heap(pointeeBirTy)` + stores result into pointer slot.
- `impl_lower_dispose_stmt` — loads pointer value from slot + calls `dispose_heap`.

Bug fixed during validation: `Op::PtrNull`, `Op::New`, `Op::Dispose` were not listed in
the `switch (I.op)` case label group in `bir_to_llvm.cpp`. Without the labels the switch
silently skipped them; adding the three cases to the fall-through group fixed `new`/`dispose`.

Pointer comparisons (`p = nil`, `p <> nil`) work via the existing `impl_emit_binary_op`
integer-comparison path — `icmp_i64` emits LLVM `icmp eq/ne`, which LLVM 23 accepts for
opaque pointer operands without any changes.

Validated IR (ptr_smoke.pas):

- `call ptr @malloc(i64 8)` + `store ptr` into slot — `new(p)` ✓
- `load ptr` from slot + `store i64 42` through pointer — `p^ := 42` ✓
- `load ptr` + `load i64` through pointer + `store i64` to target — `x := p^` ✓
- `load ptr` + `call void @free(ptr)` — `dispose(p)` ✓
- `declare ptr @malloc(i64)` / `declare void @free(ptr)` in module ✓

Lowering artifacts regenerated and submitted. `run_sem.py` → OK (44 tests, no regressions).

---
