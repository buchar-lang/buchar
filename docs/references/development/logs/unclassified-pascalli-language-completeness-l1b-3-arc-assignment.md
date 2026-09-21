<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Pascalli language completeness — L1b-3: ARC assignment lowering

One file changed: `src/compiler/lowering/ops/lower_ops.cpp`.

`impl_lower_assign` String LHS intercept — replaces the L1a copy-on-assign sequence
(`free(old) + copy_heap(rhs) + store`) with the ARC sequence:
`arc_retain(rhs)` → `arc_release(old)` → `store`. Uses `C.B.arc_retain` and
`C.B.arc_release` (B0-2 BIR builder methods), which lower to `Op::ArcRetain` /
`Op::ArcRelease` and then to `bucle_arc_retain` / `bucle_arc_release` calls.

Retain-first ordering is intentional: safe against self-assignment (`s := s`) because
the object's refcount reaches 2 before the old reference is released.

All goldens force-refreshed (BIR and IR now contain `arc.retain` / `arc.release` for
string assignments). `run_sem.py` → OK.

---
