<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCLE/RUNTIME-7E - the workspace ownership convention

**Commit:** `aa0d7e89` (2026-08-22)

Closes the first of the three bullets RUNTIME-7 was written with: who allocates
a kernel's scratch, who frees it, and how a kernel-allocated buffer crosses into
ARC ownership. `bucle_rt_workspace.h` states it, and the two kernels that already
allocate are re-expressed onto it so it is a contract rather than a precedent.

**What the precedent actually cost.** `buchar_linalg_spadd_f64` and
`buchar_linalg_spmm_f64` each hand-rolled the convention: three or five
`bucle_rt_alloc` calls, a null test, and a free list written out by hand on every
failure path - two of them in `spmm`, naming different pointer sets, the second
being a five-pointer set mixing scratch with results and correct only as long as
nobody added a sixth. `spadd` also sized its buffers with an unchecked
`(size_t)(m + 1) * sizeof(bu_i64)`, from an `upper` that is itself the sum of two
indices. That does not scale to a supernodal Cholesky, which wants seven or eight
blocks and whose interesting failures - singular at column k, not positive
definite at column k - happen in the middle of the computation rather than at its
start.

**Three properties, each replacing something written by hand.** A request is
sticky-failing, so a kernel asks for its blocks in a row and tests once rather
than testing each with its own cleanup. Scratch and result are distinguished at
request time by which door was called, not at cleanup time by remembering which
is which. And every exit runs through exactly one terminator: `abort` frees the
whole table whatever the flags say - so a failed kernel leaves its out parameters
null and nothing half-built, which is what lets the caller trap on the status
instead of adopting a partial result - while `commit` frees the scratch and
releases the rest. `abort` returns the status it is given, so the pairing is
visible inside the `return` at every exit.

**The handover rule constrains the layout.** A released block is plain allocator
memory - no header, no offset - so the pointer reaching
`buchar_sparsematrix_adopt` is the pointer the ARC destructor hands to `free`.
That rules out the more compact intrusive list of block headers, which would give
ARC a pointer past the start of its own allocation. It is also why the case that
tests it is a case that *releases* results rather than one that reads them.

**Measured: no ABI at all.** Every door is `always_inline`. The fragment defines
the same 25 symbols as before, leaves the same two undefined (`malloc`, `free`),
the emitted import table is the same 49 entries, and the runtime ABI baseline
stays at 248. That was the deciding property at the gate. The alternative put on
the table - the same semantics as six exported BUCLE runtime symbols - buys one
out-of-line definition instead of an inlined copy per exit path, for two callers
today, at the price of six baseline entries and six hand-maintained names in
`buchar_runtime.cpp`'s symbol vector, where an omission fails only at run time.

**The argument for exporting turned out to be about something else.** It was that
a solver could hold a workspace across iterations. That is decided by where the
struct is *stored*, not by how the doors are linked: a kernel taking
`bucle_rt_workspace*` reaches inline doors identically, and lowering already
allocates and mirrors a struct of exactly this kind in the entry block for
`bucle_rt_status`. For the Krylov family, whose loop is in `sparse.bu` rather
than in C, it would have to become a value the surface language holds and ARC
releases - `DG-5-D`'s to spell. Nothing here forecloses either shape.

**Two real defects closed on the way, both in sizing.** A negative extent - how
an overflowed index sum arrives - and a byte count that would wrap `size_t` are
now ordinary sticky failures reported as `ALLOCATION_FAILED`, where `spadd`
previously multiplied without checking. And the `upper > 0 ? upper : 1` each call
site used to spell moved into the door, so a zero-length request still yields a
distinct freeable pointer: an empty result stays an ordinary result rather than
three nulls the adopt path and the destructor would each have to special-case.

**Files changed** - `src/compiler/backend/runtime/fragments/bucle_rt_workspace.h`
(new), `languages/buchar/lowering/runtime/buchar_linalg_rt.c`, `CMakeLists.txt`
(the fragment build's header dependency), `AGENTS.md` and `CLAUDE.md` (the
fragment's permitted header set, which the sentence had already outgrown at 7-C),
plus `docs/references/phases/bucle-runtime.md` and `docs/todo.md`.

**Generated files regenerated** - none. No canonical description, grammar or
template changed, so `buchar_rt_abi.h` and the semantic products are unchanged;
regeneration idempotence and Dev/Stable equivalence were run to confirm it rather
than assumed.

**Validated** - both release presets built. BUCHAR compile parity 799/799 and
frontend 2/2, PASCALLI 99/99, BUBAS 15/15, 0 failures, no golden churn in the
existing cases. Runtime ABI audit OK, 250 described against an unchanged
248-symbol baseline; `--check-runtime-fragments` 21/21 under JIT; runtime
ownership invariant holds; fragment CRT-surface audit holds; regeneration
idempotence OK and Dev/Stable equivalence holds for BUCHAR's 66 indexed files;
`validate_agent_docs.py` OK; `git diff --check` clean. The fragment bitcode was
read directly: no `bucle_rt_ws_*` symbol survives, which is the inlining claim
checked rather than asserted.

**Cases t814-t818.** `t814` and `t815` are behaviour preservation for the two
kernels through the four merge shapes and through Gustavson's two passes, `t815`
also pinning that a row gathered out of order is still emitted ascending. `t816`
is the empty result from both kernels, including the product's, where the
zero-length request is made only after a non-empty one has already succeeded, and
it feeds an empty result back in as an operand. `t817` puts several workspaces
alive in one statement and then in a loop. `t818` is the handover rule, released
three hundred times across a call boundary, because a released block is only
observably right when something frees it. Every expected value was computed from
the algorithm before the goldens were written, and all five matched on the first
run.

**A defect found while validating, outside this slice.** An ARC collection
temporary produced by a linear-algebra operator and consumed as an operand by
another operator in the same statement is never released. `(a + b) + b` leaks the
inner sum - four blocks for `sparsematrix`, three for a dense `matrix` - while
the flat `a + b` in the next statement is balanced, and nested string
concatenation is balanced, which places it in lowering's linalg operator arm
rather than in ARC or in the kernels. It was measured identically on a compiler
rebuilt from the committed 7-D kernels, so it predates this slice. The cause is
located: `buchar_lower_linalg_binary` never registers its result with
`noteArcTemp`, which every collection constructor in the same file does, so a
bound result balances and an unbound one has no owner. Not fixed here - it spans
every collection-returning linalg operator, dense and sparse alike, which is
wider than the kernel boundary this slice owns - and scheduled as `BUCHAR/1-20`,
behind `BUCLE/HARN-4` for the heap-balance channel a regression test needs.

**Remaining risk** - the failure paths still have no fault injection. `abort` is
reached only by an allocation that fails, a wrapped byte count or a full table,
and no harness door produces any of the three, so the atomicity claim is argued
from the code and from the success paths rather than executed. That is 7-C's gap
restated, now with more code behind it, and it is scheduled as `BUCLE/HARN-5`
over a fault-injecting variant of HEAPTRC's redirect pass. `BUCLE_RT_WS_CAPACITY` is 16 against
`spmm`'s five, and exceeding it is a checked `ALLOCATION_FAILED` rather than
corruption - but a kernel that wants more blocks than that gets a misleading
category, and nothing warns at compile time. The convention has one consumer
family; whether it survives contact with a real factorization is what the first
direct-solver phase will find out.
