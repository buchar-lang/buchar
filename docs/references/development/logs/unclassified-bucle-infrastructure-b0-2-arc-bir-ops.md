<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCLE infrastructure — B0-2: ARC BIR ops

Four files changed; verifier untouched (current stub always returns true).

**`include/bucle/compiler/bir/instruction.hpp`** — `Op::ArcRetain`, `Op::ArcRelease` added
after `Op::Dispose` in the `Op` enum.

**`include/bucle/compiler/bir/builder.hpp`** — `arc_retain(ValueId userPtr) -> ValueId`
and `arc_release(ValueId userPtr) -> void` declared in `Builder`.

**`src/compiler/bir/builder.cpp`** — both implemented. `ArcRetain`: `hasResult = true`,
`ty = typePtr(typeI8())`, single operand; returns the ValueId. `ArcRelease`: `hasResult = false`,
single operand; returns void.

**`src/compiler/bir/printer.cpp`** — `"arc.retain"` and `"arc.release"` added to the
`opName` switch.

Build clean; `run_sem.py` → OK (no regressions).

---
