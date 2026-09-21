<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/DYNARRAYVALUEINIT-B3b-A — string-leaf aggregate elements in `list`/`dynarray`

**Commit:** (pending, 2026-07-10)

B3b Stage A (of the DG-5-L.1 staged C → A plan): a `list`/`dynarray` whose element
is a string-leaf inline aggregate (`tuple[string,int]`, incl. a nested
`array[string,n]`) now has value-copy semantics with no leak / double-free; the
element guard admits such types (only collection-leaf aggregates remain rejected).

DG-5-L.1 mechanism: BIR globals take only scalar initialisers (no `{copyin,destroy}`
fn-ptr-table global), but a function's address is available via `fn_addr` — so the
value-witness table is folded into a single **op-dispatch witness** fn
`void witness(i64 op, i8* slot)`, op ∈ {0 copy-in, 1 retain/move, 2 destroy}, and
`elemDesc` holds its address. Sub-staged A1 → A2:

- **A1 — representation migration (no behavior change).** `buchar_runtime.cpp`:
  `elemDesc`'s copy-in fn pointer became the op-dispatch witness. Fixed pointer-element
  kinds use one parameterised witness `defineElemWitnessPtr` (string → op0 retain;
  dynarray/list → op0 clone; op1 retain; op2 release); dispatch helpers
  `buchar_arc_elem_{copyin,retain,release}` + the `_n` loops call the witness with the
  op; per-kind markers store `fn_addr(buchar_elem_witness_{string,dynarray,list})`.
  Resize's 3-op need (memcpy survivors + retain(op1) + release-all(op2)) is unchanged.
  t281–t286 + full parity stayed green.
- **A2 — aggregate element capability.** Core Tier A `impl_ensure_aggregate_elem_witness`
  emits a per-type BIR fn `__arc_elem_witness_<T>(i64 op, i8* slot)` (emit-once by name):
  `op==2` → `emit_aggregate_arc_walk(release)`, else → `walk(retain)` (reuses the Stage C
  field-walk; string leaves only). Generic runtime markers
  `buchar_{dynarray,list}_mark_witness(coll, witness)` install the fn address into
  `elemDesc`; BUCHAR lowering (`lower_dynarray_decl_init`, `emit_list_default_alloc`)
  emits the witness and marks the container for a string-leaf aggregate element. The
  container runtime (append/clone/destructor/resize) already dispatches through the
  witness, so no per-op change was needed. `rejectUnsupportedArcElement` lifted to reject
  only aggregates transitively owning a *collection* ARC leaf; `arcLeavesAllString`
  centralised in `sem::helpers` as the single source of truth for the guard + the
  lowering gate.

Implementation-only in shared C++ op bodies + one sem helper — no new op, no
`lower.json`, no regen (parity by construction, P6). Tests `t287`
(`list`/`dynarray` of `tuple[string,int]` incl. nested `array[string,2]`); `t258`
repointed to `list[tuple[list[int],int]]` (collection-leaf, still rejected), golden
regenerated. Full `run_compile.py` + `run_sem.py` + `check_regen_idempotence.py`
green. Residual B3b follow-ups: collection-leaf aggregate elements (witness op-0 must
deep-clone collection leaves — a Tier B clone name), record-with-ARC (records still
reject `string` fields), and the two Stage C deferrals.
