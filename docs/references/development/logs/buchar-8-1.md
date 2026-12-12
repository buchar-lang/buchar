<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/8-1 - linear algebra language reference

**Commit:** `00004b32` (2026-09-08)

Added the first reader-facing BUCHAR reference page: an entry-shaped lookup for
the complete linear-algebra surface named by the phase. It records every dense
kernel and destination builtin, the collection operators, sparse assembly and
finalisation, stored-entry access and iteration, solver option/status types, and
every public iterative solver in `stdlib/sparse.bu`. Each entry states the
source-level signature and argument roles, result, extent and physical-dimension
rules, rejections, and an executed example.

The reference follows the current implementation rather than the older
observations retained in the phase specification. In particular, `norm`
propagates NaN ahead of infinity, and the later real-comparison correction means
`nan != nan` is now true while ordered comparisons with NaN remain false. It
also makes the easily confused destination pair explicit: `fill_into` takes one
scalar and derives its length from the destination, while `copy_into` takes a
source vector whose length must conform.

The reference directory is linked from the BUCHAR documentation index and from
the core linear-algebra section of the language contract. The AI guide remains
self-contained and carries no dependency on other documentation.

**Files changed** - `docs/languages/buchar/reference/linear_algebra.md`,
`docs/languages/buchar/readme.md`,
`docs/languages/buchar/language_contract.md`, and
`docs/languages/buchar/overview/language_ai_guide.md`; phase tracking in
`docs/todo.md` and `docs/done.md`. The completed phase specification was
removed.

**Generated files regenerated** - the untracked Dev products for BUCHAR,
PASCALLI, and BUBAS were refreshed before the Dev rebuild, as required for a
phase's first validation against that tree. No tracked generated product or
golden changed.

**Validated** - the `llvm-mingw-release-dev` preset rebuilt successfully. The
dense/destination/operator/non-finite and solver selection passed BUCHAR compile
parity in 16/16 selected cases. Sparse assembly, finalisation, access,
operators, dimensions, iteration, transpose, complex, and narrow-integer
storage passed parity in 18/18 selected cases after regeneration. Before that
regeneration, 15/18 passed and t970-t972 failed because the stale Dev compiler
still carried the retired narrow-sparse rejection; all three passed immediately
after regeneration and rebuild. Two executable snippet collections covering
every displayed kernel/sparse example and every solver entry ran with the
documented output in hardcoded and dynamic modes. Documentation validation and
`git diff --check` passed.

**Remaining risk** - none known. This is documentation-only; no language,
compiler, runtime, ABI, generated authority, or golden was changed.
