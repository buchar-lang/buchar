<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCLE/RUNTIME-7H - the SIMD baseline for numerical fragments

**Commit:** `1f21d52f` (2026-08-23)

DG-RT-G, implemented as one CMake argument. `bucle_add_runtime_fragment` now
takes a `TARGET`, `buchar_linalg_rt.c` passes `x86-64-v3`, and every other
fragment keeps the portable default. No kernel source changed, no signature
changed, no symbol was added or removed, and the ABI baseline stays at 257.

**What the flag actually buys, and why nothing else could.** The fragments
compile with no `-march`, so clang's vectorizer freezes the loop width at 128
bits inside the bitcode - and that decision is final. RUNTIME-3A's attribute
stripping lets the backend re-encode the result with VEX and FMA, which is why
the shipped baseline kernel already emitted `vfmadd213pd`, but a loop already
vectorized narrow is not re-vectorized wide by the program's own optimizer. The
width is chosen while the fragment is compiled or it is not chosen at all.
Measured on the emitted bitcode: 179 `<2 x double>` operations before, 426
`<4 x double>` after.

**Measured interleaved, best of eleven, process start-up (10.4 ms) subtracted,
both builds printing the identical answer.** Both compilers are the same
compiler built twice, differing only in that argument:

| program | working set | before | after | |
| --- | --- | --- | --- | --- |
| `axpy`, n=2000 x 50000 | 32 KB, in L1/L2 | 26.5 ms | **14.8 ms** | **1.79x** |
| `matmul`, 300x300 x 10 | 2.1 MB, in L3 | 88.5 ms | **56.2 ms** | **1.57x** |
| `axpy`, n=20000 x 25000 | 320 KB, in L2/L3 | 206.3 ms | **159.5 ms** | **1.29x** |
| `dot`, n=500000 x 1000 | 8 MB, out of cache | 821.5 ms | 794.8 ms | 1.03x |
| `axpy`, n=500000 x 1000 | 8 MB, out of cache | 771.1 ms | 815.8 ms | within noise |
| GMRES(30), n=2000 sparse | - | 95.3 ms | 89.8 ms | 1.06x |

**The out-of-cache rows are the honest ones to read next to the top one**, and
they are the same lesson `7-G` recorded from the other direction. An `axpy` over
8 MB is memory-bandwidth-bound: the loop waits on DRAM whether it asks for 128
bits at a time or 256, so a wider vector buys nothing. Re-measured fifteen times
each, that row's spread is 585-978 ms on both builds - the 0.95x in the table is
inside it, not a regression. DG-RT-G's own 1.9x was quoted on `axpy` alone; 1.79x
in cache is that figure, and the useful statement is that this slice is worth
1.3x-1.8x where the data is resident and nothing where it is not.

**The strip stays, and that was the decision rather than the default.** The
stripper's comment had explicitly deferred this case - "a fragment that ever
needs a richer subtarget would need these preserved and its callers given the
same ones - a decision, not a default" - and the answer is to keep stripping, for
two independent reasons. Preserving `target-cpu`/`target-features` would *cap*
the backend at x86-64-v3 where the module's target machine is the host CPU,
which is at least as rich; and it would restore exactly the inliner refusal
RUNTIME-3A removed, since no generated caller carries a matching feature set.
Verified on the emitted executable rather than argued: zero `ymm` registers
before, 44 after, and 10 `vfmadd` before against 24 after.

**Correctness does not depend on the raised target**, which is what makes
stripping safe. The kernels are portable C with no intrinsic and no pragma, and
the v3 bitcode names no `llvm.x86.*` intrinsic at all - the only declaration
changes are the width suffixes on target-neutral intrinsics (`llvm.fmuladd.v4f64`
for `v2f64`, and the same for `smin`/`smax`/`vector.reduce.add`). A backend
without AVX2 legalizes those into narrower pairs. The defined-symbol surface and
the undefined non-intrinsic surface are byte-identical.

**The arithmetic does not move either, and this one had to be checked**, because
`7-G` left an open question about contraction. No fast-math flag is in play, so
no floating-point reduction is vectorized at either width: `dot`, `norm` and
`sum` stay scalar and left-to-right, and the wider loops are the elementwise
ones, where each lane performs the same multiply and the same add it performed
before. Confirmed by the bitcode carrying no `llvm.vector.reduce.f*` and no
`reassoc`, and by 819 BUCHAR cases - `t827` and `t838` among them, which pin the
fused-update arithmetic - passing unchanged.

**A raised target is invisible to every language harness, so it gets an audit.**
Same answers, same goldens, same CRT surface: deleting the `TARGET` line would
return the kernels to half speed with all 819 cases still green, which is the
`provides` failure mode `7-G` found wearing different clothes.
`check_runtime_fragments.py` gains a third check that states the baseline per
fragment the way `ALLOWED_CRT` states the CRT surface, and asserts two things
rather than one: that the declared target reached the bitcode, and that the
bitcode actually contains a `<4 x double>` operation - because the attribute
alone is only the request, and a future clang could stamp it and still emit
narrow loops. Fragments left at the default must also agree with each other on
what the default is, so a stray `-march` cannot arrive unnoticed either. The
check was negative-tested: with the `TARGET` line removed and the fragment
rebuilt, it fails with the name of the CMake call to look at.

**Only one fragment is raised, and the criterion is measurement rather than
category.** `buchar_sparse_rt.c` sounds numerical and is not - it is COO
assembly, binary search and prefix sums, loops that do not vectorize at any
width. `buchar_complex_rt.c` and `pascalli_math_rt.c` are scalar doors. The
collection and string fragments are the ones DG-RT-G named. Raising any of them
would narrow the hardware the runtime runs on for no measured return.

**Files changed**

- `CMakeLists.txt` - `TARGET` argument on `bucle_add_runtime_fragment`, passed
  through as `-march=`; `buchar_linalg_rt` declares `x86-64-v3`; the function's
  comment block, which is the mechanism's contract, states why TARGET is the one
  per-fragment flag and why raising it does not mean preserving the attributes.
- `src/compiler/backend/runtime/runtime_fragment.cpp` - the stripper's comment,
  which had deferred this case, now answers it.
- `languages/buchar/lowering/runtime/buchar_linalg_rt.c` - header comment: the
  file is compiled at v3, nothing in it assumes so, and no rounding moves.
- `tests/runtime/check_runtime_fragments.py` - the third check and its
  docstring.
- `docs/todo.md`, `docs/references/phases/bucle-runtime.md` - 7-H landed; the
  campaign resumes at 7-I or 7-J.

**Generated files regenerated**

None. The slice touches no canonical language input and no generator; the
fragment bitcode and its embedded header are build outputs, rebuilt by CMake.

**Validated**

- `clang-cl-release (buchar/dev)` and `clang-cl-release (buchar/stable)`:
  configure and build clean.
- BUCHAR compile, `--strategy parity`: **819/819**.
- PASCALLI compile, `--strategy parity --deep`: **99/99** - the harness that
  compares LLVM IR, so an unintended inlining or attribute change would show
  here.
- BUBAS compile **15/15** and frontend **15/15**, `--strategy parity`.
- `check_runtime_abi.py`: 259 described symbols agree with the 257-symbol
  baseline, unchanged.
- `check_runtime_fragments.py`: 21/21 externals resolve under the JIT, all 12
  fragments at their stated baseline, 13 CRT surfaces unchanged.
- `check_runtime_ownership.py`: holds.
- JIT parity spot-checked on `t642_linalg_matmul`, `t641_linalg_spmv` and
  `t838_stdlib_fused_solvers` via `bucle run`, all matching their AOT goldens -
  the JIT builds its target machine with `detectHost()`, so it sees the wider
  operations the same way.

**Remaining risk**

- **The accepted cost of DG-RT-G is now real but not newly binding.** A BUCHAR
  binary carrying these kernels wants Haswell-era hardware. It already did: the
  backend builds its target machine from `getHostCPUName()`, so every program
  this compiler emits is already tuned to the machine that compiled it. The
  raised fragment target widens what the kernels ask for; it does not introduce
  the dependency.
- **Only one machine measured, and it is the machine that compiles.** Every
  figure above is one host. The in-cache/out-of-cache boundary that decides
  whether this slice is worth 1.79x or nothing is a property of that host's
  cache hierarchy, so the ratios travel less well than the direction does.
- **No language-level regression case.** Vector width is not observable from a
  `.bu` program - same answer, same output - so the audit is the whole guard.
  That is deliberate, but it means the protection is one Python script rather
  than the harness.
- **Multi-versioning remains unbuilt**, as DG-RT-G decided. If a portability
  requirement appears, the follow-on is load-time dispatch, and the ISA-dependent
  path it would put inside the ABI audit's ground truth is the reason it was
  declined now.
