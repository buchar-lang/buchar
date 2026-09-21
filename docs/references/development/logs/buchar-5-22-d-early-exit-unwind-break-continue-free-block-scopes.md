<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/5-22/D - early-exit unwind (break/continue free block scopes)

**Commit:** `60997990` (2026-07-27)

`break`/`continue` bypassed the loop's fall-through back-edge release, leaking the
current iteration's block-scoped ARC locals (continue), or leaking on re-entry of
a nested loop (break). They now unwind first. `LoopContext` gains `cleanupDepth`
(the `cleanupStack` size captured at loop entry); `impl_lower_loop_ctrl` calls new
`release_loop_frames(C, depth)` — releasing every cleanup frame above that depth
top-down (the loop body scope plus nested block scopes) before branching. The
bound is the depth, not an `isLoop`-marker scan, so it correctly bounds a for-in
(a `loopStack` entry with no cleanup frame of its own): an inner-block break frees
that block without over-releasing an outer loop. `return` unchanged (its
release-all already equals the correct union given the Phase B/C nulling).
PASCALLI/BUBAS keep an empty `cleanupStack` → no churn. Tests t427 (continue
leak), t428 (break unwinds with+loop frames), t429 (return-in-loop move).
