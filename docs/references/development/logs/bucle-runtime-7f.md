<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCLE/RUNTIME-7F - strided kernels and view operands

**Commit:** `0938bbec` (2026-08-22)

The largest measured item in the numerical stack, and the one slice of RUNTIME-7
that is a speed change rather than a contract change. Every rank-1 kernel now
carries an element stride beside each buffer it walks, and a rank-1 `view` is a
kernel operand and a kernel destination everywhere a `vector` is - so GMRES's
basis rows are worked on where they lie instead of being copied out one element
at a time.

**The measurement the slice was written from.** An element-by-element row copy
runs at 4.84-5.63 ns per element against 0.61-0.76 for `copy_into`, on 248M
moves. GMRES(30) at n=2000 spends about 1.11M bounds-checked element accesses
per outer iteration on basis-row copying, against 31 SpMVs of ~6000 nonzeros -
roughly half its runtime. Views do not make that copying cheaper; they delete
it, because `dot` and `axpy` read the borrowed row directly.

**Result, four builds run round-robin so machine drift hits all of them equally,
best of fifteen each, every one printing the identical 168.101:**

| build | best of 15 | |
| --- | --- | --- |
| pre-7F, element loops | 0.561 s | 1.00x |
| 7-F views, division still element loops | 0.163 s | 3.44x |
| 7-F views + `divide_into` | **0.134 s** | **4.19x** |
| 7-F views + reciprocal multiply (rejected) | 0.131 s | 4.30x |

The output is bit-identical because the reading loops that converted give `dot`
and `axpy` the same values in the same order, and the two writing loops became a
kernel that divides rather than one that scales by a reciprocal.

**Interleave, or do not quote a ratio.** A first pass measured the same two
builds at 0.511 s and 0.242 s, which moves the ratio from 2.1x to 3.4x purely on
when each run happened. Only the round-robin figures above are comparable, and
the earlier ones are recorded here because the difference is larger than most of
the effects this campaign has been arguing about.

**The design turns on one fact: a matrix row is stride 1.** That rules out the
obvious alternative, a parallel `_strided` kernel family with the contiguous
kernels left byte-identical, because a static "is this operand a view" dispatch
at the call site would send exactly the case this slice exists for down the slow
kernel. The guard is a runtime all-unit-strides test inside the kernel instead,
which is what BLAS spells `incx == 1`. It also saves sixteen baseline symbols
and sixteen more hand-maintained names in the fragment's symbol vector, where an
omission builds and links cleanly and fails only at run time.

**The guard costs the contiguous path nothing, and that is checked rather than
assumed.** The emitted `-O2` IR shows the fragment inlining at the call site with
the stride comparison folded away completely - the caller goes from the extent
check straight into the same vectorized loop it had before, with no `icmp` on a
stride anywhere in it. Measured: 0.175 s against 0.172 s on a copy-bound
program, and the GMRES program's import table is byte-identical before and after.

**Two kernels state an exception, each at the kernel that makes it.** `norm`
applies its stride unconditionally: three data-dependent branches per element
keep that loop scalar at every stride, so the index multiply is noise beside
them and a duplicated 25-line body would buy nothing. `outer` guards only its
inner operand - the outer one is read once per row, and its destination is never
a view at all, the outer product always returning a value lowering allocates.

**`divide_into`, the one builtin the slice adds.** GMRES normalises a basis
vector twice per restart cycle - `basis[0, j] = residual[j] / beta` and
`basis[i+1, j] = work[j] / next_norm` - and `scale_into` multiplies. `x * (1/b)`
is not `x / b` in binary64, so the cheap substitution would have traded the
solver's arithmetic for speed. `divide_into(v, s, ref d)` computes `d = v / s`
following the language's own `/`: IEEE for reals, truncating for integers, so
`divide_into(q, 2, ref r)` on `[7, 8, 9]` gives `[3, 4, 4]` exactly as `7 / 2`
gives 3. The argument order is the vector first, because the divisor is the
second operand of the division it names.

That the distinction is real rather than theoretical is checked in `t825`:
`divide_into(src, 3.)` and `scale_into(1./3., src)` disagree on one element of
six, and `fdiv` survives the -O2 IR. That it costs nothing is the table above -
the reciprocal build is 0.003 s faster, inside the noise.

**Recorded honestly, because it cuts the other way:** on this problem the
reciprocal is *not* observably different in the answer. The two agree to about
twelve significant digits, so deferring these loops - which is what this slice
first did - would have been safe in practice, and the justification given for
deferring them was stronger than the evidence then in hand. The kernel is right
anyway, because that agreement is a property of this problem rather than of the
method: near a tolerance boundary a last-ulp change moves an iteration count.

The dimension rule is the one thing `divide_into` does not share with
`scale_into`: scaling multiplies the two dimensions and dividing divides them,
so a `vector[meter]` over a `second` lands in `vector[speed]`.

**Where the surface stops, and why.** A rank-2 view is not a matrix operand: the
matrix kernels assume a contiguous row-major buffer, and a leading-dimension
contract is a different thing from a per-buffer element stride. The operators -
`*`, `+`, `-`, `><` - keep taking collections, so `axpby`, `matvec`, `matmul`,
`transpose` and `spscale` carry no stride at all. `col >< row` is declined by
name while `outer(col, row)` accepts the same two operands; `t824` states that
boundary rather than leaving it as a gap someone rediscovers.

**The one place lowering had to learn a real distinction.** A `ref` argument
naming a vector lowers to the address of the caller's ARC handle and has to be
loaded to reach the payload; a `ref` argument naming a view is already the
descriptor's address, and loading there would read field 0 and silently discard
the shape and the stride. `buchar_linalg_vec` is where the two kinds meet and
the only place that knows they differ - every call site below it emits one call
against one `{ data, stride, length }` triple.

**A defect fixed alongside, because this slice made it reachable.** A
`ref v: view[T, n]` parameter resolved to the reference slot rather than to the
descriptor. It looked like a design restriction - a view usable only as a plain
parameter - but `DG-5-S` considered an escape restriction ("locals and
parameters only") as its Option 3 and explicitly rejected it, choosing unchecked
lifetime, so no such rule was ever intended.

The cause is one omission in the view descriptor resolver, which every view site
funnels through. The subscript path unwraps the Reference *type* so the view
branch fires, but `slots[sym]` for a `ref` parameter is the reference slot - an
`alloca ptr` holding the caller's descriptor address - and it was never
dereferenced. So field 0 read the descriptor's own address as if it were `data`,
and field 2 read sixteen bytes past an eight-byte alloca, the garbage there
scaling the element offset. It faulted rather than corrupted, which is luck.

The comment beside that unwrap records why the omission looked right: for `ref a:
array[T, n]` the prologue binds the slot straight to the caller's element-zero
pointer, so no load is wanted there. A view's prologue stores a pointer, so a
load is. Surveyed across the family - `ref[dynarray]`, `ref[array]`, `ref[list]`
and `ref[matrix]` all wrote through correctly - so `view` was the only broken
kind, an isolated omission rather than a systemic gap. 7-F is what makes it
matter rather than merely exist: a `ref view` is now a legal kernel operand.

**Cost.** Eighteen signatures changed - nine operations across f64 and i64 - at
no new symbol, plus the two `divide_into` twins, so the baseline moves 248 to
250. An integer zero divisor is undefined in `divide_into` exactly as it is for
the scalar `/` operator - `let q: int = 7 / z;` with a runtime zero faults today
- so it adds no new hazard class, and DG-RT-J covers the operator and the kernel
together when 7-J implements it.

**Files changed**

- `languages/buchar/lowering/runtime/buchar_linalg_rt.c` - strides on nine
  kernels across both element widths, each with the unit-stride guard or a
  stated exception; the two `divide` kernels; the header states the contract.
- `languages/buchar/runtime/buchar_abi.json` - eighteen entries gain their
  stride parameters, two entries are new.
- `languages/buchar/lowering/src/buchar_runtime.cpp` - the two new names in the
  fragment symbol vector, which is the constraint this campaign warns about.
- `include/bucle/compiler/sem/builtin.hpp`, `src/compiler/sem/helpers.cpp`,
  `src/compiler/sem/ops/sem_ops.cpp` - `DivideInto`, the three core sites a new
  builtin needs.
- `languages/buchar/sem/buchar_sem.json` - the builtin and its void return.
- `languages/buchar/sem/src/json_hooks.cpp` - `isVector` admits a rank-1 view,
  the generic rank-1 loop routes through it, and `divide_into`'s typing rule.
- `languages/buchar/lowering/src/lower_ops.cpp` - `LinalgVec` and its three
  readers; the twelve builtin and three operator call sites; the `ref[view]`
  dereference in the view descriptor resolver.
- `languages/buchar/stdlib/sparse.bu` - GMRES reads its basis rows as views and
  normalises them with `divide_into`; the two scratch vectors that held a
  copied-out row are gone.
- `docs/languages/buchar/overview/language_ai_guide.md` - views as kernel
  arguments and `divide_into`, snippets and bullets.
- `docs/references/phases/bucle-runtime.md`, `docs/todo.md` - the resolved
  stride contract, the measurement discipline, and `7-G`'s inherited constraint.
- `tests/buchar/cases/compile/t819`-`t826`,
  `tests/runtime/runtime_abi_baseline.json`.

**Generated files regenerated**

- `languages/buchar/sem/src/package.cpp` via `bucle gen` + `bucle submit`
  (66 files promoted, no other content change).
- `out/generated/.../buchar_rt_abi.h` (build-step, from the description).
- `docs/references/development/phase_index.md` - which also picks up
  `RUNTIME-7E`'s landed commit hash.

**Validated**

- BUCHAR compile 807/807 hardcoded and dynamic parity (799 before, eight new).
- PASCALLI 99/99, BUBAS 15/15.
- Runtime ABI audit against a fresh harvest: 252 described symbols agree with
  668 harvested modules; baseline re-recorded at 250 symbols - eighteen `sig`
  lines changed, two symbols added, none removed.
- Fragment mechanism and runtime ownership audits hold.
- Regeneration idempotence and Dev/Stable equivalence: no churn.
- JIT (`bucle run`) output identical to AOT on the view cases.
- Import table of the GMRES program byte-identical to the pre-change build.
- Contiguous path A/B: 0.175 s (pre-7F compiler) against 0.172 s, best of nine.
- `divide_into` bit-exact against the element loop it replaces, and measurably
  different from the reciprocal (`t825`).

**Remaining risk**

- The unit-stride guard's cost is measured on the inliner's current decision. A
  future call site the inliner declined would pay one predictable branch per
  call rather than per element, which is small but not zero, and nothing asserts
  the inlining rather than measuring it.
- Strided `spmv_into` gathers `x[colidx[p] * sx]`. That arm is exercised by
  `t822` but has no large-input performance measurement; only the unit-stride
  arm was timed at scale.
- `divide_into`'s integer twin inherits `7-J`'s undefined zero divisor. It has
  no caller in the corpus either, so it is checked as a linked definition and by
  `t825` rather than by the standard library.
- `BUCLE/HARN-5`'s gap is inherited unchanged: this slice adds no allocating
  kernel, so it adds no new unexecutable failure path, but the existing ones
  stay unexecutable.

**Two findings that belong to nobody yet**

- `for x in r` over a `ref` parameter is declined for *every* collection kind -
  `dynarray`, `list` and `view` alike - so it is a uniform limitation rather
  than a view defect. Not touched here; noted because the `ref[view]` fix
  invites the assumption that it should now work.
- A BUCHAR function named `write_*` is harvested as a BUCLE runtime symbol and
  fails the ABI baseline check, because `write_` is an unprefixed BUCLE runtime
  prefix. Found by naming a test helper `write_through`. The harvester's own
  comment anticipates this ("the `bucle_rt_v1_` rename removes the exception by
  construction"); until then a case cannot use that name, which `t826` records.
