<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/LOWER - Fix segfault on void-returning `def` functions

**Commit:** `60283455` (2026-06-08)

`impl_buchar_lower_def_fn` (`languages/buchar/lowering/src/lower_ops.cpp`)
decided whether a function needs a return-value slot by comparing
`retBirType != C.B.typeVoid()`. `Builder::typeVoid()` allocates a fresh
`Type` instance on every call (no interning), so this was a
pointer-identity comparison that was *always* true — even when `retBirType`
was itself a void type. The result: every void-returning `def` function got
an `alloca` of LLVM `void` type emitted, crashing inside LLVM's IR builder
(`CreateAlloca` on a non-sized type) with a bare segfault and zero output.

Fixed both occurrences (return-slot allocation and default-return
fallthrough) by comparing `retBirType->kind != ::bucle::bir::TypeKind::Void`
instead of by pointer identity.

This was a **latent** defect — no existing BUCHAR test ever declared a `def`
function with an implicit-void or explicit-void return type (every one of
the 11 existing `def`-containing `.bu` tests declares an explicit non-void
`-> T`). It surfaced only as a direct consequence of BUCHAR-RET step 1 making
`-> void` declarable in the grammar, which was the first thing to exercise
this dead code path.

`impl_buchar_lower_def_fn` is the single shared implementation invoked by
both the dynamic lowerer (`dynamic_lowerer.cpp`) and the generated hardcoded
engine (`lowering_engine.cpp`), so the one-site fix preserves dynamic ==
hardcoded parity (P6/LA6) by construction. Validated: hardcoded pipeline
compiles and runs `-> void`, implicit-void (with and without parameters),
and no-explicit-return-statement `def` functions correctly (`--emit exe`);
dynamic pipeline (`bucle compile --mode dynamic`) compiles the same case to
matching IR; full parity harness `run_sem.py` passes (64/64 OK, no
regression).
