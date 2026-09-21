<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/7-2E - the SuperLU provider

**Commit:** `fa85be7c` (2026-09-03)

The first adapter written against 7-2D's frozen provider ABI, and the
independent differential oracle for BUCHAR's own sparse LU. SuperLU is an
optional, application-local provider built from source by the packager: the
repository owns the adapter, its recipe, the manifest template, the notices, and
a fetch-and-build script, and owns no SuperLU source, header, archive, or
compiled adapter. `dfp_native` never reaches it.

Nothing in the language moved, and nothing in the compiler did either. No
builtin, no type, no constant, no golden, no fragment, no generated product. A
BUCHAR program still says `dfp_auto` or `dfp_external_required` and still cannot
name a provider.

**The ABI needed no change.** A real vendor adapter was written against
`buchar_direct_provider_v1.h` without adding, widening, or reinterpreting one
field. 7-2D's decision to design the header against two vendor interfaces on
paper rather than one is what bought that, and it is now tested rather than
argued.

## E1 - the spike, and what 64-bit indices actually means

Sequential SuperLU 7.0.1 built with the private LLVM-MinGW toolchain for
`x86_64-w64-mingw32` at the first attempt, with internal CBLAS and
`XSDK_INDEX_SIZE=64`, so the 32-bit fallback the phase allowed was never
needed. A bare C `main` factored and solved before any adapter existed.

That spike earned its place by contradicting the obvious reading of the option.
`XSDK_INDEX_SIZE=64` widens `int_t`, which covers `nnz` and the index arrays -
and SuperLU's *dimensions*, `perm_c`, `perm_r` and `etree` are plain `int` in
the very same build. So BUCHAR's `i64` indices need no narrowing at all, and the
row and column counts do. That is a far softer limit than narrowing every index
would have been: `nnz` may still exceed 2^31, while a matrix above `INT_MAX`
rows is unreachable anyway. The adapter narrows those two with a check and
answers `UNSUPPORTED` above the limit rather than truncating.

The spike also caught a defect in its own test data - a row of the 4x4 fixture
system was one stored entry short - by densifying the transpose and printing it.
The residual was 4e-15 against the matrix actually supplied, which is a useful
reminder that a residual validates the solve and says nothing about whether the
matrix was the one intended.

## E2 - the adapter, and the one conversion

BUCHAR's canonical representation is CSR and sequential SuperLU is column
oriented. CSR of A is exactly CSC of A^T, so obtaining CSC of A is a pattern
transpose of the storage rather than a rewrite of the format. It is done once,
in `analyze`, and the analysis keeps the column pointers, the row indices, and a
**position map** saying which CSR slot each CSC slot came from - so a
refactorization scatters values through the map instead of converting again,
which is the whole reason an analysis exists.

`SuperMatrix`, `superlu_options_t`, `SuperLUStat_t`, SuperLU function names, its
`info` integers, and its ordering and pivoting enums are adapter-private and
translated at the boundary. Capabilities are exactly what the library
implements: LU, `real64`, 64-bit indices, multiple right-hand sides, transpose
solve, and pattern reuse. Not LLT, LDLT or QR - sequential SuperLU has neither a
Cholesky nor a sparse QR, so those classes are refused from the call rather than
by a hole in the table. Not thread control either, and that is the honest bit: a
sequential library cannot attempt a request for more than one thread, so
advertising it would have made this the `overclaim` fixture.

Two things the vendor defaults would have broken, both found by reading
`set_default_options` rather than by a failing test:

* `PrintStat` defaults to `YES`, which would have written SuperLU's statistics
  into the middle of a BUCHAR program's stdout and broken every golden that ran
  with a pack installed;
* it leaves `RowPerm` and the whole ILU group untouched, so the struct is zeroed
  before use. Nothing on this path reads those fields today, which is exactly
  the condition under which an uninitialised one survives to matter later.

A vendor default is tuned for a standalone driver, not for a library loaded into
someone else's program.

## E3 - reuse stays conservative

Every factor derived from one analysis passes `SamePattern`, the first one
included: the column ordering and the elimination tree are computed once during
`analyze` and never recomputed. That makes "an analysis depends on the pattern
alone" true by construction rather than by convention.

`SamePattern_SameRowPerm` appears nowhere in the adapter. It is faster and wrong
for this ABI - it reuses row pivots chosen for the *previous* values, so a
factor would inherit a pivot sequence selected for numbers no longer present,
and would silently lose accuracy or fail depending on values the analysis never
saw. A backend reuse mode that depends on previous numerical values must never
be exposed as BUCHAR pattern reuse. The pack manifest records the mode and the
lane asserts it, so the claim has a paper trail rather than only a comment.

The factor also copies the permutations rather than borrowing the analysis's,
because the ABI lets a program release an analysis and keep solving. The
`lifetime` probe proves it.

## A provider must export its one symbol deliberately

The ABI says a provider exports exactly one symbol, and on Windows that is not
what a MinGW link does: with no explicitly exported symbol it exports everything
it can reach, which here would have published the whole of SuperLU and its
CBLAS out of the module. Marking the query entry point switches the automatic
export off and leaves precisely it.

Nothing had checked this before - 7-2D's fixtures are small enough that
over-exporting is invisible. The pack lane now reads the PE **export** directory
and asserts the table holds exactly `buchar_direct_provider_v1_query`, so no
later adapter can regress it quietly. `pe_exports` is the mirror of the
`pe_imports` walker 7-2D already had.

## E4 - the oracle, and its verdict on 7-2C

The native sparse LU and SuperLU solve the same 10000-unknown five-point
Laplacian, compared on `||A x - b||` and never on factors or bit-identical
solutions. Both value sets of one analysis are solved, so the comparison covers
refactorization on both sides.

```text
native   6.98e-15   5.17e-16      relative residual, both value sets
SuperLU  2.45e-15   4.54e-16
agreement                1.71e-14  largest relative difference of the solutions
```

**7-2C needed no retro-fix.** DG-7-2-C-A knowingly banked the risk that the
native solver had only ever been checked against the dense reference and exact
solutions; that risk is discharged rather than deferred. The size is what makes
it worth stating: a dense n-by-n of that order is 800 MB, so this is the first
independent check of the native LU at a scale the dense reference cannot reach.

The lane's own guard against the failure that would matter most here is its
first run: with no provider it asserts that the external half **refuses** while
the native half still solves. Without that, a lane whose provider silently
failed to load would compare the native solver against itself and call the
result agreement.

The identical numbers come back from the JIT when the configured path is set,
so AOT hardcoded, AOT dynamic and JIT all agree.

## A shared vendor was attempted, and cannot be built

The pack was meant to ship SuperLU as a DLL, because that is the shape every
real pack has and the shape 7-2F is forced into. It is not buildable, and the
three attempts are worth recording so nobody repeats them:

1. `BUILD_SHARED_LIBS=ON` with the internal CBLAS - `libblas.dll` fails to link
   on `input_error`, `r_imag`, `r_cnjg`, `c_div`, `d_imag`, `d_cnjg`, `z_div`.
   Those live in SuperLU's own `SRC/`, which links against CBLAS in turn. A
   circular dependency, harmless for a static archive and fatal for a Windows
   DLL, which must resolve every symbol at link time.
2. CBLAS built static and handed to a shared SuperLU as `TPL_BLAS_LIBRARIES` -
   configures, then `libsuperlu.dll` fails on `dgemm_`, `dtrsm_`, `zgemm_`,
   `ztrsm_`. Setting a TPL BLAS turns on `-DUSE_VENDOR_BLAS`, which makes
   SuperLU call Fortran-named BLAS; the internal CBLAS exports C names. The two
   are mutually exclusive by design.
3. Static - works, and is what shipped.

Upstream has one `BUILD_SHARED_LIBS` switch governing both targets, so "shared
SuperLU, static CBLAS" is not reachable from the command line either. A shared
SuperLU needs an *external* BLAS, which E1 excludes by name.

## The dependency lane, which is what the attempt was really for

The point of a DLL-linked vendor was never the DLL. It was to prove three
things before 7-2F meets them together with Intel's import boundary: a
non-empty `dependencies` list staged and hash-verified, the import check
generalised from "imports nothing" to "imports exactly what is declared", and -
the one nothing had tested - that the loader resolves a **dependency** from the
provider's own directory while still refusing the working directory and
`%PATH%`.

None of that needs SuperLU. It needs *a* dependency, and the authoritative way
to get one is 7-2D's own move applied one level down: a dependency this
repository owns. So the fixtures gained a ninth member and a library of its own.
`buchar_direct_dependent_v1.dll` carries a real PE import on
`buchar_direct_fixture_kernel.dll`, and that library holds the dense
elimination - so a correct answer is proof the dependency was mapped *and
entered*, not merely present. The fixture's trace log shows the call.

Five placements, all verified, and the fifth was a surprise worth writing down:

| Where the dependency is | Resolves |
| --- | --- |
| beside the provider, in its pack subdirectory | yes |
| beside the application executable | **yes** |
| on `%PATH%` | no |
| in the working directory | no |
| absent | no - `ns_provider_unavailable`, cleanly |

The application directory resolving is `LOAD_LIBRARY_SEARCH_DEFAULT_DIRS` doing
what it documents, and it is correct rather than a hole - that directory is
where the program itself lives, so it is trusted by construction. It is asserted
so a future change to the loader's flags is caught, and recorded because a
packager may legitimately put one shared vendor runtime there instead of
duplicating it under every provider subdirectory. 7-2F has a whole Intel DLL set
and may want exactly that.

Because both modules are repository-owned, this lane **never skips** - unlike
the two SuperLU lanes. It runs on a machine with no vendor SDK anywhere, which
is the property that made 7-2D mergeable and is now inherited.

## E5 - the pack, and what static linking bought

`build_superlu_provider.ps1` is the one documented command: it downloads the
pinned release, verifies its SHA-256, builds SuperLU, builds the adapter, and
stages a pack with its manifest and notices. The adapter target is opt-in on one
explicit `BUCHAR_SUPERLU_ROOT` and there is no discovery - no `find_package`, no
`%PATH%`, no default location. A provider built because an SDK happened to be
installed somewhere is the same defect as a provider loaded because a DLL
happened to be adjacent.

**The pack is one library, and that is a property of static linking rather than
of the design.** SuperLU and its CBLAS are linked in, and the adapter's only
imports are the Windows Universal CRT and `KERNEL32` - so `provider.json`
declares an empty dependency list and the lane verifies it against the import
table as a *set comparison*, which is the form that also fits a non-empty one.
The manifest's `dependencies` and `hashes` are both generated by the packaging
script from what it actually copied, so a pack with a vendor runtime needs no
template change. 7-2F should still not expect an empty set: oneMKL ships a
runtime DLL set, so F4's transitive-runtime work is real work 7-2E got for free.

**MC64 is not in the binary, and that is checked rather than asserted.**
Upstream `License.txt` carries a second, restrictive notice for MC64 whose terms
restrict commercial use. MC64 is reachable only from SuperLU's ILU driver
`dgsisx`, which the adapter does not call, so `dldperm` and `mc64ad` are never
referenced and the static link does not pull them in. The lane reads the
module's symbol table with `dgstrf` as a **positive control**, because "no MC64"
is also the answer for a symbol table that could not be read at all.

The manifest is generated, and nothing reads it at run time - discovery reads
`direct_v1.index` and nothing else, so it cannot make a library loadable. Its
job is to let an operator holding a shipped pack answer what is in it and
whether the bytes are the ones the packager signed off, which the lane makes
checkable by verifying every recorded hash against the file beside it.

One property the layout exercised for the first time: `direct_v1.index` now
carries `superlu/buchar_direct_superlu_v1.dll`, a **pack-relative path with a
directory component**. Every 7-2D fixture sat flat in `providers/`, so this is
the first test of the layout the campaign documents.

## Skipping visibly, which is the phase's own mitigation

The adapter is built only when a packager supplies a SuperLU root, so on any
machine where nobody built it both new lanes print a skip, name the command that
would enable them, appear again in the summary, and leave the exit code alone.
`Lane.skip` is new for this; the phase named the risk directly - an oracle that
cannot run will rot - and a lane that failed would make the suite red for
everyone who never asked for SuperLU, while a lane that quietly passed would let
the oracle rot unnoticed.

## One pre-existing defect fixed, because it blocked the run

`check_direct_providers.py` could not complete on `integration`: `numbers()`
raised `ValueError` on the `HEAPTRC-CENSUS:` line that `BUCLE/HARN-10` added to
every `--heaptrc` report after 7-2D was written. `lines_of` now drops
instrumentation lines, which is the one place every consumer benefits. The
hygiene lane's own `HEAPTRC:` finding check is untouched and still passes - the
census deliberately wears a different prefix.

## Files changed

New:

* `providers/superlu/buchar_direct_superlu.c` - the adapter. **Top level**,
  not under `languages/buchar/`: everything in that tree is compiled INTO
  BUCHAR, and an adapter is the one artifact whose defining property is the
  opposite - it compiles against one published header, outside this repository,
  with no BUCHAR checkout. Two adapters make it a category, and the placement
  keeps it out of the `languages/*/**/*.c` pool the fragment audits walk. The
  ABI header stays at `languages/buchar/providers/`, which is correct: that
  contract is BUCHAR-owned and `check_runtime_fragments.py` check 7 audits it
  there.
* `providers/superlu/provider.json.in` - manifest template
* `tests/providers/buchar_direct_fixture_kernel.c` - the dependent library the
  ninth fixture imports, so dependency resolution is executable with no vendor
* `providers/superlu/licenses/SuperLU-LBNL-BSD-3.txt` - the
  verbatim upstream notice a binary redistribution must reproduce
* `providers/superlu/licenses/NOTICE-buchar-superlu-pack.txt` -
  project-authored, states what the built module contains
* `src/scripts/windows/providers/build_superlu_provider.ps1` - fetch and build
* `tests/providers/probes/differential/main.bu` - the oracle probe
* `docs/languages/buchar/runtime/superlu_provider_packaging.md` - the recipe

Changed:

* `CMakeLists.txt` - the opt-in adapter target on `BUCHAR_SUPERLU_ROOT`, with
  configure-time validation of the root and its index width; the fixture
  dependency target and `LINK_KERNEL`. The adapter's `DEPENDS` now names the
  vendor archives too - without them a rebuilt SuperLU left the adapter
  untouched (`ninja: no work to do`) and the shipped DLL silently kept whatever
  library it was first linked against.
* `tests/providers/buchar_direct_fixture.c` - `FIXTURE_DEPENDENT`, a ninth and
  WELL-FORMED fixture whose numerical core is the separate library
* `tests/providers/check_direct_providers.py` - three lanes, `Lane.skip`,
  `Lane.below`, `pe_exports`, `third_party_imports`, `stage_provider_pack`,
  `values_of`, and the instrumentation filter
* `docs/todo.md`, `docs/done.md`, `docs/references/phases/buchar-7-2.md`,
  `docs/languages/buchar/readme.md`,
  `docs/references/development/phase_index.md`

**Generated files regenerated.** `bucle gen --language {buchar,pascalli,bubas}`
before this phase's first Dev build, as policy requires for a fresh worktree.
No canonical grammar, AST, semantic or lowering input changed, so no product
changed and `bucle submit` was not needed.
`python tests/docs/generate_phase_index.py`.

## Validated

* **E1 spike** - SuperLU 7.0.1 configured and built with internal CBLAS and
  64-bit indices; factor, solve, and a `SamePattern` refactorization all exact.
* **Builds** - `llvm-mingw-release-dev` and `llvm-mingw-release-stable` both
  configure and build clean. Stable carries no provider root and reports the
  adapter as not built, which is the "external-provider root absent" case.
  The adapter compiles with `-Wall -Wextra` and no warning.
* **`python tests/providers/check_direct_providers.py --build dev`** - 94
  checks pass, 42 of them new. All eight 7-2D fixtures still pass.
* **`--build stable`** - the dependency lane RUNS (both its modules are
  repository-owned); the two SuperLU lanes skip visibly and the summary reports
  them; exit code 0.
* **`BUCLE_BUILD=dev python tests/runtime/check_runtime_fragments.py`** - holds,
  including the public-provider-ABI-header limits with the new adapter present.
* **BUCHAR compile parity** - 978 passed, 0 failed.
* **PASCALLI compile parity** - 101 passed, 0 failed.
* **BUBAS** - frontend 15 passed, compile 17 passed, 0 failed.
* **JIT** - `bucle run` on the differential probe solves natively with no pack
  reachable (the documented `bucle run` behaviour, since discovery anchors on
  `bucle.exe`), and reaches SuperLU through `BUCHAR_DIRECT_PROVIDER` with
  numbers identical to both AOT modes.
* `git diff --check` clean; every new file is LF.

## Remaining risk

* **`complex128` and 32-bit-index provider paths are still untested**, exactly
  as after 7-2D. SuperLU was built with double-complex support, but the adapter
  implements `real64` only and reports `CAP_COMPLEX128` false, so the ABI's
  complex arm still has no exercised implementation behind it.
* **`--fault-alloc` cannot reach a provider's own allocations.** The redirect
  pass is a module pass over the program's modules and an adapter is a separate
  module with its own CRT, so its internal `malloc` is invisible to the regime.
  The host side of every provider failure path is still covered. SuperLU also
  aborts rather than returning on some allocation-failure paths, which no
  adapter can convert into a status.
* **`CAP_TRANSPOSE_SOLVE` is implemented and unexercised end to end.** The
  registry sends `transpose = 0` on every call because BUCHAR has no spelling
  for a transpose solve, so the adapter's `TRANS` arm is reachable only from a
  future language surface.
* **No performance measurement.** The differential lane is a correctness oracle
  only. Native and SuperLU factorization time, fill, and memory were not
  compared, so the fill-reducing-ordering note in `docs/todo.md` remains the
  outstanding quality lever for the native solver and is not informed by this
  phase.
* **One version is pinned and verified; others are not.** The script carries a
  SHA-256 for SuperLU 7.0.1 and refuses a version with no pinned hash unless one
  is supplied, so an unpinned upgrade is a deliberate act. Only 7.0.1 has been
  built and tested here.
* **No pack in this repository ships a vendor DLL.** The dependency machinery -
  a non-empty `dependencies` list, its hashes, the set-comparison import check,
  and the loader's resolution rules - is proven against a repository-owned
  provider-and-dependency pair, which is authoritative for the *mechanism* and
  says nothing about any particular vendor's runtime. 7-2F is the first pack
  with a real one, and it meets Intel's import boundary at the same time.
* **`.ps1` is new to `src/scripts/windows/`**, whose existing files are `.bat`.
  A fetch with hash verification, an archive extraction, and manifest templating
  are not reasonably a batch file, and the repository's documented commands are
  already PowerShell. Worth a maintainer glance as a convention call.
