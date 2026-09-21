<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCLE/RUNTIME-7J - the arithmetic and floating-point contract

**Commit:** `2806302f` (2026-08-23)

The last slice of the RUNTIME campaign. DG-RT-J's zero-divisor split is built,
and the three questions 7-D and 7-G handed forward are settled - each by
removing a divergence rather than choosing a side to live with. The ABI baseline
moves 275 to 277; no symbol was removed and none changed signature.

**A zero divisor, in the two halves the gate named.** Semantics rejects every
integer divisor it can prove is zero - a literal, or an immutable binding whose
initializer folded - and lowering guards the rest with a compare against zero
and a branch to `bucle_arith_divide_by_zero`. Before this, `a // z` killed the
process with no diagnostic while `10 // z` printed a number, the difference
being only whether the divisor happened to fold; SG1 already said semantics owns
what it can prove, and collection extents already used exactly this split.

The two halves are exactly complementary rather than merely adjacent, and that
turned out to matter more than expected. Lowering reads the same proof semantics
reads, and skips the guard for a divisor proven NON-zero - so `17 div 5` emits
the instructions it always emitted, with no branch, no literal, and no reporter
in the program's runtime module at all. `bitwise_integer_ops`, which is a
PASCALLI deep-golden case built entirely out of constant `div` and `mod`, is
byte-identical through a change to the operator it exercises. The first
implementation guarded unconditionally and moved that golden; the complementary
version is both cheaper and more obviously correct.

A compare-and-branch around an ordinary `sdiv`/`srem`, not a runtime symbol that
divides. The division stays visible to the backend and the guard folds away
wherever the optimizer can see the divisor is non-zero. The reporter is BUCLE's
because the five spellings - `/`, `div`, `//`, `mod`, `%` - are lowered by core,
which serves three languages and may name none of them (LA1); it is a fragment
of its OWN, `bucle_arith_rt.c`, rather than three lines in `bucle_math_rt.c`,
because a cluster is linked whole and a program that divides two integers must
not acquire the entire libm declaration set to say so.

**Contraction, and the disagreement 7-G recorded and could not resolve.**
Clang's default is `FP_CONTRACT ON`, so a fragment fused a multiply and an add
into one rounding while generated IRBuilder code, carrying no fast-math flag,
never did - 116 `llvm.fmuladd` calls in the numerical fragment alone. 7-G met
the consequence head on: `copy_into`-then-`axpy` was already one multiply-add
while `scale_into`-then-`axpy` rounded the product first, so no fused kernel
reproduced both spellings and `t827` could assert only a bound on the second.

`-ffp-contract=off` on every fragment dissolves it rather than picking a winner.
With the product rounded separately, `axpby_into`, `copy_into`-then-`axpy` and
`scale_into`-then-`axpy` are all the same arithmetic, and `t827`'s bound is now
an exact match on all six elements.

Measured cost: none. Interleaved, best of five, three rounds, in cache (n=2000
`dot`/`axpy`, 120x120 `matmul`) and out of it (n=40000, 300x300). `off` was
faster in five of the twelve comparisons and every answer was bit-identical.
The reason is structural rather than lucky: `dot` is bound on its reduction
dependency chain, where an FMA and an add have the same latency, and `axpy` and
`matmul` are bound on load/store. The fused instruction was never the limit, so
this is the rare contract question where the principled answer is also free.

**Wraparound, stated on both sides.** Generated integer arithmetic carries no
`nsw`/`nuw`, so overflow is defined two's-complement wraparound. `-fwrapv` makes
the fragments agree instead of carrying C's undefined behaviour. Both flags are
properties of the MECHANISM rather than of a fragment - a runtime symbol must
mean the same thing whichever side authored it - so they join the shared flag
list and no fragment opts out.

Measured, and this one is not free. The numerical fragment is unaffected:
`<4 x double>` count unchanged at 325. The string fragments move only `nsw`
flags and one derived `range` attribute, with no instruction added or removed.
One loop pays: `pascal_set_fill_range` loses a 2x unroll clang had justified
with signed-overflow reasoning, 75 IR lines to 43. Eight PASCALLI `expected.ll`
goldens moved as a result, and no `expected.stdout.txt`, `expected.sem.txt` or
`expected.bir` did - the behaviour is identical and only the shape changed.

**A NaN is not hidden by a selection, at either arity.** 7-G pinned `minimum`
and `maximum` on the non-finite contract's rule 2 - a NaN dominates, because
nothing is ordered against it and a workspace holding one is exactly the poison
a solver must not read as a number - and recorded that the scalar `min(a, b)`
and `max(a, b)` disagreed, reaching libm `fmin`/`fmax`, which return the non-NaN
operand. A program got either behaviour depending on which spelling it reached
for, and `t831` stated that as a test.

They converge on the reduction's answer rather than libm's, because the
reduction's behaviour was chosen on a numerical-computing argument and the
scalar's was inherited from whichever libm happened to be linked. Three lines
each in `bucle_math_rt.c`, at no ABI cost, and the non-NaN path still goes
through the platform door so the `-0.0`/`+0.0` case moves nowhere.

**`!=` on reals is UNORDERED, and the ordering operators stay ordered.** `one`
made `!=` and `==` something other than negations of each other - both answered
false for a NaN - so a language whose purpose is numerical computing had no
idiomatic way to detect one at all. `t807` and `t831` both worked around it with
a pair of ordered comparisons and said so in their headers, which is how the
defect stayed visible long enough to be assigned here. `une` restores the
negation identity, makes `x != x` the NaN test, and is what C, C++ and IEEE-754
mean by `!=`. It differs from `one` only when an operand is a NaN, so the change
reaches exactly the programs that were getting the wrong answer and no others.

`<`, `<=`, `>` and `>=` stay ordered, which is the other half of the same
statement: an unordered `<` would let a NaN win a convergence test. One site in
`bir_to_llvm.cpp` serves all three languages - BUCHAR's `!=`, PASCALLI's and
BUBAS's `<>` - and the same site carries the `x != 0.0` truth test each of them
lowers a real condition through, where unordered is also what C means by
`if (x)`.

**One defect the survey turned up, and it is the largest thing in the slice.**
`A / s` on a collection was lowered as `A * (1/s)`: one kernel for both
operators, one division instead of one per element. That is the exact trade 7-F
rejected by name when it added `divide_into` for the two loops that normalise a
GMRES basis vector, left standing in the operator because nobody had looked
there. The reals lost their last bits to it. The INTEGERS lost everything - the
reciprocal of any divisor with magnitude above one truncates to zero, so `v / 2`
answered a vector of zeros. Measured on the committed compiler before the
change: `[10, 21, 33] / 2` printed `0 0 0`; it now prints `5 10 16`.

`buchar_linalg_divide_f64` and `_i64` already existed, so the dense fix is a
routing change at no ABI cost. The sparse arm had no kernel that divided and
gains `buchar_linalg_spdivide_f64`, this slice's one new language-owned symbol.
`t844` pins both halves, including the evidence that the distinction is real
rather than theoretical: `7. / 3.` and `7. * (1. / 3.)` disagree, and the case
asserts that the operator now follows the first.

**Where the guard is emitted, which is five sites and deliberately not seven.**
Core's binary operators, BUCHAR's `/=` and `%=`, BUCHAR's `divide_into` and its
collection `/`, and PASCALLI's `/`, `div` and `mod`. The internal `sdiv`/`srem`
in index arithmetic - flat-offset decomposition, stride division - are NOT
guarded: their divisors are extents and strides the compiler itself produced,
and a zero there is a defect in the compiler rather than in the program.

**A trap worth recording, because it cost a build.** The guard first tested the
surrounding `fp` flag, which tags the BIR RESULT and is deliberately false for a
`PhysicalQuantity`. A quantity division arrives on the non-`fp` path and still
lowers to `fdiv`, because `bir_to_llvm` picks the instruction from the LLVM
operand type - so `meter / second` compared a `double` against an `i64` zero and
failed IR verification. The comment beside `fp` in `impl_emit_binary_op` warns
about exactly this, from the other direction. The guard now reads the DIVISOR's
own semantic type, and each caller supplies what it knows: core from the type, a
kernel call site from the element width it already dispatched on.

**Files changed**

- `CMakeLists.txt` - `-ffp-contract=off` and `-fwrapv` in the shared fragment
  flag list, with the measurement behind each; the `bucle_arith_rt` fragment.
- `src/compiler/backend/runtime/fragments/bucle_arith_rt.c` - new; one symbol.
- `src/compiler/backend/runtime/fragments/bucle_math_rt.c` - `bucle_math_fmin`
  and `bucle_math_fmax` propagate a NaN.
- `src/compiler/backend/runtime/bucle_abi.json` - the `arith` domain and its
  one entry.
- `src/compiler/backend/runtime/runtime_fragment.cpp` - registration, beside the
  string and math fragments, with no language in the picture.
- `src/compiler/lowering/bir_to_llvm.cpp` - `Fcmp` `NE` is `FCmpUNE`.
- `src/compiler/lowering/ops/lower_ops.cpp`,
  `include/bucle/compiler/lowering/ops/lower_ops.hpp` -
  `impl_emit_nonzero_divisor_guard` and `impl_divisor_is_proven_nonzero`, and
  the five core division arms.
- `src/compiler/sem/ops/sem_ops.cpp` - the semantic zero-divisor diagnostic, in
  the shared binary-operator typing op so all three languages get it.
- `languages/buchar/lowering/src/lower_ops.cpp` - `/=` and `%=`, `divide_into`,
  and the collection `/` routed to the divide kernels.
- `languages/buchar/lowering/runtime/buchar_linalg_rt.c`,
  `languages/buchar/runtime/buchar_abi.json`,
  `languages/buchar/lowering/src/buchar_runtime.cpp` -
  `buchar_linalg_spdivide_f64`, described and listed in `provides`.
- `languages/pascalli/lowering/src/bir_lowerer.cpp` - `/`, `div` and `mod`.
- `tests/runtime/check_runtime_fragments.py` - check 5.
- `tests/runtime/runtime_abi_baseline.json` - re-recorded, 275 to 277.
- `tests/buchar/cases/compile/t840`..`t845` - new.
- `tests/pascalli/cases/compile/divide_by_zero_runtime/`,
  `divide_by_zero_constant/` - new.
- `tests/bubas/cases/compile/t20_nan_comparison/` - new.
- `tests/buchar/cases/compile/t827_axpby_into/` - the bound becomes an exact
  match; `t831_reduction_non_finite/` - the divergence it recorded is resolved;
  `t807`, `t808` - headers corrected, the workaround they describe is no longer
  forced.
- Eight PASCALLI `expected.ll` goldens - `-fwrapv`.
- `docs/languages/buchar/overview/language_ai_guide.md`,
  `docs/languages/pascalli/overview/language_ai_guide.md` - dividing by zero,
  comparing reals, integer wraparound; the stale `min`/`max` claim corrected.
- `docs/todo.md`, `docs/done.md`,
  `docs/references/phases/bucle-runtime.md`.

**Generated files regenerated**

None. No grammar, AST, semantic or lowering JSON changed, so `bucle gen` and
`bucle submit` had nothing to carry; the runtime ABI headers and the fragment
bitcode are build outputs of the CMake step. Idempotence and Dev/Stable
equivalence hold for all three languages.

**Validated**

- `clang-cl-release (buchar/dev)` and `clang-cl-release (buchar/stable)`:
  configure and build clean.
- BUCHAR compile, `--strategy parity`: **826/826**.
- PASCALLI compile, `--strategy parity --deep`: **101/101** - the harness that
  compares LLVM IR, and the one that observed `-fwrapv`.
- BUBAS compile **17/17** and frontend **15/15**, `--strategy parity`.
- `check_runtime_abi.py`: 279 described symbols agree with the re-recorded
  277-symbol baseline; the harvest diff is two additions and nothing else.
- `check_runtime_fragments.py`: 36/36 externals resolve under the JIT, all 14
  fragments at their stated baseline and all 14 uncontracted, 15 CRT surfaces
  and 15 program-module surfaces clean.
- `check_runtime_ownership.py`: holds.
- Negative-tested: deleting `-fwrapv` and deleting `-ffp-contract=off` each fail
  check 5 by name; the contraction regex was checked against fragment bitcode
  compiled at `on` (116 hits), `fast` (322) and `off` (0).
- Contraction benchmark: `buchar_linalg_rt.c` compiled twice, at
  `-ffp-contract=on` and `=off`, linked against one driver calling `dot`, `axpy`
  and `matmul`; run interleaved, best of five, three rounds, at both working-set
  sizes.
- The integer-collection defect measured on the committed compiler
  (`out/build/clang-release-win`) before and after.
- `python tests/harness/test.py idempotence` for buchar, pascalli and bubas.

**Remaining risk**

- **`-fwrapv` costs one loop its unroll, and nothing measures the runtime
  effect.** `pascal_set_fill_range` is not hot and the IR shrank rather than
  grew, but the audit checks the flag's presence rather than any performance
  property, so a future fragment whose hot loop depends on signed-overflow
  reasoning would pay silently. The numerical fragment was checked explicitly
  and is unaffected.
- **The zero-divisor guard is proven only where semantics folds.** A divisor
  that is constant in fact but not in `constValue` - a parameter always passed
  the same literal, a value read once and never reassigned - still pays the
  branch. That is the intended boundary, not a gap, but it means the cost is
  paid by more programs than strictly need it.
- **`DG-RT-K` remains open**, unchanged by this slice. The elementwise map
  family still has no gate and no caller.
- **The failure paths added by 7-C and 7-E remain unexecutable** until
  `BUCLE/HARN-5` lands. This slice adds no allocating path, so it inherits that
  gap without widening it.
- **`bucle_arith_divide_by_zero` is not reached by any allocation-free error
  path test in PASCALLI's deep goldens beyond the one new case**, because a
  runtime-error case has no `expected.ll`. The BIR shape of the guard is pinned
  by `divide_by_zero_runtime`'s `expected.bir`.
