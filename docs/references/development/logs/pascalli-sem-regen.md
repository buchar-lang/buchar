<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# PASCALLI/SEM-REGEN - resync generated sem `passes.cpp`

**Commit:** `1d191928` (2026-07-25)

Regenerated + resubmitted PASCALLI to clear leftover generator drift from an
earlier phase's unfinished idempotence job. Only `sem/src/passes.cpp` changed
(+26 lines: the `SemChildEdge` / `collect_child_edges` / `field_in_list`
child-edge helpers the current generator emits; BUCHAR was already current). No
canonical input changed. Regen idempotence + dev==stable OK for all three
languages; PASCALLI sem harness green.
