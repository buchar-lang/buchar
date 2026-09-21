<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# How to enable the SuperLU and oneMKL direct solvers

BUCHAR ships one sparse direct solver of its own, compiled into every program.
SuperLU and Intel oneMKL PARDISO are **optional external backends**: separate
DLLs, built by a packager, loaded at run time, present in no default install.

This page is the operational route from nothing installed to a working external
solver, written for the three people who need different halves of it:

| You are | Read | You need |
| --- | --- | --- |
| running a BUCHAR application on a target machine | [Part 1](#part-1--the-target-machine) | a pack in the right place, or one environment variable |
| writing BUCHAR simulations | [Part 2](#part-2--the-simulation-developer) | what to write in `.bu`, and how to test both backends |
| developing BUCLE / BUCHAR itself | [Part 3](#part-3--the-buclebuchar-developer) | the opt-in CMake roots and the verification lanes |

Reference pages, for the detail this recipe deliberately omits:
[`SuperLU provider packaging`](../languages/buchar/runtime/superlu_provider_packaging.md)
and [`Intel oneMKL PARDISO provider pack`](../languages/buchar/runtime/onemkl_provider_pack.md).

---

## The mechanism, in one page

Everything below follows from four rules. Read them once and the rest is
mechanical.

**A compiled BUCHAR program needs no provider.** It is one executable carrying
the native solver and imports no adapter at link time. A missing provider is
never a link error and never stops a program starting.

**Discovery inspects exactly two places, and nothing else.**

1. `BUCHAR_DIRECT_PROVIDER` — an absolute path to **one** provider library.
   When it is set it is the only candidate, so a misconfigured deployment
   reports its own failure instead of quietly loading something else.
2. `<directory of the running executable>/providers/direct_v1.index` — a UTF-8
   text file listing candidate libraries by pack-relative path, one per line,
   in the packager's priority order, with `#` starting a comment.

Not the working directory, not `%PATH%`, not the registry, not the compiler
installation. A library the index does not name is not loaded, however plainly
it sits in the directory: a directory scan would load whatever is present,
which is a preloading vector.

**A provider's own dependencies resolve from the provider's own directory.**
The vendor runtime — `libsuperlu.dll`, Intel's `mkl_*.dll` set — goes *beside
the adapter*, inside its pack subdirectory:

| Where a vendor DLL sits | Found? |
| --- | --- |
| beside the adapter, in its pack subdirectory | yes — the intended place |
| beside the application executable | yes |
| on `%PATH%` | **no** |
| in the working directory | **no** |

**The program chooses a policy, never a vendor.** BUCHAR has four
`direct_provider_policy` values and no way to name Intel or SuperLU:

| Policy | Behaviour |
| --- | --- |
| `dfp_native` | the built-in solver, always. Never reaches a provider, so the same program on the same input gives the same answer whatever is installed beside it |
| `dfp_auto` | a provider if one can be acquired, otherwise native. Never the dense reference. A missing provider is not an error |
| `dfp_external_required` | a provider, or a distinguishable failure. **Never** falls back |
| `dfp_dense_reference` | the dense reference backend, for validation |

Which pack answers `dfp_auto` and `dfp_external_required` is decided by the
deployment. Comparing SuperLU against oneMKL is therefore the *same executable
run twice under different environments*, never one program choosing between
them.

---

## Part 1 — the target machine

You have a BUCHAR application and want an external solver behind it.

### The normal case: the application ships a pack

A deployed application is an executable with a `providers/` directory beside
it:

```text
simulation.exe
providers/
    direct_v1.index
    superlu/
        buchar_direct_superlu_v1.dll
        libsuperlu.dll
        provider.json
        licenses/
    onemkl/
        buchar_direct_onemkl_v1.dll
        mkl_rt.3.dll  mkl_core.3.dll  mkl_intel_thread.3.dll  libiomp5md.dll
        mkl_def.3.dll  mkl_mc3.3.dll  mkl_avx*.3.dll        (the CPU kernels)
        provider.json
        licenses/
```

The exact Intel file set is whatever `stage_pack.py` copied and recorded in
that pack's `provider.json`; it is not a list to reproduce by hand.

**There is nothing to install and nothing to configure.** No `%PATH%` entry, no
registry key, no Intel redistributable installer. Copy the executable and its
`providers/` directory together and the whole thing relocates; move them apart
and the provider stops being found.

`direct_v1.index` decides which of the two answers first. It is the packager's
priority list, and editing it is the supported way for an operator to change
that order or to disable a backend without deleting files:

```text
# BUCHAR direct-solver provider pack index.
# One pack-relative library path per line, in priority order.
onemkl/buchar_direct_onemkl_v1.dll
superlu/buchar_direct_superlu_v1.dll
```

### The override: one environment variable

To point a program at a pack installed elsewhere, or to force one specific
backend for a single run:

```powershell
$env:BUCHAR_DIRECT_PROVIDER = "D:/packs/onemkl/buchar_direct_onemkl_v1.dll"
.\simulation.exe
```

It must be an **absolute path to the adapter DLL itself**, not to a directory.
While it is set it is the *only* candidate: the executable-relative pack is not
consulted, so a wrong path reports an unavailable provider rather than silently
using the pack you were trying to override. Clear it to go back:

```powershell
Remove-Item Env:\BUCHAR_DIRECT_PROVIDER
```

### Checking that it worked

Run a program whose solve asks for `dfp_external_required`. That policy never
falls back, so its status is the answer:

| Status | Meaning | Fix |
| --- | --- | --- |
| success | the provider answered | — |
| `ns_provider_unavailable` | nothing was found, or it could not be loaded | wrong directory, missing vendor DLL beside the adapter, or a path in `BUCHAR_DIRECT_PROVIDER` that does not exist |
| `ns_provider_incompatible` | found and loaded, but its ABI or architecture does not match | a pack built for a different BUCHAR or a different CPU architecture |
| `ns_provider_capability_missing` | loaded and healthy, but it does not implement what was asked | see the capability table below — SuperLU has no Cholesky |

A program written with `dfp_auto` will not tell you any of this: it silently
uses the native solver when no provider is present, which is the point of that
policy. Diagnose with a `dfp_external_required` build.

### What each backend can actually do

| Factor class | native | SuperLU | oneMKL PARDISO |
| --- | --- | --- | --- |
| `dfc_lu` | yes | yes | yes |
| `dfc_llt` (Cholesky) | yes | **no** | yes |
| `dfc_ldlt` | yes | **no** | yes |
| `dfc_qr` | `dfp_dense_reference` only | no | no |

SuperLU is sequential and offers LU only; a Cholesky request reaches it and is
refused with `ns_provider_capability_missing` rather than being served by
something else. That is the capability negotiation working, not a failure.

`dfc_qr` is served by the dense reference backend alone. Under `dfp_native` it
reports a missing capability rather than quietly densifying — a silent
densification would turn a packaging mistake into an out-of-memory or a run
that never ends, which is what the whole policy set exists to prevent.

### Two things specific to oneMKL

**The pack is large — around 400 MiB.** `mkl_rt.3.dll` is a dispatcher that
loads a CPU-specific kernel at run time on *your* machine, so a redistributable
pack has to carry the baseline kernel plus the optimised ones. A pack staged
`--kernels minimal` carries the baseline alone and is correct only on the
machine that staged it.

**A missing kernel crashes rather than diagnosing.** If a oneMKL pack was
assembled by hand and a kernel DLL is absent, the first factorization
segfaults; there is no clean status for it. Use `stage_pack.py` (Part 3) rather
than copying files by hand — it treats an absent runtime file as fatal at
staging time for exactly this reason.

### Licensing

The `licenses/` directory inside each pack is part of the pack. SuperLU's BSD-3
notice must be reproduced with any binary redistribution; Intel's royalty-free
redistribution permission does not make the result open source and does not
remove the duty to ship Intel's terms with it. Do not strip either directory.

---

## Part 2 — the simulation developer

### What you write

`direct_analyze_into` takes four arguments: the matrix, the factor class, the
**policy**, and the destination.

```buchar
import math.sparse;

var a: sparsematrix[float, n, n] = sparsematrix[float, n, n](build);
var analysis: direct_analysis;
var factor: direct_factor;
var x: vector[float, n];

let analyzed := sparse_status_from_native(
    direct_analyze_into(a, dfc_lu, dfp_auto, ref analysis));
let factored := sparse_status_from_native(
    direct_factor_into(analysis, a, ref factor));
let solved := sparse_status_from_native(
    direct_solve_into(factor, b, ref x));

direct_release(ref factor);
direct_release(ref analysis);
```

**Choose the policy by what your program should do when no pack is installed.**

- `dfp_auto` for code that must run anywhere. It uses a provider when the
  deployment supplies one and the native solver when it does not, and never
  reports an error for the absence.
- `dfp_external_required` when the external solver is a hard requirement — a
  problem size the native solver cannot reach in acceptable time, say. It fails
  loudly and distinguishably instead of quietly running for a week.
- `dfp_native` when reproducibility matters more than speed. It never reaches a
  provider, so the answer does not depend on what is installed beside the
  executable.

**You cannot name SuperLU or oneMKL in BUCHAR, by design.** The language has no
vendor vocabulary, so no BUCHAR program can depend on a particular library being
installed. If you need to compare the two, you run the same program twice under
different environments — see below.

An analysis is reusable while the sparsity pattern is unchanged: factor
repeatedly from one analysis after the *values* change. That is the pattern the
whole interface is shaped around, and it is where the external backends earn
their keep.

### Compiling

```powershell
bucle compile --language buchar --emit exe -O 2 -o <outdir> simulation.bu
```

`import math.sparse;` resolves `math/sparse.bu` beside your source file first,
then under each module search root: `-I`/`--module-path`, `BUCLE_MODULE_PATH`,
`--languages-dir`, and finally `<working directory>/languages/buchar/stdlib/`
(full order in [`bucle compile`](../cli/compile.md#module-search-roots)). From
the repository root nothing needs to be passed. From anywhere else, name the
library root, for example `-I <repo>/languages/buchar/stdlib`; otherwise the
import fails with `module not found: math.sparse (searched: ...)`, listing every
directory it tried.

The resulting executable carries the native solver and imports no adapter. It
is complete on its own; a pack is added later, beside it.

### Testing both backends on your machine

Build or obtain both packs (Part 3 builds them; a released BUCHAR distribution
may ship them), then switch with the environment variable:

```powershell
$env:BUCHAR_DIRECT_PROVIDER = "<...>/providers/superlu/buchar_direct_superlu_v1.dll"
.\simulation.exe

$env:BUCHAR_DIRECT_PROVIDER = "<...>/providers/onemkl/buchar_direct_onemkl_v1.dll"
.\simulation.exe

Remove-Item Env:\BUCHAR_DIRECT_PROVIDER   # back to native / the pack
```

The repository's own comparison already exists and needs no new program:

```powershell
python benchmarks/buchar/linear_solve/run.py --build dev --mode accuracy
python benchmarks/buchar/linear_solve/run.py --build dev --onemkl
```

It sweeps every solver BUCHAR can reach across each backend that is built, and
reports degrees of freedom, stored nonzeros, time, and iterations to a required
accuracy. A backend whose pack is not built is skipped visibly, printing the
command that would enable it. See
[`benchmarks/buchar/linear_solve/README.md`](../../benchmarks/buchar/linear_solve/README.md).

### Shipping your simulation

Put the `providers/` directory beside your executable, exactly as in Part 1, and
ship the two together. Your build does not need to know a provider exists: the
pack is added to the deployment, not linked into the program.

---

## Part 3 — the BUCLE/BUCHAR developer

Both adapters are **opt-in and absent from every ordinary build**. Each is
guarded by its own CMake cache variable, empty by default, and adds no target
at all when unset. Both release presets must configure and build with every
external-provider root absent — a provider that got built because an SDK
happened to be installed somewhere is the same defect as a provider that got
loaded because a DLL happened to be adjacent.

That is why you see this at configure time, and why it is not a warning to fix:

```text
-- BUCHAR/7-2E: SuperLU adapter not built (BUCHAR_SUPERLU_ROOT is unset)
-- BUCHAR oneMKL PARDISO provider: not built (BUCHAR_ONEMKL_ROOT is unset)
```

### Do not edit `CMakePresets.json`

A machine-local SDK path in the tracked preset would make every configure on
every machine try to build the adapters, and would commit one developer's
directory layout. Pass the root as `-D` on the configure line instead. Both
variables are `set(... CACHE PATH ...)` with an empty default, so **a value you
pass once persists in the cache** across later `cmake --preset` runs — you do
not repeat it on every reconfigure.

Prerequisites: `cmake` and `ninja` on `PATH`, and network access for the
SuperLU fetch. Everything is built by the private LLVM-MinGW toolchain named in
the preset, never by whatever compiler is on `PATH`: an adapter must be compiled
by exactly the toolchain the program that will load it was compiled by.

### SuperLU — one command

There is no separate download step. The script fetches the pinned release,
verifies its SHA-256, builds it, links the shared library, reconfigures the
preset with the resulting root, builds the adapter, and stages a pack:

```powershell
powershell -File src/scripts/windows/providers/build_superlu_provider.ps1 -Build stable
```

`-Build dev|stable` selects which release tree receives the adapter target.
Useful parameters: `-SkipFetch -SkipSuperluBuild` rebuilds the adapter alone,
`-Application <name>` names the directory under `out/package/`, and
`-Version <v>` with `-SourceSha256 <hash>` builds a release other than the
pinned one — a version with no pinned hash is refused rather than fetched
unverified.

The build configuration is fixed and each choice is a requirement: sequential
(not SuperLU_MT or _DIST), internal CBLAS, 64-bit indices
(`XSDK_INDEX_SIZE=64`, because BUCHAR indices are `i64`), and static archives as
the input to the one shared library the pack ships. CMake refuses a root that
does not match, naming the missing file.

Where things land:

```text
local/providers/superlu/src/                    downloaded tarball, unpacked
local/providers/superlu/<ver>/<target>/devel/   headers and archives (the CMake root)
local/providers/superlu/<ver>/<target>/redist/  libsuperlu.dll
out/build/<preset>/providers/superlu/           the built adapter
out/package/<app>/providers/superlu/            the staged pack
```

### oneMKL — configure, build, stage

Point `BUCHAR_ONEMKL_ROOT` at the oneMKL **version** directory, the one holding
`include/`, `lib/` and `bin/`:

```powershell
cmake --preset llvm-mingw-release-stable `
      -DBUCHAR_ONEMKL_ROOT="C:/Program Files (x86)/Intel/oneAPI/mkl/2026.1"
cmake --build --preset build-llvm-mingw-release-stable
```

Prefer the versioned directory over the `latest` junction, so the runtime you
stage is the one the adapter was compiled against. A root that is not an oneMKL
installation is rejected at configure time with a message naming the missing
file — `include/mkl_pardiso.h`, `lib/mkl_rt.lib`, or a header declaring no
`pardiso_64` — rather than failing later as a compiler diagnostic.

Staging is a separate step and has to be, because the adapter imports Intel's
`mkl_rt` dispatcher and the loader resolves a provider's dependencies from the
provider's own directory alone:

```powershell
python providers/onemkl/stage_pack.py `
    --onemkl-root "C:/Program Files (x86)/Intel/oneAPI/mkl/2026.1" `
    --adapter out/build/llvm-mingw-release-stable-win/providers/onemkl/buchar_direct_onemkl_v1.dll `
    --out out/package/<application>
```

`--kernels redistributable` is the default and is what a shipped pack needs;
`--kernels minimal` is correct only for a pack that will run on the machine that
staged it. The script downloads nothing — it copies from the root you name.

To go back to a build with no provider, reconfigure with the variable empty:

```powershell
cmake --preset llvm-mingw-release-stable -DBUCHAR_ONEMKL_ROOT=
```

### Stage SuperLU first, then oneMKL

The two packagers treat `direct_v1.index` differently, and the difference is
load-bearing: **`stage_pack.py` appends** its line, while the SuperLU script
**rewrites** the index with its own. Staging SuperLU into an application
directory that already carries a oneMKL entry therefore removes that entry —
the oneMKL files stay on disk, and the library stops being a candidate, which
is the failure mode the index exists to make deliberate.

Stage SuperLU first and oneMKL second, or edit the index by hand afterwards.

### Making it survive a cache delete

`Delete Cache and Reconfigure` discards the cached roots. For a durable
per-machine setting use `CMakeUserPresets.json` at the repository root — it is
already in `.gitignore`:

```json
{
  "version": 3,
  "configurePresets": [
    {
      "name": "llvm-mingw-release-stable-providers",
      "inherits": "llvm-mingw-release-stable",
      "cacheVariables": {
        "BUCHAR_ONEMKL_ROOT": "C:/Program Files (x86)/Intel/oneAPI/mkl/2026.1",
        "BUCHAR_SUPERLU_ROOT": "E:/.../local/providers/superlu/7.0.1/x86_64-w64-mingw32/devel"
      }
    }
  ],
  "buildPresets": [
    {
      "name": "build-llvm-mingw-release-stable-providers",
      "configurePreset": "llvm-mingw-release-stable-providers"
    }
  ]
}
```

Two things to get right. A new configure preset needs its **own build preset** —
`--build --preset build-llvm-mingw-release-stable` does not match it. And let it
inherit `binaryDir` unchanged: the harness resolves `--build stable` by the
fixed directory `out/build/llvm-mingw-release-stable-win`, not by preset name,
so an overridden binary directory silently takes the tree out of the harness's
view.

### Where the adapters land, and why not beside `bucle.exe`

```text
out/build/<preset>/providers/superlu/buchar_direct_superlu_v1.dll
out/build/<preset>/providers/onemkl/buchar_direct_onemkl_v1.dll
```

Never in `bin/Release/`. A provider the compiler could reach would let a test
pass because a developer installation supplied a DLL — the same failure the
runtime discovery policy exists to prevent.

### Verification

```powershell
python tests/providers/check_direct_providers.py --build <dev|stable>
python tests/providers/check_onemkl_provider.py --onemkl-root <root>
```

The first audits the registry, the loader and the pack layout against
repository-owned fixture libraries, so it needs no vendor SDK at all; its
SuperLU lanes add a differential comparison against the native solver on a
10000-unknown system when an adapter has been built. The second compiles the
oneMKL adapter, checks its exports and imports, stages a pack, and runs the
conformance driver against the frozen ABI with Intel absent from `%PATH%`, then
again after relocating the pack.

Both **skip visibly** when the SDK they need is absent, printing the command
that would enable them and exiting zero. An oracle whose absence looked like a
failure stops being run; one whose absence is silent is worse than useless.

### The rule that governs adapter code

Vendor names stay inside the adapter. `SuperMatrix`, `superlu_options_t`,
PARDISO's `mtype`, vendor `info` integers and vendor enums are translated at the
adapter boundary into the neutral vocabulary of
`languages/buchar/providers/buchar_direct_provider_v1.h` — the one file a
third-party adapter includes from this repository. No vendor name appears in
BUCHAR semantics, and a BUCHAR program cannot name a provider at all.

---

## Troubleshooting

| Symptom | Cause |
| --- | --- |
| `ns_provider_unavailable`, pack looks present | the adapter is not listed in `providers/direct_v1.index`, or the index was rewritten by a later staging step |
| `ns_provider_unavailable`, index looks right | a vendor DLL is missing from the adapter's own directory. `%PATH%` does not count |
| `ns_provider_unavailable` only after moving files | the executable and its `providers/` directory were separated; discovery is relative to the executable, not the working directory |
| `ns_provider_capability_missing` from SuperLU | a Cholesky class was requested. SuperLU offers LU only |
| `ns_provider_incompatible` | the pack was built against a different provider ABI or architecture |
| a solve silently uses the native solver | the program asked for `dfp_auto`. Rebuild with `dfp_external_required` to see the real reason |
| segfault on the first factorization with oneMKL | a CPU kernel DLL is missing from the pack. Re-stage with `stage_pack.py` |
| `module not found: math.sparse` when compiling | none of the directories the message lists holds `math/sparse.bu`; pass `-I <repo>/languages/buchar/stdlib` or run from the repository root |
| CMake says the adapter is not built | `BUCHAR_SUPERLU_ROOT` / `BUCHAR_ONEMKL_ROOT` is unset. That is the default and is correct for an ordinary build |
| CMake refuses the SuperLU root | it must be the `devel/` tree the packaging script installs, with a sibling `redist/libsuperlu.dll` and `XSDK_INDEX_SIZE=64`; a plain SuperLU install is not one |
