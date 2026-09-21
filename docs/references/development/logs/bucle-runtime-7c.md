<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCLE/RUNTIME-7C - the kernel status channel and the reporting policy

**Commit:** `fac16e17` (2026-08-21)

Resolves DG-RT-D and pins the reporting policy RUNTIME-7 owed, closing the
defect the campaign was argued from: `buchar_linalg_spadd_f64` and
`buchar_linalg_spmm_f64` returned a bare `int` whose 0 could not distinguish an
allocation failure from a numerical one, and lowering discarded it entirely.
The null out-parameters an allocation failure leaves behind were adopted into an
ARC sparsematrix, so exhausting memory in `a + b` produced a **silently empty
result** in the shipped compiler. Both kernels now return a `bucle_rt_status`
carrying a category and a position, and lowering traps on any non-zero category.

**DG-RT-D is amended, because on this target its three options are one option.**
The gate approved "a small return struct" and rejected both "a packed integer"
and "an out-parameter struct" on the grounds that they cost the same at the ABI
level. Measuring what each actually compiles to at the fragment's own flags and
triple shows the distinction does not exist here: a returned struct over eight
bytes *is* the rejected out-parameter struct - `void @f(ptr sret(%struct.st),
i64)` - and one at eight bytes or under *is* the rejected packed integer -
`i64 @f(i64)`, both fields in RAX. There is no LLVM-level struct return on
`x86_64-pc-windows-msvc` at all, and which of the two rejected forms a C author
gets is decided by the field widths alone. What survives is the gate's real
content, which was never about the ABI: the kernel author writes named fields
instead of hand-rolling sentinel overloading. The maintainer chose the 16-byte
form with a 64-bit position - a position is a BUCHAR index, and BUCHAR indices
are 64-bit - so the pair returns in memory.

**The reporting policy keys on the call site, not the category.** A kernel
reached through an operator or a plain builtin traps, because `let c = a * b;`
has nowhere to put a status and `DG-5-D`, which governs how options and results
are eventually spelled, is still open. A kernel reached through a builtin
declared to return `numerical_status` returns it and never reaches the trap.
Keying on the category was rejected for making the surface incoherent: under an
operator a "recoverable" category would have to trap anyway, so the category
would not in fact be deciding. `ALLOCATION_FAILED` therefore has no counterpart
in BUCHAR's `numerical_status`, a program having no answer to out-of-memory.

**`status` is the one spelling whose C and LLVM forms differ in shape.** Three
places perform the identical rewrite - drop the return to `void`, prepend one
pointer parameter: `gen_runtime_abi.py` when it emits the declaration,
`check_runtime_abi.py` when it builds the expected signature, and lowering when
it emits the call. A fourth had to change before the description could express
it at all. The harvester's attribute table predates `sret` and left
`dead_on_unwind`, `writable` and `sret(T)` in the harvested signature; worse,
`T` is not stable across the corpus, the same kernel harvesting as
`sret(%struct.bucle_rt_status)` where the fragment's named type survived and as
`sret({ i32, i64 })` where the linker unified it with lowering's anonymous
literal - one ABI counted as two divergent signatures. Both are normalized away.

**Nothing in C++ restates the category vocabulary.** Lowering knows exactly one
value from `bucle_rt_status.h` - that success is zero - and passes the raw pair
to `buchar_linalg_status_error`, which owns the mapping to text. There is no
category table on the compiler side, so there is none to drift.

**Verified against the emitted artifact, not only the sources.** The compiled
fragment and the emitted call are both `void(ptr, ptr x10, double, i64)`; the
program module holds one definition under one name, with no rename and no
bitcast, and the LLVM linker unified `%struct.bucle_rt_status` with lowering's
`{ i32, i64 }` - which is the proof the two layouts agree rather than merely
being intended to. The failure path is unreachable from any BUCHAR program, so
it was exercised by temporarily injecting an allocation failure into `spadd`,
rebuilding, and running both paths: JIT and static link each reported
`runtime error: '+' ran out of memory building the result at 7` and exited 1.
The position arriving intact is the part that matters - a wrong return shape
would corrupt the second field, not the first. The injection was reverted and
the compiler rebuilt before validation.

**A stack-exhaustion defect found on the way, and fixed.** The five
out-parameter slots this helper allocates sat in the expression's own block
rather than the entry block - the one site in BUCHAR lowering that did, against
roughly twenty in the same file that use `alloca_ty_hoisted`. A plain alloca in
an expression's block is *inside the loop* when the expression is, so

```buchar
for i in range(n):
    let s: sparsematrix[float, 3, 3] = p + p;
```

grew the stack by a set of slots per iteration and exhausted it, dying between
1e3 and 5e4 iterations at `-O 0` and `-O 2` alike - the optimizer does not hoist
a non-entry alloca. Dense operators were unaffected, which is what made the
defect narrow enough to fix here rather than gate on: it belonged to this one
helper. It predates 7-C by four slots and was found because 7-C added a fifth.
Hoisting them fixes it - the slots are written by the call and read immediately
after, so one set shared across iterations is what they always wanted - and the
same loop at two million iterations now completes with the right answer. This is
outside the slice specification and is reported as a deviation rather than
folded in silently; the alternative was to leave a crash in the loop-over-sparse
pattern the campaign exists to serve, having just made it measurably worse.

**Files changed** - `src/compiler/backend/runtime/fragments/bucle_rt_status.h`
(new; the layout and the category vocabulary),
`docs/references/architecture/runtime_abi.schema.json`,
`src/gen/gen_runtime_abi.py`, `tests/runtime/check_runtime_abi.py`,
`tests/runtime/harvest_runtime_abi.py`,
`languages/buchar/runtime/buchar_abi.json`,
`languages/buchar/lowering/runtime/buchar_linalg_rt.c`,
`languages/buchar/runtime/buchar_rt.c`,
`languages/buchar/lowering/src/lower_ops.cpp` (the status channel and the
alloca hoist), `CMakeLists.txt`, and
`tests/runtime/runtime_abi_baseline.json`, plus
`docs/references/phases/bucle-runtime.md` and `docs/todo.md`.

**Generated files regenerated** - the ABI headers are build artifacts rebuilt by
the `bucle_runtime_abi` target; no indexed language product changed, so no
submit step is involved. The baseline is re-recorded and the diff is exactly
three entries: the two kernels moving from `i32(...)` to `void(ptr, ...)`, and
`buchar_linalg_status_error` as `void(ptr, i32, i64)`, 243 symbols to 244.

**Validated** - both release presets built. BUCHAR compile parity 787/787,
PASCALLI 99/99, BUBAS 15/15, all 0 failures and no golden churn. Runtime ABI
audit OK, 246 described symbols against the re-recorded 244-symbol baseline, and
the "symbol carries more than one signature" warning this slice first produced
is gone. `--check-runtime-fragments` 21/21 under JIT; runtime ownership
invariant holds; fragment CRT-surface audit holds; regeneration idempotence and
Dev/Stable equivalence OK; `validate_agent_docs.py` OK; `git diff --check`
clean.

**Remaining risk** - no test case is added, and for two different reasons, one
of which is a real gap. The status trap cannot be provoked from a BUCHAR program
at all, so its message is covered only by the injection probe described above;
making it testable needs a fault-injection door, which is a decision this slice
did not have and did not take. The alloca hoist, by contrast, *is* testable and
has no case only because 7-C was assigned no test-case numbers - a regression
there would be silent and the loop would start crashing again. The success
path is regression-covered by the existing sparse operator cases. The call site
carries no `sret` attribute - BIR has no channel for parameter attributes - which
is ABI-correct on this target, where the attribute only adds that the callee
also returns the pointer in RAX and the caller ignores it, but it would need
revisiting for a target whose struct return is not memory-based. Five of the
seven categories have no producer yet: they exist for the direct solvers 7-E
onward, and until one exists only `ALLOCATION_FAILED` is ever emitted.
