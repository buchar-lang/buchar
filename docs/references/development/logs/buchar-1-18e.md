<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/1-18E - any value of any type, and a container that learned no types

**Commit:** `bf710444` (2026-09-01)

The maintainer's requirement, and the slice that makes the campaign useful to a
physicist rather than to a numerical-array library: a program writes and reads
any value of any BUCHAR type - a `list[myrecord]` whose fields are `string` -
with no user-written wrapper. The mechanism is DG-1-18-J's: a per-type function
emitted at compile time, not a runtime walk over runtime metadata, so 1-18B's
ban on a *reflective* serializer is honoured rather than broken.

**The container's descriptor became a tree, and the compiler builds it.** 1-18B
described a value to the container as four scalars - a storage code, an element
code, a rank and an extent vector - which is all a dense shape is. A record has
structure those cannot carry. The descriptor block the format defined from
version 1 is now actually built as the preorder node stream it always was, and
it is built by the COMPILER: a descriptor describes a type, a type is a
compile-time fact, and the language already knows every field name and extent.
The four transfer entry points take `(descriptor, descriptor_bytes)` where they
took the scalars, and derive the bulk path's view of it by parsing. The dense
vocabulary encodes byte-identically either way, so every file 1-18B and 1-18C
ever wrote still loads - which is what kept `t935`-`t950` passing unchanged
through the refactor.

**The witness is core's, and three names are the language's.**
`__bud_witness_<T>(i64 op, i8* slot, i8* walk)` is the third instance of a
pattern core already emits for ARC elements and for set keys, and it shares
their mangling. It lives in core rather than in BUCHAR because almost every node
is pure layout core already computes: scalars, `string[n]`, records, tuples and
static arrays are `bir_type` plus a GEP, exactly as `emit_aggregate_arc_walk`
walks them, and a heap `string` is neutral through the five-function ARC-string
adapter of `bucle_rt_string.h`. Only three node kinds are language-shaped -
`list`, `dynarray` and the hash `set` - and they arrive as a Tier-B
`BudRuntimeFns` block of the language's OWN existing symbol names, with the one
piece of genuine policy (which slot state means occupied) as a parameter rather
than a constant in core.

That placement was decided against the specification's suggestion and then
against my own first answer. The spec said to follow
`impl_ensure_aggregate_elem_witness` or `collect_key_leaves`; I argued the
opposite, that rebuilding a collection is BUCHAR policy and the witness had to
be Tier C. The maintainer's question - how does any BUCLE language then get
`.bud`? - was the right one, and the premise behind my answer was too wide.
Payload construction is not uniformly language-specific: it decomposes into
inline layout (core's), heap strings (already neutral), dense runs (core's) and
heap collections (the language's), and only the last is three node codes out of
twenty-six. PASCALLI and BUBAS acquire `.bud` across their whole vocabulary by
passing an empty block - PASCALLI's `set-of` is a `[W x i64]` value bitset, so
it is a dense leaf and not a walked collection at all.

**Two callbacks, and each earns its place.** `makeEmpty` exists because building
a collection is not `new(elemSize)` - it is `new` followed by marking the
element's ARC discipline, and that dispatch is the language's. A collection
built without it never releases what it holds, which is how the first working
round-trip still leaked eight blocks. `destroyValue` exists because an append
and an add COPY IN, taking their own reference, so the staging slot the walk
built an element in still owns one afterwards.

An earlier version avoided `destroyValue` for lists by appending an empty
element and walking into the list's own storage, which needs no release and is
cheaper. It is wrong, and the way it is wrong is the finding: copy-in on a
COLLECTION element deep-clones, and a zeroed slot holds a null collection
pointer, so appending one dereferences null. `list[myrecord]` survived it -
copy-in on a record retains its leaves, and retaining null is harmless - and
`list[list[int]]` segfaulted. One shape passing is not evidence for another.

**The read direction streams, and reader obligation 9 still holds in full.** The
maintainer chose streaming over buffering and asked whether a corrupted payload
could simply be freed. It can, and the refinement makes the guarantee stronger
rather than weaker: the walk reconstructs into a TEMPORARY of the destination's
type and the language commits it only on `BUCLE_IO_OK`, destroying it through
the type's own ARC witness otherwise. *A failed load leaves its destination as
it found it* is exactly as true for a walked record as for a dense one, at the
cost of a stack slot rather than a payload buffer. `t974` proves it: a
`list[myrecord]` file loaded into a `list[string]` is refused, and the
destination is still empty. The write direction patches its frame - placeholder,
stream, seek back, patch from the walk's own totals - rather than measuring by
walking the value twice.

**`char` is the one scalar whose representation is not its encoding.** It is
outside the integer family, so it takes `bir_type`'s i64 arm and occupies eight
bytes where the format's CHAR is one. Every narrow integer is stored at its
declared width and matches; only this one does not. It moves through
`bucle_bud_walk_narrow`, and an ARRAY of `char` is therefore walked rather than
bulk-transferred. This was found by checking rather than by a failing test,
which is the only reason it is not a silent corruption.

**The streams widened with the predicate, which is how a real defect surfaced.**
The spec said `binwriter` reuses `savebin`'s transferability predicate, so its
record vocabulary widens with no second site. Widening the predicate alone made
semantics ACCEPT a walked record type that lowering could not emit - the call
produced nothing, the handle stayed uninitialised, and the program segfaulted.
The stream trio therefore grew walked complements too, sharing the stride and
footer-index bookkeeping with the bulk append so a reader locating record 40 000
need not know which entry point wrote it.

**Files changed** - `src/compiler/backend/runtime/fragments/bucle_bud_rt.c` (the
general descriptor tree, all 26 node codes, the walk cursor and its nine
primitives, the identity table, the depth guard, frame patching, and the walked
snapshot pair and stream trio), `src/compiler/lowering/ops/lower_ops.cpp` and
`include/bucle/compiler/lowering/ops/lower_ops.hpp` (the descriptor builder,
`BudRuntimeFns`, `impl_ensure_bud_witness`),
`languages/buchar/lowering/src/lower_ops.cpp` (the name block, the two
callbacks, bulk-versus-walk selection, and the temporary-and-commit protocol at
five surfaces), `languages/buchar/sem/src/json_hooks.cpp` (the widened
predicate), `src/compiler/backend/runtime/bucle_abi.json` and
`runtime_fragment.cpp` (six changed signatures, fifteen new symbols),
`tests/runtime/runtime_abi_baseline.json`, new cases
`t974_bud_general_aggregate` and `t975_bud_walked_stream`, updated cases `t942`
and `t949`, `docs/references/architecture/bud_format_reference.md`,
`docs/todo.md`, `docs/done.md`, and the phase index.

**Generated files regenerated** - `bucle gen --language buchar` and
`bucle submit --language buchar --what all` (66 files) for the semantic package,
which embeds `buchar_sem.json` verbatim. All three languages were regenerated
before the first Dev build of the phase, as policy requires. Scoped BUCHAR
generation is idempotent and all 66 indexed files match the stable tree.

**Validated** - Dev release build clean with no warnings. BUCHAR compile parity
954/954 hardcoded and dynamic; BUCHAR frontend parity 2/2; PASCALLI compile
parity 101/101; BUBAS compile parity 17/17. Runtime fragment audit passes and
the ABI baseline was re-harvested (450 symbols). Both new cases carry
`expect_heap_balance`, pass it in both execution lanes, and were additionally
built to a native `.exe` with `--heaptrc` and run from a shell - exit 0 and no
finding - because the harness cannot see a teardown crash through `subprocess`.
The widened vocabulary was exercised shape by shape before any case was written:
bare scalar, heap `string`, record of mixed leaves, tuple, static array of
`string` inside a record, `list[string]`, `list[myrecord]`, `list[list[int]]`,
`set[string]`, `dynarray[record]`, and a stream of each.

**Remaining risk** - three obligations the roadmap named are unmet, and they are
carried in `docs/todo.md` rather than closed here. DG-1-18-J1's identity table
and J2's depth guard are implemented and wired but **unexercised**: BUCHAR
appears unable to construct a shared or cyclic ARC graph at all, because
collection copy-in deep-clones a collection leaf, so neither can carry a test
today and the back-reference encoding is correct by inspection only. The dense
fast path has **no performance case**; it is preserved structurally by a
compile-time selector and by the 1-18B suite passing unchanged, which is weaker
than what was asked for because the failure mode is silent and gradual. And the
schema-mismatch diagnostic names no field: the structural comparison computes
which node first disagrees and the descriptor carries the names to say so, but
`io_status` is a category with no message channel, so a surface for it is a
later phase's. Separately, `print(pairs[1][0])` on a list of tuples emits
nothing at all rather than diagnosing - tuples are destructured, not indexed -
which is a pre-existing front-end gap this phase tripped over and did not fix.
