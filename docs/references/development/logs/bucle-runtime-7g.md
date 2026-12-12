<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCLE/RUNTIME-7G - fused and reducing kernels, and an O(1) handle swap

**Commit:** `9ca57f9b` (2026-08-23)

Three additions the standard library was paying for in whole passes over memory:
a fused `axpby_into` so `d = b - A*x` and `d = r + beta*d` are one pass each,
three whole-vector reductions beside `dot` and `norm`, and `swap` - an exchange
of two ARC handles that renames a vector instead of copying it.

**The elementwise half is deferred, and that was a gate rather than a decision
taken here.** 7-G was staged as "fused, elementwise and reduction kernels"; the
elementwise family has no caller in the corpus, and `bucle_rt_platform.h` has no
`exp`, `ln` or trig door, so its members would have been whatever arithmetic
alone can reach. The phase specification already says `7-I` "is what makes 7-G's
elementwise half meaningful", and the maintainer chose to wait for it. What
landed is the two halves that have measured callers plus the swap.

**Measured, interleaved, best of nine, both builds printing the identical
answer.** A 500000-row tridiagonal system, sixty iterations, three repeats -
large enough that the seven working vectors do not fit in last-level cache,
which turns out to be the whole story:

| solver | before | after | |
| --- | --- | --- | --- |
| MINRES, 500000 (out of cache) | 3.348 s | **2.354 s** | **1.42x** |
| CG, 500000 (out of cache) | 1.692 s | 1.602 s | 1.06x |
| MINRES, 40000 (fits in L3) | 1.105 s | 1.161 s | within noise |

Setup is measured separately (0.168 s) and subtracted; both builds are compiled
by the same compiler from the same solver source, differing only in the two
spellings, so nothing but the kernels moves.

**The 40000 row is the honest one to lead with.** At that size all seven MINRES
vectors are 2.2 MB together and live in L3, so the five copies per iteration ran
at cache bandwidth and cost about what the swap costs - the change is invisible,
and a first pass at that size would have reported "no effect" for a slice that
is worth 1.42x one order of magnitude up. A copy is only expensive when it is a
trip to memory.

**`axpby_into(x, s, y, ref d)` writes `d = x + s*y`.** Four arguments rather
than a two-scalar `alpha*x + beta*y`: every fusable site in the corpus has
alpha = 1, and a runtime multiply by a runtime 1.0 is a multiply the kernel
would perform per element without being asked. Eleven call sites converted -
five of the `copy_into`-then-`axpy` residual shape, six of the
`scale_into`-then-`axpy` update shape - across CG, PCG, BiCGSTAB, GMRES, Jacobi
and TFQMR.

It costs **no new symbol**: `buchar_linalg_axpby` already existed as the `+` and
`-` operators' kernel with exactly this expression, so the builtin reaches the
kernel the operators reach, and the kernel gains 7-F's strides on the way. The
operator path is unchanged and that is checked rather than assumed: all three
strides are the literal 1 at those call sites, the emitted -O2 IR shows the
fragment inlining with the guard folded away and the `fadd <2 x double>` loop
intact, and the benchmark's import table is byte-identical before and after.

**Where the arithmetic does move, stated rather than left to be discovered.**
The two spellings `axpby_into` replaces do not agree with each other on a target
whose multiply-add fuses. `copy_into`-then-`axpy` is already one multiply-add
over the same three operands, so the fused kernel matches it bit for bit;
`scale_into`-then-`axpy` rounds the product before adding it, so it rounds twice
where the fused kernel rounds once. The fused answer is the more accurate of the
two and never a cheaper neighbour of either - but the last bits do move at the
six update sites, and which way is the target's. `t827` asserts the exact match
against the first spelling and only a bound against the second, because a golden
must not pin a target's choice. 7-J owns the contraction contract; this kernel
is not an exception to it in either direction.

**Three reductions: `sum`, `minimum`, `maximum`.** Six symbols, the same
`{ data, stride, length }` triple `norm` takes, so a matrix row or column
reduces where it lies. The element type is the answer's type - a sum of `int` is
an `int` that wraps as `+` does, a minimum of `vector[meter]` is a `meter` - so
unlike `norm` none of them widens. `sum` accumulates left to right because that
is the order the BUCHAR loop it replaces accumulates in; pairwise summation is a
better answer under a different name.

**A selection reads the non-finite contract differently from a combining
reduction.** 7-D's rule 2 says a reduction propagates NaN, and `minimum` and
`maximum` do - a NaN anywhere gives that NaN, with its payload, because nothing
is ordered against it and because a workspace holding one is exactly the poison
7-D exists to stop a solver reading as a number. An infinity is not special: it
wins when it is the extremum and loses when it is not, so the maximum of
`[1., -inf]` is `1.`. This **diverges from the scalar `min(a, b)` and
`max(a, b)`**, which lower to libm `fmin`/`fmax` and return the non-NaN operand,
hiding it. `t831` states the divergence as a test rather than only as a comment;
whether the two should converge is 7-J's, being a floating-point contract
question rather than a mechanical fix.

**An empty operand is a trap, not an invented answer.** `sum` has an identity
and returns 0. `minimum` and `maximum` have none, and synthesizing one - the
largest representable value, say - would be a kernel manufacturing a value the
data never held, which is the first rule of the non-finite contract in different
clothes. Lowering makes the test for DG-RT-H's reason: it holds the operand's
runtime length before any pointer reaches C, while the kernel would have to read
`a[0]` to discover it had nothing to read. One new symbol,
`buchar_linalg_empty_error`, so the message names the builtin the program
called.

**`swap(ref a, ref b)` costs no runtime symbol at all** - two loads and two
crossed stores on the variables' handle slots. No reference count moves: each
object keeps the single reference it had, in the other variable, so every scope
still releases exactly what it owns and exactly once. `--heaptrc` over `t837`'s
4059 allocations reports balance.

The surface is every ARC-managed handle kind - `string`, `dynarray` (so `vector`
and `matrix`), `list`, `set`, `sparsearray`, `sparsematrix` - rather than the
numeric ones the solvers needed, because the operation is the handle's and the
handle is one pointer whatever it points at. A `view` is declined although a
descriptor swap would also be cheap: a view borrows, so exchanging two of them
swaps what they point at while their owners keep what they own, which is a
different operation needing its own name and its own lifetime story. A value
kind is declined because swapping one is a copy through a temporary, which would
make the name a lie about the cost. Extents are deliberately not compared: an
extent is runtime state (DG-5-P) and a swap writes no element.

MINRES is what it was written from. Its Lanczos recurrence renames five vectors
per iteration - two residuals and a three-way direction rotation - and each was
a whole-vector copy. The rewrite is safe only because every vector a swap
displaces is written whole before it is read again, which the code now says at
the swaps rather than leaving to be worked out.

**A latent gap closed alongside, because the new error symbol would have joined
it.** `buchar_linalg_extent_error` and `buchar_linalg_status_error` are defined
in `buchar_rt.c` but were absent from that fragment's `provides` list, so a
program that called a kernel and printed nothing would declare the symbol, find
no fragment claiming it, and fail at the link. Every BUCHAR program prints,
which is why it never showed. All three reporters are now listed.

**Cost.** Seven new symbols - six reductions and the empty-operand reporter -
and two signature changes for `axpby`'s strides, so the baseline moves 250 to
257. `swap` and `axpby_into` add none.

**Files changed**

- `languages/buchar/lowering/runtime/buchar_linalg_rt.c` - strides and the
  unit-stride guard on both `axpby` kernels; the six reduction kernels.
- `languages/buchar/runtime/buchar_rt.c` - `buchar_linalg_empty_error`.
- `languages/buchar/runtime/buchar_abi.json` - two entries gain strides, seven
  are new.
- `languages/buchar/lowering/src/buchar_runtime.cpp` - six kernel names in the
  fragment symbol vector, and the three linear-algebra reporters in
  `buchar_rt`'s.
- `include/bucle/compiler/sem/builtin.hpp`, `src/compiler/sem/helpers.cpp`,
  `src/compiler/sem/ops/sem_ops.cpp` - `AxpbyInto`, `Sum`, `Minimum`, `Maximum`
  and `Swap`, the three core sites a new builtin needs.
- `languages/buchar/sem/buchar_sem.json` - the five builtins, two void returns,
  and the `hook_buchar_swap_call_type` step.
- `languages/buchar/sem/include/.../json_hooks.hpp`,
  `languages/buchar/sem/src/json_hooks.cpp` - the typing rules, the new hook and
  its registration.
- `languages/buchar/lowering/src/lower_ops.cpp` - the fused and reducing call
  sites, `buchar_linalg_require_nonempty`, `buchar_lower_swap_call`, and the
  operator `axpby` site's three unit strides.
- `languages/buchar/stdlib/sparse.bu` - eleven fused updates, five swaps in
  MINRES, and PCG's positivity scan as one `minimum`.
- `docs/languages/buchar/overview/language_ai_guide.md` - `axpby_into`, the
  reductions and a `swap` section.
- `docs/references/phases/bucle-runtime.md`, `docs/todo.md` - 7-G recorded and
  its elementwise half handed to 7-I.
- `tests/buchar/cases/compile/t827`-`t838`,
  `tests/runtime/runtime_abi_baseline.json`.

**Generated files regenerated**

- `languages/buchar/sem/src/package.cpp` via `bucle gen` + `bucle submit`
  (66 files promoted, no other content change).
- `out/generated/.../buchar_rt_abi.h` (build step, from the description).
- `docs/references/development/phase_index.md` - which also picks up
  `RUNTIME-7F`'s landed commit hash.

**Validated**

- BUCHAR compile 819/819 hardcoded and dynamic parity (807 before, twelve new).
- PASCALLI 99/99, BUBAS 15/15, both under parity.
- Runtime ABI audit against a fresh harvest: 259 described symbols agree with
  677 harvested modules; baseline re-recorded at 257 symbols - seven added, two
  `sig` lines changed, none removed.
- Fragment mechanism and runtime ownership audits hold.
- Regeneration idempotence and Dev/Stable equivalence: no churn.
- JIT (`bucle run`) output identical to AOT on all twelve new cases.
- Import table of the benchmark byte-identical before and after.
- Operator path A/B on emitted -O2 IR: the guard folds, the vectorized `fadd`
  loop is unchanged.
- `--heaptrc` balance on `t837`: 4059 allocations, 4059 frees.

**Remaining risk**

- The six `scale_into`-then-`axpy` sites now round once where they rounded
  twice, on any target whose multiply-add fuses. Nothing in the corpus shows the
  difference - every solver golden is unchanged - but it is an arithmetic change
  in the standard library, and the argument that it is the better rounding is
  not the same as the argument that it is the same rounding.
- The MINRES measurement is one problem on one machine, and its size is chosen
  to put the working set out of cache. In-cache, the swap buys nothing
  measurable; the slice is worth what it is worth at the sizes a direct solver
  would meet, not at every size.
- `minimum` and `maximum` propagate a NaN where the scalar `min`/`max` hide one.
  Until 7-J settles it, a program can get either behaviour depending on which
  spelling it reaches for, which is a real inconsistency and not only a
  documented one.
- `buchar_linalg_sum_i64`, `min_i64` and `max_i64` have no caller in the
  standard library; they are checked as linked definitions and by `t830` rather
  than by use.
- `BUCLE/HARN-5`'s gap is inherited unchanged: this slice adds no allocating
  kernel, so it adds no new unexecutable failure path.

**One finding that now has an owner: `BUCHAR/1-21`**

- An unbound ARC value returned by a CALL is never released, at any scope.
  Found while establishing that `swap` is heap-balanced, in a program with no
  collection and no linear algebra in it at all: `print(concat(a, b))` leaks two
  blocks, and so do `print(str(42))`, `print(copy(s, 0, 1))` and a user `def`
  returning a `string`. Binding is what saves it - `let c = concat(a, b);` is
  balanced - and the string `+` operator is balanced too, so the operator path
  registers its temporary where the call path does not.
- It compounds rather than sitting still: 1000 iterations of `len(str(i))` leak
  2000 blocks, and `l.append(str(i))` leaks its argument every pass. That makes
  it the same missing `noteArcTemp` as `BUCHAR/1-20` reached through the other
  producer, and the worse of the two - 1-20 is the operator half, 1-21 the call
  half, and both wait on `BUCLE/HARN-4` for a regression channel.
