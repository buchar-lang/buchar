<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/DYNARRAYVALUEINIT-B3b-DGM - record ARC fields, array-of-ARC & aggregate locals

**Commit:** `3b4df48b` (2026-07-10)

Completes B3b: **every** aggregate ARC value-semantics site now works via a single
shared engine. DG-5-M = **M-b** (locked), DG-5-N = **value/clone** (locked).

**DG-5-M (M-b) — one per-type ARC engine for all sites.** The per-type op-dispatch
witness `__arc_elem_witness_<T>(i64 op, i8* slot)` (op 0 copy-in / 1 retain / 2 destroy)
is the single per-type ARC copy/destroy function for elements, locals, record fields and
static arrays. Core `impl_copy_aggregate` and `emit_string_scope_releases` dispatch
through it by **name convention** (`aggregate_witness_name`) when the module defines it,
falling back to the inline `emit_aggregate_arc_walk` (string-retain / uniform-release)
otherwise; the language ensures its emission (Tier-B clone names
`buchar_dynarray_clone`/`buchar_list_clone`) at each ARC-owning aggregate declaration
(`impl_buchar_lower_value_decl`/grouped). The scope-exit gate was lifted from
`arcLeavesAllString` to `transitivelyOwnsArc`; a top-level static array is released only
when its witness is defined (the language that emits it also zero-inits the buffer), so
PASCALLI is unaffected. This maximises shared Tier-A/B code and keeps ARC principles
identical across all aggregate kinds. **Stage C2** (collection-leaf aggregate locals,
`var t: tuple[list[int],int]`) falls out as a side effect (t289).

**Stage E — top-level `array[T,n]` locals owning ARC.** E1: zero-init the inline buffer
(`memset` to null) when the element transitively owns ARC — null is a valid empty ARC
slot and root-causes a pre-existing uninit-read segfault. E2/E3: the whole-array value
copy (core `impl_lower_assign` StaticArray branch + the BUCHAR var-decl static-array
paths) release-old + copy-in via the witness (retain string / clone collection); the
scope-exit exclusion is lifted. Tests t290 (`array[string,3]` copy independence,
`array[list[int],2]` deep clone).

**Stage D — record ARC fields (value/clone).** The record field guard is lifted: a
`record` may own `string`/`list`/`dynarray`/nested-aggregate fields. Construct/copy/
scope-exit reuse the witness with no record-specific ARC code; **D3** nested
record-in-record required fixing a pre-existing construction bug — an inline
record/tuple field argument was stored with a scalar `store_ty` (a decayed pointer,
corrupting the struct — `a.inner.x` read 0); it is now memcpy'd from the argument's
exposed address (move for an owned rvalue; witness copy-in for a borrowed arg). Records
are value types, so a whole-record copy deep-clones recursively. Tests t239 (string
field), t258 (collection field), t291 (nested) — t239/t258 converted from the former
ARC-field error tests.

**Cross-type consistency — value-decl borrowed→owned copy-in.** `var s = borrowedString`
now retains and `var l = borrowedList` / `var x = r.field` deep-clones (previously
aliased — a latent double-free), reusing the core dynarray borrowed/owned classification
(identifier-to-Variable / member / subscript = borrowed → copy-in; literal / constructor
/ call = owned → move). Wired into the single- and grouped-decl `string`/`list` stores
(dynarray + record/tuple/static-array already copy-in via their own paths).

Implementation-only in shared C++ op bodies + one sem-guard lift — no new op, no
`lower.json`, no regen (parity by construction, P6). Full `run_compile.py` +
`run_sem.py` + `check_regen_idempotence.py` green. Residual (leaks only, no crash):
single-slot field/element assign release-old; standalone `b = a` copy-in for bare
`string`/`list`; `set` leaf (deferred to 5-5).
