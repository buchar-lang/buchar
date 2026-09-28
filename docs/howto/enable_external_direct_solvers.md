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
| developing BUCLE / BUCHAR itself | not here - see below | the opt-in CMake roots and the verification lanes |

**Building a pack is a separate job, and this page does not cover it.** It
needs the full BUCLE toolchain and the vendor SDKs, and it is documented in the
BUCHAR source repository under `docs/howto/build_direct_solver_providers.md`,
with a reference page for each pack beside it.

**You already have one.** Your BUCHAR installation ships a complete, working
SuperLU pack, and Part 1 starts there. Intel oneMKL needs one extra step,
because its runtime is Intel's to give you and not ours to redistribute; that
step is in Part 1 too.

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

### The simplest case: the SuperLU pack your installation already carries

Your installation has a `providers/` directory beside `buchar.exe`:

```text
buchar.exe
providers/
    direct_v1.index
    superlu/
        buchar_direct_superlu_v1.dll
        libsuperlu.dll
        provider.json
        licenses/
    onemkl/
        buchar_direct_onemkl_v1.dll        (needs Intel's runtime - see below)
```

SuperLU is complete and needs nothing added. It offers **LU only**; ask it for
a Cholesky and it answers `ns_provider_capability_missing`, which is a refusal
rather than a wrong answer.

**Where a provider is found depends on which executable is running**, and this
is the one consequence of the discovery rule that catches people out. The
rule is *the directory of the running executable*, and when you use
`buchar run` the running executable is `buchar.exe` itself:

| What you run | Finds the installation's pack? |
| --- | --- |
| `buchar run model.bu` | **yes** — `buchar.exe` is the running executable and the pack is beside it |
| a compiled `model.exe`, nothing beside it | **no** |
| a compiled `model.exe` with `providers/` copied beside it | **yes** |
| anything, with `BUCHAR_DIRECT_PROVIDER` set | **yes**, and it is the only candidate |

So a solve that used SuperLU under `buchar run` will quietly use the native
solver once you compile it and ship the executable alone — if its policy is
`dfp_auto`. Under `dfp_external_required` it fails instead, visibly, which is
what that policy is for.

To give a compiled program the same backend, copy the directory:

```powershell
Copy-Item "$env:LOCALAPPDATA\Programs\Buchar\providers" .\providers -Recurse
```

### Adding Intel oneMKL

The adapter ships; Intel's runtime does not, because it is Intel's to license
to you and not ours to pass on. If you have oneMKL installed, one copy makes
the adapter work.

**Why a copy, rather than pointing at your installation.** A provider's
dependencies resolve from the provider's own directory and never from
`%PATH%` — the table above says so, and it is a deliberate refusal, not an
omission. Intel's `setvars.bat` puts oneMKL on `%PATH%`. So an oneMKL that is
installed, on `%PATH%`, and working for every other program on the machine is
still invisible here, and the adapter reports `ns_provider_unavailable`. The
files have to be beside the adapter.

Copy them from your own oneMKL into the adapter's directory:

```powershell
$mkl  = "C:\Program Files (x86)\Intel\oneAPI\mkl\latest\bin"
$pack = "$env:LOCALAPPDATA\Programs\Buchar\providers\onemkl"

# The dispatcher, the core, the threading layer, and the OpenMP runtime that
# the threading layer imports - which is the one file everybody forgets.
Copy-Item "$mkl\mkl_rt.3.dll", "$mkl\mkl_core.3.dll",
          "$mkl\mkl_intel_thread.3.dll" $pack

# At least the baseline CPU kernel. A MISSING KERNEL DOES NOT DIAGNOSE - it
# crashes on the first factorization - so this one is not optional. Add the
# optimised kernels your CPU supports; mkl_def is the one that runs anywhere.
Copy-Item "$mkl\mkl_def.3.dll" $pack
Copy-Item "$mkl\mkl_avx2.3.dll", "$mkl\mkl_avx512.3.dll" $pack

# libiomp5md.dll belongs to the compiler package rather than to MKL, so it may
# sit one directory up in the oneAPI tree.
Copy-Item "$mkl\..\..\compiler\latest\bin\libiomp5md.dll" $pack
```

Then add the adapter to the index, which is what makes it a candidate at all —
a library the index does not name is never loaded, however plainly it is
there. Put it above or below `superlu` depending on which you want tried
first:

```text
# BUCHAR direct-solver provider pack index.
onemkl/buchar_direct_onemkl_v1.dll
superlu/buchar_direct_superlu_v1.dll
```

Two things to know before you start. The adapter imports `mkl_rt.3.dll` by
that exact name, so it needs an oneMKL of the matching major version; a
different one is a refusal rather than an attempt. And Intel's licence terms
travel with Intel's files — copy the licensing texts from
`share/doc/mkl/licensing/` in your oneMKL into the pack's `licenses/`
directory if the pack will ever leave your machine.

### The general case: an application that ships its own pack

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
falls back, so its status is the answer. These four outcomes are measured
rather than described:

| What you did | What you get |
| --- | --- |
| nothing; `buchar run` from the installation | success — the shipped SuperLU answers |
| a compiled program with no pack beside it, `dfp_external_required` | `ns_provider_unavailable` |
| the same, `dfp_auto` | success, from the **native** solver — no error, and no provider either |
| the oneMKL adapter with no Intel runtime beside it | `ns_provider_unavailable` — it loaded, and its imports did not resolve |

The third row is the one to be deliberate about: `dfp_auto` is defined not to
treat a missing provider as an error, so a deployment that silently lost its
pack still computes correct answers, more slowly, and says nothing. If you
need to know, ask for `dfp_external_required`.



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
buchar compile --emit exe -O 2 -o <outdir> simulation.bu
```

`import math.sparse;` resolves `math/sparse.bu` beside your source file first,
then under each module search root: `BUCLE_MODULE_PATH`,
`--languages-dir`, and finally `<working directory>/languages/buchar/stdlib/`
(the shipped `buchar` CLI searches them in that order). From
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

**Compare on your own matrix, not on a benchmark.** Which backend wins depends
on the sparsity pattern, the ordering and the right-hand side count of *your*
problem, so the comparison worth making is the one above: run your simulation
three times, once per setting of `BUCHAR_DIRECT_PROVIDER`, and time it.

Time it inside the program rather than with a stopwatch. `now()` returns a
monotonic reading, so bracketing the factorisation and the solve separately
tells you which of the two a provider actually changed - a pack that halves
factorisation time and leaves the solve alone is a different result from one
that speeds up both, and only the split shows it.

Report `numerical_status` alongside the timings. A provider that is faster and
returns a worse residual has not won, and the status is where that shows.

### Shipping your simulation

Put the `providers/` directory beside your executable, exactly as in Part 1, and
ship the two together. Your build does not need to know a provider exists: the
pack is added to the deployment, not linked into the program.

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
