<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCLE infrastructure — B0-3: ARC BIR → LLVM lowering

One file changed.

**`src/compiler/lowering/bir_to_llvm.cpp`** — `Op::ArcRetain` and `Op::ArcRelease` added to
the dispatch `case` list and handled with `if` blocks mirroring the `Op::New` / `Op::Dispose`
pattern. `ArcRetain`: get-or-insert `bucle_arc_retain(ptr) -> ptr`, call with the operand
pointer, store result via `putIfHasResult`. `ArcRelease`: get-or-insert
`bucle_arc_release(ptr) -> void`, call with the operand pointer, no result. Both functions
are declared as `ExternalLinkage` — their bodies are materialized in B0-4.

Build clean; `run_sem.py` → OK (no regressions).

---
