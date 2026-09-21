<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/1-24 - inline aggregates reach every consumer that copies them

**Commit:** `ed243616` (2026-09-01)

Four defects, one question: where does a bulk copy of an inline aggregate get
its source, and who owns what it copied. The phase began at the reported symptom
and the survey it invited turned up three more, two of them worse than the one
that was reported.

**The reported defect.** A record- or tuple-typed record-constructor field is
bulk-copied from the argument's address, and `impl_buchar_lower_record_construct`
resolved that address from the argument's exposed lvalue address alone, falling
back to its SSA value. A constructor temp, a member access, and a subscript each
expose an address; a plain named variable exposes none. `Outer(inner=bound)`
therefore handed the MemCopy the loaded struct value, and BIR verification
rejected it as `memcpy/memmove source must be a pointer` - while
`Outer(inner=Inner(...))` at the same position succeeded, which is what kept the
gap narrow enough to survive.

The address now falls back to the argument symbol's slot before it falls back to
a value, which is the order `impl_copy_aggregate` has always used for a
declaration initialiser. That is why `var c: Inner = b;`, a tuple element, a list
element, and an `array` literal element all already copied a named record
correctly: every one of them routes through the core helper. Only the record
constructor hand-rolled its own resolution, and it omitted the middle step.

**The field default.** The DEFAULT arm of the same function resolved the source
the same way and had no value fallback at all, so a named record default emitted
no copy whatsoever: `type Outer = record: inner: Inner = base; ::` left the field
reading stack garbage and printed it, with no diagnostic and exit 0. Both arms
now call one helper, `buchar_aggregate_lvalue_address`, which states the order
once.

**A by-value call result.** The first fix was validated by reading the other
`C.addr` sites rather than by exercising them, and it was incomplete. A record
returned by value from a call has no storage at all - neither an exposed address
nor a symbol slot - so `Outer(inner=make_inner())` still reached the same failed
verification, and `(make_inner(), 9)` as a tuple-literal element declined
silently and read back as zeroes. Such a result is spilled into a temp, by
`buchar_inline_aggregate_source_address` wrapping the lvalue step. The two steps
cannot be collapsed: a Record or Tuple lvalue publishes its ADDRESS as its value
too, so consulting the value first would spill a pointer and copy the pointer.

**Returning a sub-object.** That same address-only convention broke the return
path in the other direction. `impl_buchar_lower_return` read the published value
and handed it to the by-value struct return, so `return r.field;`, `return a[i];`
and `return l[i];` returned the field POINTER: the caller read it as the
aggregate's first field. A POD record answered a stack address as an `int`; an
ARC record printed raw memory where a `string` belonged. The guard tested whether
a value had been published, which for these shapes is the wrong question - the
storage is what matters, so a Record or Tuple result now resolves the storage
first and loads from it. A whole variable, a constructor and a call result all
worked before and still take the same load.

**An ARC aggregate call result was never owned.** The last defect is not an
addressing bug and was found only because the probe matrix ran every combination
under `--heaptrc`. `arcOwnedResults` registers an owned call result so the
statement boundary can release it, and core carries two arms of it: a top-level
ARC pointer, and an aggregate returned through a hidden destination. A Record or
Tuple falls between them - returned by value, so there is no destination to
register, and not itself an ARC pointer, so the pointer arm declines it - yet the
callee's `return` copied one owning reference into each of its ARC leaves.

Nothing released those. A consumer that MOVES the struct stayed balanced, which
is what hid it; a consumer that COPIES IN never could, because there was no
registration for the drain to find. `list[T](f())`, `l.append(f())`, `[f()]`,
`m.put(k, f())`, `r.field = f()`, `a[i] = f()`, `l[i] = f()` and an `own`
parameter each leaked one reference per ARC leaf on every call. The result now
gets the storage the contract needs: spilled to a temp, published as the call's
address, and registered. Every consumer was already prepared - `impl_copy_aggregate`
and the core aggregate-assignment arm both withdraw an unborrowed aggregate
source, and a container's staging buffer deliberately leaves it registered so the
drain releases it after the runtime has copied it in. It is registered in the
BUCHAR wrapper rather than beside its two siblings in core because the drain
dispatches through the per-type ARC witness, and only the language can emit one.

**Method.** Reading the sites was not enough to find three of these four, so the
survey was made executable: 126 POD probes and 224 POD-and-ARC probes crossing
every producer shape (constructor, named `var`, `let`, `r.field`, `a[i]`, list
element, call result) with every consumer that copies an inline aggregate
(declaration, assignment, both constructor arms, tuple/array/dynarray/list
literals, list ctor/append, field/element/list-element assignment, assoc value,
`own` argument, return), each run under `--heaptrc`, and each ARC probe also
mutating the original afterwards to prove the copy independent. That is what
turned "roughly two dozen sites read `C.addr` directly" from a risk statement
into three failures and 21 confirmed-correct sites.

**Files changed** - `languages/buchar/lowering/src/lower_ops.cpp` (two new source-
address helpers, the two record-construct arms, the tuple-literal element arm,
the return path, and the call-result registration), three new compile cases
`t971_record_construct_named_aggregate_argument`,
`t972_return_aggregate_sub_object` and
`t973_arc_aggregate_call_result_ownership`, `docs/done.md`, `docs/todo.md`, and
the phase index.

**Generated files regenerated** - none required: the changed source is
handwritten and appears in no `generated_files.json` record. All three languages
were nevertheless regenerated before the first Dev build of the phase, as policy
requires, because `out/generated/` is untracked and per-worktree. Scoped BUCHAR
generation was idempotent across two cycles and all 66 indexed files matched the
stable tree.

**Validated** - Dev and Stable release builds both clean. BUCHAR compile parity
952/952 (hardcoded and dynamic) on Dev, BUCHAR compile hardcoded 952/952 on
Stable, BUCHAR frontend parity 2/2. PASCALLI compile parity 101/101; BUBAS
frontend 15/15 and compile 17/17. Runtime fragment audit 47/47 externals resolve
under JIT; the runtime ABI baseline agrees, as the phase adds no symbol. Both
probe matrices pass complete (126/126 and 224/224). All three new cases carry
`expect_heap_balance`, pass it in both execution lanes, and were additionally
built to a native `.exe` with `--heaptrc` and run from a shell - exit 0 and no
finding - because the harness cannot see a teardown crash through `subprocess`.

Every defect was reproduced against an untouched build before it was fixed: the
two constructor shapes and the tuple element as `memcpy/memmove source must be a
pointer` or as silent zeroes, the named default as a printed `1884931767079`, the
sub-object returns as a printed stack address, and the eight leaking call-result
positions as `HEAPTRC: memory leak: 4 block(s)` reproduced identically on the
pre-patch binary, which is what established them as pre-existing rather than as
this phase's regressions.

**Remaining risk** - the ARC call-result registration is the change with the
widest blast radius: it gives a call node an address it did not have, so every
consumer that resolves a source through `C.addr` now sees one, and a consumer
that moved the leaves without withdrawing the registration would double-free
rather than leak. The two suites and both matrices are the evidence that none
does, and the heap lane names an over-release as well as a leak, but the argument
is empirical rather than structural - no single site enumerates the consumers
that must withdraw. Two smaller gaps stay open. A `set[T]` of an ARC-owning
record was not probed, because its key rules reject the element types used here.
And a record field name that collides with a later top-level variable is rejected
as "use of '<name>' before its declaration", which the probe generator worked
around by renaming; that is a pre-existing quirk of the unknown-identifier check,
unrelated to this phase and not investigated.
