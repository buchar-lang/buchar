<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Fixed strings FS-4 — Shared fixed-string lowering

**Commit:** (pending)

**Summary:**

Mapped semantic fixed strings to inline BIR storage and implemented checked
initialization, assignment, ARC conversion, and the default immutable-borrow
parameter ABI with dynamic/hardcoded parity.

**Changes:**

- Added recursive semantic-to-BIR conversion to the canonical fixed-string
  aggregate and address-only lowering for locals, record fields, and array
  elements.
- Added destination-aware empty/literal initialization and fixed/fixed,
  ARC/fixed, and fixed/ARC assignment conversion.
- Added BUCHAR runtime helpers that validate capacity before writing, copy only
  length plus payload plus terminator, and terminate through one unreachable
  overflow path.
- Kept fixed strings outside ARC retain/release cleanup and avoided an extra
  retain for newly allocated fixed-to-ARC conversions.
- Added immutable borrowed-address lowering for default fixed-string parameters.
- Added `t210` execution coverage and `t211` runtime-overflow parity coverage,
  including expected-runtime-error support in the BUCHAR compile harness.

**Generated files regenerated:** Yes — BUCHAR generated artifacts were regenerated
and the indexed stable tree was submitted from canonical inputs.

**Validated:**

- Release dev build and the full BUCHAR compile harness passed.
- Release stable build and focused stable-source fixed-string cases passed.
- Full PASCALLI semantic and BUBAS compile harnesses passed.
- Focused runtime overflow exited nonzero with identical dynamic/hardcoded
  diagnostics.
- Regeneration completed two deterministic cycles for every language; all
  indexed development outputs matched their stable trees.

**Remaining follow-up:**

- FS-5 supplies representation-neutral string builtins.
- FS-6 completes aggregate bulk-copy, globals, dynamic arrays, and frame limits.
- FS-7 completes fixed-string return ABI and broader call-boundary coverage.

---
