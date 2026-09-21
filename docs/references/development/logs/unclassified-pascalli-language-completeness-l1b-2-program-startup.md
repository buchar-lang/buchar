<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Pascalli language completeness — L1b-2: program startup wiring

One file changed: `src/compiler/lowering/ops/lower_ops.cpp`.

`impl_lower_program` — immediately before lowering declarations, emits
`call void @pascal_strings_init()` via `ensure_fn`. Since `pascal_strings_init`
is idempotent, the lazy guard inside `pascal_string_alloc` becomes a no-op after
this explicit call. The call makes ARC type registration explicit at the IR level
and prepares for a future version where the lazy guard is removed.

All goldens force-refreshed (every program's BIR and IR now contain the startup
call). `run_sem.py` → OK.

---
