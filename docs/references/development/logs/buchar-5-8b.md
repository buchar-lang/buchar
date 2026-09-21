<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/5-8b - linear-algebra operators, kernel builtins, and dimension propagation

**Commit:** `f7cba2d9` (2026-08-13)

The algebra over the types 5-8a introduced, plus the first numerical library
written in BUCHAR itself. Gates DG-5-X, DG-5-Y and DG-5-Z were resolved
2026-08-11; DG-5-Y was **amended mid-phase** (below).

**`*` is contraction, uniformly (DG-5-Y amended 2026-08-13).** The resolved gate
declined `v*w` as ambiguous, citing NumPy. That rationale did not survive
implementation: NumPy's defect is that its `*` is *elementwise* while `@` is the
product, so `*` is inconsistent with itself; contraction has no such
inconsistency, and the ambiguity was an artefact of leaving `*` underspecified.
One rule now covers every rank pair — contract the left operand's last axis with
the right operand's first, and the result rank is what remains:

```text
u * v  rank1 . rank1 -> scalar    A * v  rank2 . rank1 -> vector
v * A  rank1 . rank2 -> vector    A * B  rank2 . rank2 -> matrix
```

The amendment closed a second gap the four-arm formulation had left open (`v*A`
was rejected) and made the hook smaller, not larger. MATLAB/Julia disambiguate
with a transpose, which BUCHAR structurally cannot do — a rank-1 `vector[T,n]`
carries no row/column orientation — which is precisely why the outer product
needs a spelling of its own. `outer(a,b)` serves until the `><` infix operator
lands as **5-25**, split out because a new lexer terminal renumbers the token
table and breaks the 12 error goldens embedding `id=NNNN`.

**Kernels are C compiled to embedded bitcode, not hand-emitted IR.** After a
deployment analysis (the maintainer's concern was shipping weight), the kernels
are authored in `languages/buchar/lowering/runtime/buchar_linalg_rt.c`, compiled
to LLVM bitcode by the build, embedded in the compiler as a byte array, and
linked into each program module by `materializeBucharLinalgRuntime`. Measured
cost: **+31 KB on a 122 MB binary (+0.026%)** and **nothing shipped alongside the
executable** — far below the ~2% first estimated, because LLD already pulls in
BitReader. `bucle run` (ORC LLJIT, no link step) works unchanged because the
definitions land in the module itself.

An unanticipated benefit decided the design retroactively: `installHeapTracking`
is a *module* pass, so `--heaptrc-trace` names the C kernels in leak backtraces
(`at buchar_linalg_spmm_f64`). The rejected static-archive route would have been
**invisible** to heaptrc, and `spadd`/`spmm` are the only allocating kernels.

The kernels take raw buffers and extents and know nothing of ARC or of the
payload structs; lowering extracts the buffers and owns every allocation. That
boundary keeps the struct layout stated once and every refcount decision in one
place. `buchar_sparsematrix_adopt` wraps the CSR buffers `spadd`/`spmm` return —
deliberately not built on `sparsematrix_new`, which callocs a rowOffsets array of
its own and would leak.

**Three pre-existing defects surfaced by writing real library code**, all fixed
here because each blocked the phase and none had a test:

1. **A collection local initialized from a *parameter* aliased it** instead of
   deep-copying (core `impl_dynarray_value_from_init`, plus BUCHAR's own
   `arc_init_is_borrowed`). `SymbolKind::Parameter` was absent from the borrowed
   predicate, so a parameter was treated as an owned rvalue and moved. The callee
   mutated the caller's data through what reads as an independent copy. This is
   what made CG segfault: `var r = b; var p = b;` aliased, and the first update
   freed the shared buffer. Affects `dynarray`, `list`, `set`, `string`.
2. **`float(<int>)` failed IR verification.** `CastFloat` assumed a *string*
   argument unconditionally, unlike the `CastStr` arm directly below it which
   already dispatches on type. Only `float(input())` was ever exercised.
3. **`sqrt(<quantity>)` silently dropped the dimension.** Its half-power branch
   looked up `resolvedCall` under the *callee* node, but that map is keyed on the
   *call* node, so the branch never ran and the table's `float` stood.
   `t110_dim_sqrt` never calls `sqrt()` — it tests `^(1/2)`.

Defect 3 and one of my own bugs share a root: **`resolvedCall` is keyed on the
call node, `resolvedSymbol` on the callee.** Getting it wrong fails silently — no
diagnostic, the node's type simply never set.

**Files changed**

- `include/bucle/compiler/sem/builtin.hpp`: six `BuiltinKind` values.
- `src/compiler/sem/helpers.cpp`, `src/compiler/sem/ops/sem_ops.cpp`: the two
  core name/kind mapping sites of the seven-site builtin path.
- `src/compiler/lowering/ops/lower_ops.cpp`: `Parameter` added to the borrowed
  predicate; `CastFloat` dispatches on argument type.
- `languages/buchar/sem/src/json_hooks.cpp`: `hook_buchar_linalg_binary_op`,
  `hook_buchar_linalg_call_type`, the quantity hook's collection decline, the
  `sqrt` key fix.
- `languages/buchar/sem/include/.../json_hooks.hpp`, `buchar_sem.json`.
- `languages/buchar/lowering/src/lower_ops.cpp`: operator arms, builtin
  emission, `buchar_linalg_alloc_result` (sizes results from **runtime** extents
  — the declared extent of a parameter cannot be trusted), `arc_init_is_borrowed`.
- `languages/buchar/lowering/src/buchar_runtime.cpp`: `materializeBucharLinalgRuntime`,
  `buchar_sparsematrix_adopt`.
- `languages/buchar/lowering/runtime/buchar_linalg_rt.c`, `embed_bitcode.py` (new).
- `languages/buchar/stdlib/linalg.bu`, `sparse.bu` (new).
- `CMakeLists.txt`: bitcode compile + embed rules, BitReader/Linker components.
- `docs/`: DG-5-Y amendment, phase spec, 5-25 spec (new), todo/done.

**Generated files regenerated** — `bucle gen --language buchar`; the two new sem
hooks verified present in the generated *hardcoded* `passes.cpp` in the correct
order, so both modes agree (P1/P6).

**Validated**

- `clang-cl-release (buchar/dev)` builds clean, zero warnings.
- BUCHAR compile **635/635 parity** (dynamic + hardcoded), from a 616 baseline;
  23 new cases `t640`-`t658`.
- PASCALLI compile 99/99, PASCALLI frontend 36/36, BUBAS compile 15/15, BUBAS
  frontend 15/15 — all parity, required because two fixes are in shared core.
- Regeneration idempotence clean; Dev/Stable equivalence 66 indexed files.
- Numerics verified by hand, not merely golden-compared: matvec, matmul, both
  contraction directions, SpMV, sparse add (pattern union), sparse matmul
  (Gustavson), all six builtins, and every solver's residual.
- No failures at any point.

**Remaining risk**

- **ARC temporaries leak**, as agreed at the outset. A `sparsematrix` leaks 4
  blocks (rowOffsets + colIndices + values + the ARC struct) whether built by the
  5-8a constructor or a 5-8b operator — measured linear in matrix count, so the
  operators add no disproportionate leak. Sparse ARC release is a **pre-existing**
  gap, not a regression; phase **1-11** owns it.
- **The builtins are dense-only.** A sparse argument is declined by name; sparse
  `transpose` in particular needs a CSR-to-CSC conversion that does not exist.
- **Mixed sparse/dense operands are declined** rather than silently densified
  (which allocates rows*cols) or compressed (which discards zeros). SpMV is the
  deliberate exception.
- **`A ^ n` remains deferred**, diagnosed as not-yet-implemented rather than as a
  permanent exclusion.
- **The `own`-parameter path now performs a redundant copy**: 5-12B Model B
  already copies in at the call site, and the borrowed-predicate fix clones again.
  Correct but not minimal; worth a look if it shows up in a profile.
- **Two language-surface warts the stdlib had to work around**, neither fixed
  here: `a == 0 or b == 0` does not parse (`or`/`and` bind *tighter* than
  comparison, so it reads as `a == (0 or b) == 0`), and a compound extent
  (`matrix[float, m + 1, n]`) does not parse — the latter is already recorded in
  5-20. Both are commented at their use sites in `sparse.bu`.
- **Signatures spell a rank marker**, e.g. `vector[float, 1]`, because
  compatibility is rank-only and there is no extent-free spelling. It reads
  poorly in a public library and may deserve its own phase.
- GMRES uses modified Gram-Schmidt with Givens rotations; Householder would be
  steadier on ill-conditioned systems.
