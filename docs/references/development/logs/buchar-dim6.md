<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR-DIM6 — Dimensionless-argument enforcement; sqrt(quantity) sugar

**Commit:** 9edecba

Added `hook_buchar_math_fn_dimensionless_check` to the `resolve_types`
`call_type` rule. Fires after call argument types are resolved (postorder).

- Transcendental / trig / exp-log functions (`sin`, `cos`, `tan`, `asin`,
  `acos`, `atan`, `atan2`, `exp`, `ln`, `log`, `log2`, `log10`) emit a
  semantic error if their argument is a `PhysicalQuantity`.
- `sqrt(q)` where `q` is a `PhysicalQuantity` is accepted as syntactic sugar
  for `q^(1/2)`: the hook overrides the return type to `dimPow(q.dim, 1/2)`.

**Files changed:**
- `languages/buchar/sem/include/bucle/langs/buchar/sem/json_hooks.hpp` — declaration
- `languages/buchar/sem/buchar_sem.json` — `hook_call` step added to `call_type` rule
- `languages/buchar/sem/src/json_hooks.cpp` — implementation + registration
- `languages/buchar/sem/src/passes.cpp` *(generated)* — direct hook call added by regen

**Generated files regenerated:** Yes (`bucle gen + submit --what all`).

**Validated:** Release build clean; 99/99 harness OK; playground unchanged.

---
