<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/7-2F - the Intel oneMKL PARDISO provider

**Commit:** `392fecc2` (2026-09-03)

The second optional external direct solver, and the first built against a
proprietary SDK. The adapter is project-owned and lives at
`providers/onemkl/buchar_direct_onemkl.c`; Intel supplies the numerical runtime
under Intel's redistribution terms, and neither the SDK nor any built artifact
enters Git. Both release presets configure and build with no oneMKL installed.

No compiler source was touched, no BUCHAR product regenerated, and no BUCHAR
semantics learned a vendor name - which is what `7-2C` slice C0 and `7-2D`
were for. The whole phase is one new directory, one new test lane, and one
`include()` line in `CMakeLists.txt`.

## F1 - the import boundary, which was expected to be the hard part

It is not hard. Intel's MSVC-ABI import library `mkl_rt.lib` links **directly**
under `x86_64-w64-mingw32-clang`: `pardiso_64` is plain cdecl C with
by-reference arguments and the archive members are ordinary COFF import
descriptors. A bare C `main` factored and solved a 5x5 system on the first
attempt.

**So the sanctioned fallback was not used.** The phase permitted resolving
oneMKL entry points inside the adapter with the platform loader if the import
boundary turned out to be the measured incompatibility. It was not, so the
adapter contains no `LoadLibrary` of its own, and `gendef`/`llvm-dlltool` - both
present in the toolchain and both prepared for - were never needed.

`pardiso_64` also settles the index question outright: its arguments are
`long long int` whatever the `MKL_INT` interface layer is set to, so BUCHAR's
64-bit CSR passes through with **no narrowing anywhere**. `CAP_INDEX32` is
therefore not advertised, and there is no narrowing path existing solely to be
untested.

## What the vendor actually does, as opposed to what the manual suggests

The SDK was present, so these are measurements rather than doc-reading. Two of
them would have been encoded backwards by an adapter written from the reference
manual, and a PARDISO stub would have encoded whatever its author already
believed - which is exactly why the stub was not allowed to carry the
completion claim.

**PARDISO does not report singularity.** A rank-deficient nonsymmetric system
returns `error = 0` and a plausible-looking solution vector. It still returns 0
with pivot perturbation *disabled*, so the obvious remedy - turn perturbation
off so the failure surfaces - removes the evidence instead of exposing the
fault. `iparm[13]`, the count of perturbed pivots, is the one reliable signal:
non-zero for a rank-deficient matrix, an empty row, and an explicit zero pivot;
zero for the well-conditioned control. **The adapter therefore keeps
perturbation on and reads that counter**, which is the opposite of the natural
design. Had this been missed, BUCHAR would report `ns_ok` for singular systems.

What this buys is honest rather than exact: "singular" from this provider means
numerically singular to the tolerance PARDISO applied, which a sufficiently
ill-conditioned but nonsingular matrix can also reach. That is stated in the
pack document rather than hidden.

**The symmetric types read the upper triangle only.** Handing `mtype` 2 a full
symmetric CSR fails with `-3`. BUCHAR's CSR is a general matrix, so `dfc_llt`
and `dfc_ldlt` go through a structural upper-triangle extraction in `analyze`,
which is cheap because a row's columns are strictly ascending and the upper part
is therefore its contiguous tail. `mtype` -2 happened to accept a full matrix
when probed; that is not contractual and is not relied on. A structurally absent
diagonal is tolerated by both symmetric types, so nothing is inserted.

**A non-positive pivot under `mtype` 2 is `-4` with the equation in
`iparm[29]`** - the same integer `-4` that means singularity for the
unsymmetric type. One code, two meanings, separated only by the matrix type,
which is why `translate()` takes the mtype.

## F2 - the one structural mismatch, and what it cost

PARDISO's `pt` array fuses symbolic and numeric state: phase 22 writes into the
same array phase 11 filled. The frozen ABI promises the opposite - several
factors from one analysis, each independent, and a factor that stays usable
after its analysis is released.

**Resolved in favour of the contract.** An analysis holds only the pattern (in
the orientation its factor class needs, plus a source-index map so a
refactorization scatters values rather than re-deriving structure). Every factor
owns a private `pt` and runs phases 11 and 22 on it, over its own copies of the
pattern and values - its own, because the analysis may be released first and
PARDISO reads the matrix again at solve time for iterative refinement. Probed
directly before the adapter existed: two factors over one pattern, both alive,
both correct, and one still solving after the other was released.

The cost is that the symbolic phase re-runs per factor. `CAP_PATTERN_REUSE` is
still advertised and the claim is still honest: the bit describes that an
analysis can be factored repeatedly, which is observable, not what that costs,
which the ABI explicitly declines to describe. A performance saving was traded
for a correctness contract, in that direction and deliberately.

## F3 - threading

`mkl_set_num_threads_local`, set for the duration of a call and restored on
every path out, so a loaded provider never reconfigures oneMKL for the whole
process and never depends on `MKL_NUM_THREADS` from the environment.
`CAP_THREAD_CONTROL` is claimed only because it was verified:
`mkl_get_max_threads()` reports 1 after `mkl_set_num_threads_local(1)`.

## F4 - packaging, where the manifest turned out to be load-bearing

`mkl_rt.3.dll` is the only Intel name in the adapter's import table; every
kernel below it is loaded by that dispatcher at run time, so the transitive set
cannot be read off an import table and was measured by bisection. Two findings
shape `providers/onemkl/stage_pack.py`:

* **A missing CPU kernel does not diagnose, it crashes.** Dispatcher, core and
  threading layer with no kernel segfaults on the first factorization. A missing
  *threading* layer, by contrast, prints a clear Intel error. That asymmetry is
  why an absent runtime file is fatal to staging rather than a warning, and why
  the manifest's dependency list is checked against the directory by the test
  lane rather than trusted.
* **Dispatch happens on the end user's machine.** `mkl_def` is the baseline that
  runs on any x86-64; the AVX kernels are selected at run time. A
  redistributable pack therefore carries the baseline plus all optimised
  kernels - nine Intel files, about 400 MiB. `--kernels minimal` exists for a
  pack that will run where it was staged and says so in the manifest.

The pack resolves its dependencies from the adapter's own directory, so `%PATH%`
is neither consulted nor required, and the whole directory relocates. Intel's
licence and third-party notices are staged beside the runtime with the project's
own notice; the redistribution permission does not make the package open source
and does not remove the duty to ship the terms.

One incidental find worth keeping: `LOAD_LIBRARY_SEARCH_*` requires a **fully
qualified path spelled with backslashes**. A forward-slash absolute path fails
with `ERROR_MOD_NOT_FOUND` even though the file is exactly where it says. The
conformance driver normalizes rather than depending on how a caller spells it.

## Capabilities, and the two that read false

LU, LLT, LDLT, real64, index64, multiple RHS, transpose solve, pattern reuse and
thread control are advertised and implemented. `CAP_QR` reads false because
PARDISO has no sparse QR, so `dfc_qr` under `dfp_external_required` reports
`ns_provider_capability_missing` rather than being quietly served by something
else. `CAP_COMPLEX128` reads false because this adapter implements the real
double path only, and `CAP_INDEX32` because it never narrows. Advertising any of
the three and then answering `UNSUPPORTED` is the defect the ABI header names,
and the conformance driver asserts each absence against the refusal that
matches it.

## Files changed

* `providers/onemkl/buchar_direct_onemkl.c` - the adapter (new)
* `providers/onemkl/onemkl.cmake` - the opt-in recipe (new)
* `providers/onemkl/stage_pack.py` - pack staging and manifest (new)
* `tests/providers/buchar_onemkl_conformance.c` - the ABI conformance driver (new)
* `tests/providers/check_onemkl_provider.py` - the skipping test lane (new)
* `docs/languages/buchar/runtime/onemkl_provider_pack.md` - setup and packaging (new)
* `docs/languages/buchar/readme.md` - index entry
* `CMakeLists.txt` - one `include()` line
* `docs/todo.md`, `docs/done.md`, `phase_index.md`

**Generated files regenerated:** none for a solver reason. `bucle gen` was run
for all three languages before the first Dev build of the phase, per policy;
that regeneration is a build precondition, not a product of this phase.

## Validated

* Dev and Stable both configure and build clean with `BUCHAR_ONEMKL_ROOT`
  unset, reporting the provider as not built.
* Dev and Stable both build the adapter when given the root, landing it in
  `out/build/<preset>/providers/onemkl/` and never beside `bucle.exe`; a wrong
  root is rejected at configure time with a message naming the missing file.
* `check_onemkl_provider.py` - 12 lanes green, including exactly one exported
  symbol, exactly one third-party import, manifest against directory, and the
  67-check conformance driver run from the pack with Intel absent from `%PATH%`,
  then again after relocating the pack.
* Skip path verified twice: no root named, and a root that is not an oneMKL
  installation. Both print the enabling command and exit 0.
* BUCHAR 978/978 parity, PASCALLI 101/101, BUBAS frontend 15/15 and compile
  17/17, all Dev.
* `check_runtime_fragments`, `check_runtime_abi` (486 symbols against the
  484-symbol baseline), `check_runtime_ownership`, `check_dynamic_loader` - all
  green.

**One pre-existing failure, not caused by this phase and not fixed by it.**
`tests/providers/check_direct_providers.py` reaches its hygiene lane with 47
lanes green and then raises `ValueError` parsing
`HEAPTRC-CENSUS: allocs=46 frees=46 live=0`. That census line was added by
`BUCLE/HARN-10` (`6f4ef84c`), which is in this branch's baseline; the checker's
`numbers()` helper does not filter it. The file is `7-2E`'s this round - that
phase is adding the instrumentation filter to it - so it was deliberately left
untouched rather than fixed into a collision.

## Remaining risk

* **The pre-existing `check_direct_providers.py` hygiene-lane break above.**
  This phase's adapter was never exercised through the *registry* - discovery,
  `dfp_auto` selection, `dfp_external_required` refusals, module lifetime under
  `--heaptrc` and `--fault-alloc` - because those lanes live in that file and it
  is `7-2E`'s this round. The conformance driver stands where the registry
  stands and drives the same frozen ABI, so what is unproven is the *pairing*,
  not either side. **Adding the oneMKL lanes to that checker is the first task
  after `7-2E` lands on integration**, and they should reuse its `Lane.skip`,
  `Lane.below` and `pe_exports` rather than restate them.
* **`iparm[13]` is a proxy for singularity, not a proof of it.** It reports that
  a pivot was perturbed. Every singular system probed set it and the
  well-conditioned control did not, but a sufficiently ill-conditioned
  nonsingular matrix will also set it and will be reported `ns_singular`. No
  cheaper honest signal exists - PARDISO returns success for all of them.
* **Only oneMKL 2026.1 was measured**, on one CPU, which dispatches to
  `mkl_avx2`. The redistributable pack ships every kernel so the untested ones
  are the ones this machine cannot select, and `mkl_def` is proven to work as
  the sole kernel.
* **No differential lane against the native solver yet.** `7-2E` owns the
  oracle, and PARDISO is a second independent implementation that could serve
  the same role; that comparison is unwritten. Correctness here rests on exact
  solutions to small systems, not on production-size agreement.
* **`complex128` and 32-bit-index provider paths remain untested** in the
  registry, as after `7-2D` - this adapter advertises neither, so it does not
  reduce that gap.
