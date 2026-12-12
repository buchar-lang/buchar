<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/PU-I - GravFPS derived mass alias precision

**Commit:** `d04178e4` (2026-06-17)

**Summary:** Aligned `grav_fps_units.bu` derived mass aliases with the
higher-precision SI↔GravFPS conversion factors. Updated `pound_mass`,
`ounce_mass`, `stone`, `kilogram`, `gram`, and `poundal` so GravFPS local unit
aliases no longer use coarser rounded constants than the bridge rules.

**Changes:**

- `languages/buchar/stdlib/grav_fps_units.bu` — refined derived slug and
  pound-force scale factors.

**Generated files regenerated:** None required.

**Validated:** `python tests/buchar/harness/run_compile.py fps`;
`python tests/buchar/harness/run_compile.py t16`;
`python tests/buchar/harness/run_compile.py t18`.

**Remaining risk:** None identified.

---
