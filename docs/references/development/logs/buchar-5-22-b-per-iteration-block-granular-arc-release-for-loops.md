<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/5-22/B - per-iteration block-granular ARC release for loops

**Commit:** `44c8c975` (2026-07-25)

Releases a loop body's ARC-owning locals on each back-edge, not only at function
exit — closes the per-iteration leak where a fresh ARC value built each iteration
left all but the last leaked. `release_scope_slots` gains `nullAfterRelease`: a
block-exit release nulls the freed slot (direct ARC → `store null`; aggregate →
`memset` zero via `bir_type_inline`) so the still-standing whole-function release
reloads null and no-ops (`bucle_arc_release` guards null) — no double-free. New
`enter_block_scope` helper pushes a cleanup frame for the body's own sem scope;
wired into `impl_lower_while`/`_for`/`_for_range`/`_repeat` (push at entry, pop
after body, release on the fall-through back-edge). No gating flag (DG-5-Q Option
2): a scope with no ARC slots releases nothing → PASCALLI/BUBAS byte-identical.
Tests t423 (for-range) / t424 (while). No regen, no goldens.
