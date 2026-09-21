<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/DOCS — Precision pitfall reference and debugging guide wiring

**Commit:** (pending)

**Summary:** Documented the `getField<double>` / `std::to_string` round-trip
precision issue discovered during BUCHAR-PU-H, and wired it into the reference
documentation chain.

**Changes:**

- `docs/references/development/reading_of_small_floats_from_strings.md` — New
  reference page. Explains the root cause (`std::to_string` "%.6f" format
  truncates small doubles to 4 significant digits), the established fix pattern
  (`getField("text", str)` + `std::stod(str)`), where the fix was applied
  (`evalRuleFactor`, BUCHAR-PU-H), and other call sites to watch.

- `docs/references/development/debugging_pipeline_failures.md` — Added section
  "Numeric Output Differs From Expected Value" with a three-step diagnostic
  (inspect LLVM IR constant, trace to `getField<double>` call site, apply text
  field fix) and a link to the new reference page.

- `docs/references/development/readme.md` — Added entry for
  `reading_of_small_floats_from_strings.md` in the reference index.

**Generated files regenerated:** None.

**Validated:** Documentation-only change; no build required.

**Remaining risk:** None. The structural root cause (`ast_kernel.hpp
getField<double>` routing through `std::to_string`) has been fixed in
`BUCLE/AST — Infrastructure fix` (see entry above). The workaround in
`evalRuleFactor` that reads `"text"` instead of `"value"` is now redundant
but harmless.

---
