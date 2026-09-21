<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# PASCALLI/5-11c G4a — cross-unit array + subrange materialisation

**Commit:** (pending, 2026-07-13)

First slice of the PASCALLI parity closeout. Extends PASCALLI's cross-unit
`materialize_type_spec` (`languages/pascalli/sem/src/module_resolution_pass.cpp`) with
two composite shapes, mirroring the in-file `impl_sem_resolve_*_type_spec` ops:

- `array[lo..hi] of T` → `helpers::createArrayType` (inclusive integer bounds read as
  `NumberASTNode.value` literals + recursively materialised element).
- `lo..hi` subrange → `helpers::createSubrangeType` over an `integer` base.

A unit that declares `type TVec = array[1..3] of integer` / `TDigit = 0..9` in its
`interface` now crosses a `uses` boundary: the importer declares a local var of it and
reads/writes elements (test `uses_array_subrange`: d=5, v[1]=42, v[3]=7, both modes).
*(PASCALLI resolves named types through `TypeSpecificationItem.tname`, already handled
by the walker — it has no BUCHAR DimName asymmetry, so the G1/G2 parity check is a
no-op.)*

**Deferred (recorded as G4b/G4c/G4d in the 5-11c roadmap):**
- *enum / set (G4b):* the `Type*` materialises, but *using* an imported enum needs its
  value names injected as cross-unit ordinal constants (set literals build on those);
  adding the arm without that would let `c := Green` / `[Red,Blue]` miscompile
  (value → 0 / IR-verify fail) — the clean-diagnostic-for-miscompile trap (SG1/G1b) —
  so the arms are intentionally omitted.
- *PASCALLI imported-function signatures (G4c):* discovered here — PASCALLI injects an
  imported function with `declaredType == its return type`, not a `TypeKind::Function`,
  so even a scalar `x := GetVal` cross-unit returns 0 (the BUCHAR Stage-3 gap, for
  PASCALLI). Prerequisite for enum/scalar function returns.
- *cross-unit var storage (G4d/L9c):* composite unit *variables* still diagnosed.

**Files changed:** `languages/pascalli/sem/src/module_resolution_pass.cpp` (array +
subrange arms + a `read_int_literal` helper; deferral note). **Regenerated:** no
(hand-written sem source, runs in both pipelines). **Tests:** `uses_array_subrange`.
**Validated:** `run_sem.py` (both modes green), `check_regen_idempotence.py`
(dev==stable, no churn), dev **and** stable release builds. **Remaining risk:** none for
the landed slice; G4b/G4c/G4d tracked.
