<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/1-33 - the null ARC handle

**Commit:** `9c2c32b0` (2026-09-09)

DG-1-33-A resolved to construction: a `dynarray` that grows now builds the
element slots it exposes, through the same walk a declaration uses. `1-30` made
every ARC leaf a DECLARATION exposes constructed and left the other way a slot
comes into existence. `buchar_dynarray_resize_nd` allocated the new buffer
zeroed, and a zero in an ARC element slot is a null handle, so
`var d: dynarray[string, 2]` gave `d[1]` an empty string while `d.resize(4)`
gave `d[3]` a segfault.

The evidence narrowed the phase before it started. Every reachable null ARC
handle came from that one line: `dynarray[string]`, `dynarray[list[int]]`,
`dynarray[set[int]]`, a nested `dynarray`, a dynarray of an ARC-owning record, a
rank-2 `.resize(3, 3)`, and a shrink followed by a re-grow all crashed on the
first read of an exposed slot. Nothing else did. A `list` and a `set` grow
capacity without growing length, and their length grows only through an
insertion that copies a real element in, so neither has such a path; the 5-22
hoisted null is unreachable from BUCHAR, and an untaken-branch declaration, a
module global and an unassigned `ref` parameter were each probed and answer
correctly. Writing into an exposed slot already worked, which is what ruled out
the gate's other two options: a trap would have aborted on the read of a slot
the program was entitled to have written, and a semantic refusal would have
removed a feature that already half-worked. `t284` is why nothing caught it - it
grows a `dynarray[string, 2]` to 3 and prints the two survivors.

The walk emits BIR and a growth path is C, so the language emits
`__arc_elem_construct_<key>(i8* slot)` per element type and `resize_nd` takes its
address as a third argument. That is the division `buchar_dynarray_mark_witness`
already makes: the runtime learns no BUCHAR type, and a null means the caller
writes every slot itself - which the `.bud` dense load, its reshape thunk and the
text-substrate reader all do, leaving those paths byte-identical. The thunk's
name key is deliberately not `witness_type_key`: that key is injective over ARC
leaf *layout*, which is all a witness needs, while a constructor allocates, so
`dynarray[int, 2]` and `dynarray[int, 5]` would have shared one body and the
second would have got the first one's extents. `t1044` asserts both extents.

Two symbols in the same file turned out to be dead - no lowering site has ever
emitted a call to either - and were corrected rather than left, because a body
the fragment link publishes should not be wrong. `buchar_dynarray_resize` was a
second implementation of `resize_nd` that disagreed with it twice, neither
retaining survivors nor releasing what it dropped (the 5-3 residual named in the
queue entry); it is now one call to it behind a rank guard.
`buchar_dynarray_append` doubled `cap` past the live length with `realloc`, which
does not zero what it adds, while the ARC destructor releases `cap` elements
rather than product(shape) - so it left the destructor releasing allocator
garbage as ARC pointers. It now zeroes the added capacity.

`buchar_dynarray_dimension` stays unguarded, and the comment saying it must keep
failing loudly on a null array stays with it: there is now no reachable null
collection handle for it to meet, and a guard would absorb the next construction
gap rather than expose it.

Rationale: `docs/languages/buchar/design_visions_and_plans.md`, "DG-1-33-A -
growth answers the way declaration answers".

**Files changed** - `languages/buchar/runtime/buchar_collections_rt.c`,
`languages/buchar/runtime/buchar_abi.json`,
`languages/buchar/lowering/src/lower_ops.cpp`,
`src/compiler/lowering/ops/lower_ops.cpp`,
`include/bucle/compiler/lowering/ops/lower_ops.hpp`,
`tests/runtime/runtime_abi_baseline.json`; four compile cases t1043-t1046;
the `expected.ll` of t929, t931, t932, t933 and t951; BUCHAR's
`design_visions_and_plans.md`; phase tracking.

**Generated files regenerated** - `bucle gen` was run for buchar, pascalli and
bubas before the first Dev build per the stale-`out/generated` rule, and again
for buchar after the `abi.json` change. No grammar, language JSON, template or
emitter changed, so no tracked language product moved and no `bucle submit` was
required. `tests/runtime/runtime_abi_baseline.json` was re-harvested with
`harvest_runtime_abi.py --write-baseline`; its diff is exactly the two intended
signatures. The phase index was regenerated - it was already stale on the
baseline, because the commit that regenerated it then became HEAD.

Five existing `--deep` LLVM goldens moved, and the diff is worth reading rather
than trusting: `buchar_dynarray_resize` no longer has a body of its own, so the
linked fragment carries one fewer function, and LLVM renumbered what that
positions - two private string-constant dedup suffixes and two attribute-group
ordinals. Same 32 constants, same payloads, no instruction, signature or
semantics touched, and the `.bir` and `.sem.txt` goldens of all five are
unchanged, which is what places the difference below BIR. Each was re-written
through the parity-gated `update` path.

**Validated** - both release presets build clean. BUCHAR compile parity
1023/1023 on Dev before the four new cases and 1027/1027 after, BUCHAR compile
hardcoded `--deep` 1027/1027, and BUCHAR compile hardcoded 1027/1027 on Stable,
which is the tree these handwritten sources live in.
BUCHAR frontend parity, PASCALLI compile parity and BUBAS compile and frontend
parity all pass - owed because the change enters class K. The gate is
`--strategy parity` plus `--strategy hardcoded --deep` rather than
`--strategy parity --deep`, per the uncoded deep-parity finding in `todo.md`.
Runtime ABI, fragment, ownership and vocabulary audits all pass. Each of the
four new cases carries `expect_heap_balance`, so the suite now enforces the
balance rather than leaving it to a one-off measurement; seventeen playground
reductions under `local/playground/buchar/1-33/` covering every element kind,
both ranks, shrink/re-grow, emit-once across sites, the extent-key collision,
the POD path and the four null-handle shapes that turned out to be safe were
additionally compiled to executables and run from the shell under `--heaptrc` -
not through `subprocess`, which cannot see a teardown crash - each
`allocs == frees`, `live=0`, exit 0. Generation is idempotent. Documentation
validation and `git diff --check` pass.

**Remaining risk** - `buchar_dynarray_append`'s correction is the one change
outside the phase's reported subject. It is the same class - an ARC element slot
no constructor visited - in a worse form, one function above the one being
edited, and unreachable from BUCHAR source; it is called out here rather than
folded in silently. The pre-existing deep-parity divergence for imported modules
and the undeclared-`FnAddr` compiler crash are both untouched and both still
uncoded.

One operational note, unrelated to the change and costly to rediscover: two
harness invocations in the SAME worktree share
`local/tmp/unified_harness/<lang>/compile/<mode>/<case>/`, so running two suites
at once makes them truncate each other's `main.obj` and lock each other's
`main.exe.tmp`. It surfaces as `ld.lld: unknown file type` and a
`PermissionError`, on two unrelated cases, and both pass immediately in
isolation. Separate worktrees have separate `local/tmp` and are unaffected.
