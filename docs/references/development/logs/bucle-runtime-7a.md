<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCLE/RUNTIME-7A - typed, aliasing-classified kernel pointers

**Commit:** `bf6e945f` (2026-08-21)

First slice of BUCLE/RUNTIME-7, and the one the campaign had already written
down as owed: `buchar_linalg_rt.c` was the single fragment that could not
include its own generated header, so DG-RT-C held everywhere except the kernels
it matters most for. `runtime_abi.schema.json` gains a typed buffer spelling -
`buf:[const ]E[ restrict]`, plus `buf:E*` for the two allocating sparse kernels'
out-parameters - and all 25 linear-algebra entries in `buchar_abi.json` are
retyped from `ptr`/`aN` to real element types and real parameter names. The
generated prototypes now say `double* restrict` and `const int64_t*` where they
said `void*`, the fragment includes `buchar_rt_abi.h`, and a drift between
description and definition is a compile error rather than a comment.

**DG-RT-F is resolved at per-parameter granularity, and the split is measured
rather than asserted.** A blanket `restrict` was rejected on a fact: `sparse.bu`
already calls `scale_into(f, d, ref d)` as both `_scale_inplace` and `_clear`,
so it would have made shipped standard-library calls undefined. Compiling the
fragment with and without the qualifiers, `matvec_f64` sheds ten overlap-check
pairs, `outer_f64` and `transpose_f64` four each, and `axpy_f64` and
`hadamard_f64` are byte-for-byte unchanged - the elementwise kernels keeping
exact overlap legal is the point, not an oversight.

**The harvested baseline did not move.** LLVM pointers are opaque, so every
`buf:` flavour erases to the same `ptr` and no signature changed; the audit
reports 244 described symbols against the unchanged 242-symbol baseline. The one
correction is `spadd`/`spmm`, described as returning `u32` where they return
`int` - `i32` is the honest spelling and erases identically. `restrict` reaches
the optimizer through the *definitions*, which is where it takes effect, so the
speed is bought without an ABI revision.

DG-RT-F/G/H/I/J are recorded in `docs/references/phases/bucle-runtime.md` beside
A-E, and RUNTIME-7 is restaged there as ten slices, widened past its original
three bullets by two classes of gap the 7-2A review measured: the kernel
boundary is the one place in BUCHAR that writes a whole buffer with no bounds
check, and the contract stopped at linear algebra while the seventeen elementary
functions bypass the fragment mechanism entirely.

**Files changed** - `docs/references/architecture/runtime_abi.schema.json`,
`src/gen/gen_runtime_abi.py`, `tests/runtime/check_runtime_abi.py`,
`languages/buchar/runtime/buchar_abi.json`,
`languages/buchar/lowering/runtime/buchar_linalg_rt.c`, plus
`docs/references/phases/bucle-runtime.md` and `docs/todo.md` for the gates and
the staging.

**Generated files regenerated** - the ABI headers are build artifacts and are
rebuilt by the `bucle_runtime_abi` target; no indexed language product changed,
so no submit step is involved. `docs/references/development/phase_index.md` was
already stale before this slice - the committed file records `9f375aa6` where
the generator produces `711749a5`, the DOCS workflow being unable to record the
hash of the commit that records it - and this regeneration corrects that line.

**Validated** - both release presets built. BUCHAR compile parity 780/780,
PASCALLI 99/99, BUBAS 15/15, all with 0 failures. Runtime ABI audit OK against
the unchanged baseline; `bucle run --check-runtime-fragments` resolves 21/21
externals under JIT; the fragment CRT-surface audit holds; regeneration
idempotence OK across all three languages; `validate_agent_docs.py` OK;
`git diff --check` clean.

**Remaining risk** - none in slice scope. The aliasing classes are a contract the
C compiler enforces on the fragment but not on callers, so a future kernel added
with `restrict` and called with an aliased destination would be undefined
behaviour that nothing detects; 7-B's extent check is the natural place to add a
caller-side assertion if that becomes a real risk. The nine remaining slices are
unstarted, and the three critical defects the review found - unchecked
destination extents, `norm` answering 0.0 for an all-NaN vector, and `_clear`
multiplying by zero - are still live, owned by 7-B and 7-D.
