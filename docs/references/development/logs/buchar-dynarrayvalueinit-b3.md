<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/DYNARRAYVALUEINIT-B3 - value-collection elements

**Commit:** `e69d9b9b` (2026-07-09)

`dynarray`/`list` of ARC value collections (`dynarray[list[int]]`,
`list[dynarray[int,n]]`, nesting) now work: whole-array copy deep-clones each inner
collection (independent value semantics) and scope exit releases recursively.
Generalised the B2 element model — `elemDesc` now holds an **element copy-in
function pointer** (`void(i8* slot)`; NULL = POD): per-type copy discipline (string
→ retain, dynarray → `buchar_dynarray_clone`, list → the new element-aware
`buchar_list_clone`), dispatched by `buchar_arc_elem_copyin`; *destroy* stays a
uniform pointer release (recurses via the element's own ARC destructor). Enter/clone
use copy-in; `resize` uses a plain retain (move). Per-kind markers
(`buchar_{dynarray,list}_mark_{string,dynarray,list}`) each pull in only their
copy-in, and `materializeBucharRuntime` runs the collection runtime to a **fixpoint**
(the clones cross the dynarray/list layers under materialize-if-declared). The sem
guard (`transitivelyOwnsArc`) now allows value-collection elements, rejecting only
inline aggregates that own ARC (deferred to B3b). Runtime-only + one sem-helper edit;
no new op / `lower.json` / regen (parity by construction, P6). Test `t285`; `t258`
repointed to `list[tuple[string,int]]`. Full `run_compile.py` + `run_sem.py` +
`check_regen_idempotence.py` green.
