<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/DYNARRAYVALUEINIT-B3b-C - aggregate local slots owning `string`

**Commit:** `38ea7c0a` (2026-07-09)

B3b Stage C (of the DG-5-L.1 staged C → A plan): an aggregate *local slot*
(Record/Tuple) that transitively owns `string` ARC references is now retained on
copy and released at scope exit, closing a silent leak / latent double-free. Before,
`var t: tuple[string,int] = ("hi", 5)` ran but leaked (no scope-exit release for
aggregate locals; `impl_copy_aggregate` was a bare memcpy that aliased the string;
tuple unpack loaded the field pointer without a retain). New core Tier-A machinery:
`emit_aggregate_arc_walk(C, semTy, addr, isRelease)` visits every ARC leaf at its
static GEP offset (retain on copy / release on destroy), recursing into nested inline
aggregates and per-element for a `StaticArray`; `agg_arc_leaves_all_string` gates both
sites to string-only ARC leaves. `emit_string_scope_releases` releases such
Record/Tuple slots; `impl_copy_aggregate` retains each `string` leaf after the
memcpy; BUCHAR tuple unpack retains a borrowed `string` element read into an owning
target. Construction stays a move (owned rvalue literal). Destroy is uniform Tier A
for any ARC leaf; the copy path retains `string` leaves only (a collection leaf =
deep clone → Stage A). Deferrals: top-level `array[string,n]` locals are excluded
from scope-exit release (their whole-array copy uses the AGGREGATEVALUECOPY path,
which does not yet retain elements — releasing would double-free; a static array
nested inside a Record/Tuple is handled via the recursive walk); reassignment-unpack
does not yet release the target's old value (pre-existing). Generic core placement
also fixes the same leak class for any language (e.g. PASCALLI record-with-`string`
copy), uncovered by goldens. Implementation-only in shared C++ op bodies — no new op
/ `lower.json` / regen (parity by construction, P6). Test `t286` (`tuple[string,int]`
+ nested `array[string,2]`: construct → copy → unpack both; correct output, no
double-free). Full `run_compile.py` + `run_sem.py` + `check_regen_idempotence.py`
green. Remaining B3b work: Stage A (aggregate *elements* in `dynarray`/`list` — the
`{copyin,destroy}` value-witness table + named per-type witnesses + guard lift).
