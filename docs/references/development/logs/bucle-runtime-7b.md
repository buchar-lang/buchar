<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCLE/RUNTIME-7B - the linear-algebra extent contract

**Commit:** `4dd15b6d` (2026-08-21)

Closes the hole the 7-2A review measured: the kernel boundary was the one place
in BUCHAR that wrote a whole buffer with no bounds check. `scale_into` with a
destination shorter than its source wrote past the end - silently for a small
overrun, fatally for a large one - while one line away `d[5]` on a two-element
vector reported `dynarray index 5 out of range [0, 2)`. Semantics rejects a
mismatch between two compile-time extents, but an extent is runtime state
(DG-5-P): `.resize()` changes one, and a `vector[float, 1]` parameter carries a
rank marker rather than a length, so both defeat the static rule. This is the
runtime conformance trap `buchar_linalg_extents_conflict` has always deferred
to.

**Nine sites, not one.** The survey found the same defect wherever a length is
derived from one operand and applied to another buffer, so the slice fixes the
family rather than the reported case: the four destination builtins
(`axpy`, `scale_into`, `hadamard_into`, `spmv_into`), the two read-side builtins
(`dot`, `hadamard`), and the operators - dense `+`/`-` per axis, dense `*` on
the contracted extent, sparse `+` on rows and columns, sparse `*` on B's rows
against A's columns, and `A * v` on the vector against the matrix's columns.
`norm`, `outer` and `transpose` derive nothing from another operand and are
untouched.

**DG-RT-H is right, for a better reason than it was argued with.** The gate
chose lowering over the kernel partly because a lowering-side diagnostic would
carry a source position "matching `buchar_dynarray_oob`" - and that is simply
wrong, because `buchar_dynarray_oob` carries no source position either; the
existing standard is an unlocated runtime message. The real reason is
structural: **some of these checks are impossible below the lowering boundary.**
`buchar_linalg_spmv` gathers `x[colidx[p]]` and is never given the matrix's
column count, so it cannot detect a short vector however much it wanted to, and
a dense product's contracted extent comes from the left operand, which the
kernel sees only as a length it was told. Lowering knows the operands' roles;
the kernel sees raw pointers. `buchar_linalg_extent_error` takes the operation
and the role as literals from lowering for the same reason.

**What it costs, measured rather than asserted.** The deterministic part:
**+101 instructions and +1 KB** in a representative numerical program, from
never-taken, well-predicted branches. The runtime part is not measurable: an
interleaved A/B of two compilers built minutes apart - identical but for the
check emission - put checks-*on* 8.5% ahead of checks-off across nine
alternating pairs, which cannot be causal and means the effect is under this
machine's noise floor of roughly +-10%. An earlier reading of "+25%" during
implementation was that same noise and is withdrawn. The result is unsurprising
on reflection: seven predicted branches per Krylov iteration against a loop
moving 112 KB through memory.

**Files changed** - `languages/buchar/lowering/src/lower_ops.cpp` (the
`buchar_linalg_require_extent` emitter and the nine call sites),
`languages/buchar/runtime/buchar_rt.c` (`buchar_linalg_extent_error`),
`languages/buchar/runtime/buchar_abi.json`, and
`tests/runtime/runtime_abi_baseline.json`. Added `t800` through `t806`.

**Generated files regenerated** - the ABI headers are build artifacts rebuilt by
the `bucle_runtime_abi` target; no indexed language product changed, so no
submit step is involved. The harvested baseline is re-recorded and the diff is
exactly one line - `buchar_linalg_extent_error` as `void(ptr, ptr, i64, i64)`,
242 symbols to 243 - which also confirms 7-A moved no signature.
`phase_index.md` picks up `RUNTIME-7A`'s landed commit hash.

**Validated** - BUCHAR compile parity 787/787, PASCALLI 99/99, BUBAS 15/15, all
0 failures, with no golden churn in the 780 pre-existing cases. Runtime ABI
audit OK against the re-recorded baseline; `--check-runtime-fragments` 21/21
under JIT; fragment CRT-surface audit holds; regeneration idempotence OK;
`validate_agent_docs.py` OK; `git diff --check` clean. Each of the nine sites
was additionally exercised by hand under `local/playground/buchar/` before the
cases were written, including the two paths that previously corrupted the heap.

**Remaining risk** - the trap message is now a golden in six cases, so rewording
it churns them. The checks are emitted per call and nothing hoists them out of a
loop, because `buchar_dynarray_dimension` is an opaque external call: if a
future measurement ever does show a cost, the fix is a cheaper extent read
rather than fewer checks, and it belongs with the 7-G speed work. The contract
is enforced on BUCHAR lowering only - a kernel called from anywhere else is
unguarded - which is what DG-RT-H chose and stays true while lowering is the
only caller. `buchar_linalg_extents_conflict`'s static rule is unchanged and
still passes a mismatch between two rank markers straight through to this trap.
