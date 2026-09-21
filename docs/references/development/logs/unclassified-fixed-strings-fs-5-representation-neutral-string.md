<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Fixed strings FS-5 — Representation-neutral string operations

**Commit:** (pending)

**Summary:**

Added shared lowering-level string views and mutable references so BUCHAR string
operations work directly across ARC and fixed representations without allocating
adapter descriptors.

**Changes:**

- Added `(data, length)` views and `(data, length-address, capacity)` mutable
  references to shared lowering, selected through language-supplied runtime names.
- Extended `Length`, equality/inequality, `Pos`, `Insert`, and `Delete` to support
  ARC, fixed, and mixed operands; ARC insertion reserves storage before forming
  its mutable reference.
- Kept `Concat` and `Copy` ARC-returning while accepting either representation.
- Added BUCHAR-owned LLVM runtime materializers for view access, search, copy,
  concatenation, reservation, and fixed/ARC mutation.
- Added semantic typing for mixed string comparisons, builtin argument checks,
  and immutable-target rejection before lowering.
- Added `t223` mixed-operation coverage, `t224` insertion-overflow coverage, and
  `t225` immutable-mutation diagnostics.

**Generated files regenerated:** Yes — BUCHAR semantic and lowering artifacts were
regenerated and the indexed stable tree was submitted from canonical JSON inputs.

**Validated:**

- Release dev and stable presets configured and built successfully.
- Focused FS-5 cases passed in dynamic and hardcoded modes against both source
  modes.
- The full BUCHAR compile parity harness passed.
- Two-cycle regeneration idempotence and dev/stable equivalence passed for all
  indexed languages.

**Remaining follow-up:**

- Direct fixed-destination `Concat`/`Copy` emission remains an optional
  optimisation after the established ARC-returning baseline.
- FS-6 covers aggregate/global storage and frame limits; FS-7 completes the
  fixed-string return ABI.

---
