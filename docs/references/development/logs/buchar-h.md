<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR-PU-H — Compound rule engine for cross-system EM unit conversion

**Commit:** (pending)

**Summary:** Replaced the positional base-dimension matching algorithm in
`impl_buchar_lower_rebase` and `impl_buchar_lower_show` with a two-phase
compound + simple rule engine, enabling correct Gaussian CGS ↔ SI
electromagnetic unit conversions. Simultaneously fixed a precision bug in
`evalRuleFactor` that caused small floating-point rule factors to lose
significant digits through the `std::to_string` / `getField<double>` round-trip.

**Changes:**

- `include/bucle/compiler/sem/context.hpp` — Added `ConversionRuleEntry` struct
  (`{double factor; std::map<string,Rational> srcDimVec;}`) and changed
  `conversionRules` value type from `map<string,double>` to
  `map<string,ConversionRuleEntry>`.

- `languages/buchar/sem/src/json_hooks.cpp` — Added `evalRuleSrcDimVec` helper
  (mirrors `evalRuleFactor` but accumulates base-dim exponents instead of a
  scalar). Updated `hook_buchar_declare_rules` to store both factor and
  srcDimVec. Fixed `evalRuleFactor`'s `NumberLiteralASTNode` case to read the
  `text` field (original source spelling) instead of `value` (which loses
  precision through `std::to_string`'s 6-decimal-place format for small doubles
  like `3.33564095e-3`).

- `languages/buchar/lowering/src/lower_ops.cpp` — Replaced the positional
  matching loop in both `impl_buchar_lower_rebase` and `impl_buchar_lower_show`
  with a three-phase algorithm: Phase 1 (compound rules via proportional
  dim-vector matching), Phase 2 (simple positional rules on residual dims),
  Phase 3 (residual diagnostic guard — fires `set_lower_error` for any dimension
  with no matching rule).

- `languages/buchar/stdlib/gaussian_cgs_si_conv.bu` — Added compound rules
  `rule coulomb = 2.99792458e9 * GaussCGS.statcoulomb` and
  `rule volt = 3.33564095e-3 * GaussCGS.statvolt` to the GaussCGS → SI block.

- `tests/buchar/sem/t185_gaussian_cgs_si_em_no_conv/` — New test: SI temperature
  `show GaussCGS:` triggers Phase 3 diagnostic (kelvin has no GaussCGS rule).

- `tests/buchar/sem/t186_gaussian_cgs_si_em_charge/` — New test: 1 statcoulomb →
  `3.33564e-10 [coulomb]`.

- `tests/buchar/sem/t187_gaussian_cgs_si_em_current/` — New test: 1 statampere →
  `3.33564e-10 [ampere]`.

- `tests/buchar/sem/t188_gaussian_cgs_si_em_voltage/` — New test: 1 statvolt →
  `299.792 [volt]` (corrected from 299.76 after precision fix).

- `tests/buchar/sem/t170_cgs_abs_fps_direct/expected.stdout.txt` — Updated
  golden: `30.48 [centimeter]` and `453.592 [gram]` (previously wrong due to the
  same precision truncation bug; now physically correct).

**Generated files regenerated:** None required (no new lowering op, no grammar
change, no AST JSON change).

**Validated:** `cmake --build --preset "build-clang-cl-release-(buchar/dev)"` and
`"build-clang-cl-release-(buchar/stable)"` both build clean.
`python tests/buchar/harness/run_compile.py` → 171 passed, 0 failed (includes
t185–t188 and updated t170).

**Remaining risk:** None. The structural root cause has been fixed at the
infrastructure level in `BUCLE/AST — Infrastructure fix` (see entry above).
`getField("value", double_var)` now returns the exact stored value for all
double fields across all languages.

---
