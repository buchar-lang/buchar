<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR grammar cleanup: remove `unsafe` and `setbase`

**Commit:** `a51f839` (`BUCHAR/GRAMMAR: Remove unsafe and setbase.`)

Removed the `unsafe` statement form and the obsolete `setbase(...)`
declaration from BUCHAR grammar, AST, semantic passes, validation, and lowering
contracts. Regenerated and submitted BUCHAR stable artifacts. `SIUnits.bu` now
uses the current `using`-based dimensional model without `setbase`.

**Validation:** release/stable build passed. Targeted BUCHAR parity checks for
unit scoping/rebase and declaration cases passed (`t17`, `t18`, `t19`, `t20`,
`t22`, `t23`, `t48`, `t52`, `t53`, `t54`, `t64`-`t68`).

---
