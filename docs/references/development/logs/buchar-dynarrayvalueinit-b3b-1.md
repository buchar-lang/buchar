<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/DYNARRAYVALUEINIT-B3b-(1) — collection-leaf aggregate elements + closeout

**Commit:** (pending, 2026-07-10)

Completes the B3b element-ARC line. A `list`/`dynarray` element that is an inline
aggregate transitively owning a *collection* ARC leaf (`tuple[list[int],int]`,
`list`/`dynarray`-in-`tuple`/`static-array`, nesting) now value-copies with recursive
deep-clone — no leak / double-free, unlimited nesting composes.

- **3-op walk.** `emit_aggregate_arc_walk` (core) gained `AggArcOp{Copyin,Retain,
  Destroy}` + Tier B clone-fn-name params: a collection leaf is deep-cloned on Copyin
  (`buchar_dynarray_clone`/`buchar_list_clone`), shallow-retained on Retain (resize
  move-balance), released on Destroy. `impl_ensure_aggregate_elem_witness` emits the
  three op branches; the gate on `arcLeavesAllString` is dropped (all leaf kinds
  handled).
- **Unpack copy-in.** Tuple unpack of a collection field into an owning target deep-
  clones (value semantics), matching the container copy-in (`got, tag = lst[0]`).
- **Element guard fully lifted.** `rejectUnsupportedArcElement` now rejects nothing —
  records cannot own ARC (below) so only witness-supported tuple/static-array trees
  remain.
- **SG1 fix (enabler).** The record field guard now rejects **any** ARC-owning field
  (`transitivelyOwnsArc`), not just `string`, closing a `record { data: list[int] }`
  → LLVM-IR-verification leak. `t258` repointed to `t258_record_arc_field_error`;
  `t239` golden regenerated for the generalized message.
- **(4) Reassignment-unpack old-value release.** Unpacking into a pre-existing owning
  ARC target (`string`/`list`/`dynarray`) releases its old value before overwriting
  (new value already retained/cloned, so aliasing is safe); fresh decl targets skipped.

Implementation-only in shared C++ op bodies + one sem helper — no new op, no
`lower.json`, no regen (parity by construction, P6). Test `t288`
(`list[tuple[list[int],int]]` deep-clone independence). Full `run_compile.py` +
`run_sem.py` + `check_regen_idempotence.py` green.

**B3b element-ARC support matrix** (element type of a `list`/`dynarray`, unless noted):

| ARC-element combination | Status | Unlocked by |
|---|---|---|
| POD / scalar (`int`, `float`, `bool`, …) | ✅ allowed | 5-3 / 5-4 baseline |
| `string` | ✅ allowed | B3b-B2 (2026-07-09) |
| value collection (`dynarray`, `list`), incl. nesting (`list[dynarray[int,n]]`) | ✅ allowed | B3b-B3 (2026-07-09) |
| string-leaf aggregate (`tuple[string,int]`, `array[string,n]`, nested) | ✅ allowed | B3b-A / A2 (2026-07-10) |
| collection-leaf aggregate (`tuple[list[int],int]`, aggregate-in-aggregate) | ✅ allowed | **B3b-(1) (2026-07-10)** |
| aggregate **local slot** `var t: tuple[string,int]` (Record/Tuple, string leaves) | ✅ released/copied | B3b-C (2026-07-09) |
| `record`-typed element owning ARC | ❌ rejected (SG1) | needs record-ARC-fields (future *records* feature) |
| aggregate **local slot** with a collection leaf (`var t: tuple[list,int]`) | ⚠️ works but leaks (not released at scope exit) | needs collection clone in the local copy/scope path |
| top-level `array[string,n]` **local** | ❌ leaks; uninit-element read segfaults | needs zero-init + AGGREGATEVALUECOPY copy-retain follow-up |
| `set` element / set leaf | ❌ not implemented | needs 5-5 `set[T]` |
