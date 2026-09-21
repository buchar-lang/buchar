<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/STDLIB — Reciprocal precision fixes in conv bridge modules

**Commit:** (pending)

**Summary:** Replaced the independently-written reciprocal approximations in
the reverse-direction rule blocks of three conv bridge modules with exact
reciprocals of the corresponding forward constants (14-13 significant digits).
`abs_fps_si_conv.bu` and `abs_fps_grav_fps_conv.bu` were already within
sub-10⁻¹⁰ accuracy and were not changed.

**Changes:**

- `languages/buchar/stdlib/cgs_abs_fps_conv.bu` — AbsFPS → CGS block:
  `0.032808399` → `0.03280839895013` (1/30.48 exact to 14 sig digits);
  `0.002204623` → `0.0022046226218488` (1/453.59237 exact to 14 sig digits).

- `languages/buchar/stdlib/cgs_grav_fps_conv.bu` — GravFPS → CGS block:
  `0.032808399` → `0.03280839895013`; `6.852177e-5` → `6.852176585682e-5`
  (1/14593.9029372 exact to 13 sig digits).

- `languages/buchar/stdlib/grav_fps_si_conv.bu` — GravFPS → SI block:
  `0.068521765562` → `0.06852176585682` (1/14.5939029372 exact to 13 sig
  digits).

**Generated files regenerated:** None required (stdlib `.bu` files are
runtime-loaded).

**Validated:** `python tests/buchar/harness/run_compile.py` → 171 passed,
0 failed. No golden changes: the new proportional matching algorithm (BUCHAR-PU-H)
already routes harness conversions through the precise forward rules; the
imprecise reverse approximations were not exercised by any current test case.

**Remaining risk:** None. All three stdlib audit issues are now fully resolved.

---
