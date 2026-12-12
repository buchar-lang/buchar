<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/7-2E2 - SuperLU as a shared vendor DLL

**Commit:** `69bb3ff9` (2026-09-03)

The SuperLU pack is now the two-file shape every vendor pack has:
`libsuperlu.dll` beside the adapter, which links it through an import library
and is itself loaded by 7-2D's discovery. 7-2E shipped one statically linked
library and recorded a shared build as impossible. **It is not, and this phase
supersedes that.**

## The error was a framing artifact, which is the part worth keeping

7-2E made three attempts and all three assumed upstream's
`-DBUILD_SHARED_LIBS=ON`. That switch builds SuperLU and CBLAS as **two** DLLs,
and CBLAS cannot be one: it needs `input_error`, `d_imag`, `z_div` and others
from SuperLU's own `SRC/`, which links against CBLAS in turn, and a Windows DLL
must resolve every symbol at link time. Handing the static CBLAS back as
`TPL_BLAS_LIBRARIES` fails differently - that enables `-DUSE_VENDOR_BLAS`, and
SuperLU then calls Fortran-named BLAS the internal CBLAS does not export.

All true, and none of it supports the conclusion that was drawn. What is
impossible is *upstream's shared layout*. Merging both archives into a **single**
DLL is a different question, linking is the packager's to do rather than
upstream's, and the answer is yes. Three failures inside one framing is not the
same as exploring the problem.

The maintainer caught it by asking why the two libraries were being split at all
when static linking merges them into the executable.

## What actually blocked the merged link

Narrower than reported, and nothing to do with circularity. Whole-archiving both
archives leaves `r_imag`, `r_cnjg` and `c_div` undefined - the **single**
precision complex helpers, referenced from CBLAS's `icamax`, `cdotc`, `cgemv`
and `ctrsv`. CBLAS compiles all four precisions unconditionally; SuperLU's
`SRC/` compiles only the enabled ones, and this recipe sets
`-Denable_single=OFF -Denable_complex=OFF`, so `scomplex.c` was never built.

The fix is the static executable link's own rule - pull BLAS by reference, not
wholesale:

```text
clang -shared -o libsuperlu.dll \
  -Wl,--whole-archive trimmed.a -Wl,--no-whole-archive \
  libblas.a -Wl,--out-implib,libsuperlu.dll.a -lm
```

`--whole-archive` on SuperLU, because that is what is being published. Plain on
BLAS, so the single-complex routines are never pulled and their missing helpers
are never referenced.

One more trap cost a run: **the output name is baked into the import library.**
Linking to `libsuperlu_trimmed.dll` and renaming the file afterwards produces an
adapter whose import table names something the pack does not contain, and the
only symptom is a provider reporting unavailable. The DLL is linked directly
under its shipping name.

## What did not change

Most of the phase's value is in this list:

- **the dynamic loader** - no BUCLE change. `LOAD_LIBRARY_SEARCH_DLL_LOAD_DIR`
  already resolves a vendor DLL from the provider's own directory, which 7-2E's
  dependency lane had proven against a repository-owned pair;
- **the provider ABI, the registry fragment, discovery policy;**
- **the adapter's C source** - not one line. It compiles unchanged against an
  import library instead of an archive;
- **the pack format and `direct_v1.index`;**
- **the dependency machinery.** `dependencies` and `hashes` generation, the
  set-comparison import check and the resolution rules are 7-2E's work; this
  phase populates them. `provider.json.in` needed no edit at all.

The differential probe reproduces 7-2E's committed numbers exactly - `6.98e-15`
and `5.17e-16` native, `2.45e-15` and `4.54e-16` SuperLU, solutions agreeing to
`1.71e-14`. Identical, not merely close: the same code is running, reached
through a different link.

## MC64 stopped being free

The static link excluded MC64 by never referencing it. `--whole-archive` pulls
every object, so it came back - 13 symbols including `mc64ad_` and `dldperm`,
and with them a notice restricting commercial use. The exclusion is now
deliberate: the script removes five objects from a *copy* of the archive before
linking.

```text
mc64ad.c.obj  dldperm.c.obj  zldperm.c.obj  dgsisx.c.obj  zgsisx.c.obj
```

The two ILU drivers go because they are `dldperm`'s only callers; without them
the link would not close. No vendor source is modified - the objects are simply
not shipped.

## The lane trap, which was worse than the roadmap predicted

The MC64 and `dgstrf` checks read the *adapter's* symbol table. The roadmap said
retargeting them was needed because the adapter would no longer contain
`dgstrf`, so the positive control would fail loudly.

**That was wrong, and the truth is more dangerous.** MinGW emits an import thunk
into the importing module, so `llvm-nm` on the adapter still reports `T dgstrf`
- a *defined* text symbol. The positive control would have passed. The MC64
assertion beside it would then have narrowed, silently and with nothing going
red, from "MC64 is not in the pack" to "the adapter does not import MC64" -
trivially true of an adapter that never calls it. A licensing claim would have
quietly become a tautology.

Both checks now read `libsuperlu.dll`. The positive control proves the symbol
table is readable; the *target* is what makes it prove the right thing.

## The build tree is a complete provider

The adapter cannot load without its vendor DLL beside it, so CMake copies
`libsuperlu.dll` into `out/build/<preset>/providers/superlu/`. Without that,
pointing `BUCHAR_DIRECT_PROVIDER` at a freshly built adapter would fail with no
symptom other than an unavailable provider - and every lane that uses the
build-tree adapter, the differential oracle included, would have gone dark.

## Files changed

* `src/scripts/windows/providers/build_superlu_provider.ps1` - the object trim
  and the shared link; `$dependencyFiles` now carries the vendor DLL. Every
  `-Wl,` argument is quoted, because PowerShell reads the comma as a parameter
  separator and will not parse the line otherwise.
* `CMakeLists.txt` - the root now requires `lib/libsuperlu.dll.a` and a sibling
  `redist/libsuperlu.dll`, both named in the failure messages; the adapter links
  `-lsuperlu` alone and the vendor DLL is copied beside it.
* `tests/providers/check_direct_providers.py` - MC64 and its positive control
  retargeted to the vendor runtime; the declared-set check reads the manifest
  rather than a literal; new checks for the vendor runtime being present,
  importing nothing further, and a pack missing it reporting unavailable.
* `providers/superlu/licenses/NOTICE-buchar-superlu-pack.txt` - two modules
  rather than one, and how MC64 is now excluded.
* `docs/languages/buchar/runtime/superlu_provider_packaging.md` - the
  "cannot be built" section replaced by the recipe.
* `docs/references/phases/buchar-7-2.md` - the 7-2E claim corrected in place,
  with the framing error kept rather than deleted; the 7-2E2 specification.
* `.gitattributes` - `*.ps1 text eol=crlf`, beside the `*.bat` and `*.cmd`
  rules it belongs with. 7-2E introduced the repository's first `.ps1` and left
  it falling through to `* text=auto`, so Git warned it would rewrite the line
  endings on the next checkout. Fixed here rather than left to surprise someone.
* `docs/todo.md`, `docs/done.md`,
  `docs/references/development/phase_index.md`.

7-2E's `done.md` entry is **not** rewritten. DT5 makes that narrative immutable,
and its value is precisely that it records what was believed at the time.

**Generated files regenerated.** None. No canonical grammar, AST, semantic or
lowering input changed, so nothing was generated and `bucle submit` was not
needed. `python tests/docs/generate_phase_index.py`.

## Validated

* **The pack** - `buchar_direct_superlu_v1.dll` 68,608 bytes importing
  `libsuperlu.dll` 374,784 bytes; adapter still exports exactly one symbol; the
  vendor runtime imports nothing beyond the UCRT and `KERNEL32`; MC64 absent
  from it with `dgstrf` present as the control.
* **`check_direct_providers.py --build dev`** - all lanes pass, including the
  new "a pack missing the vendor runtime is unavailable".
* **`--build stable`** - the dependency lane runs; both SuperLU lanes skip
  visibly; exit code 0. Stable configures and builds with the root unset.
* **Differential** - identical to 7-2E's committed numbers.
* **`check_runtime_fragments.py`** - holds.
* **BUCHAR 978, PASCALLI 101, BUBAS 15 + 17** - all passed, 0 failed.
* `git diff --check` clean.

## Remaining risk

* **Version skew is now possible, and it was not before.** An adapter built
  against one import library and loaded beside a different `libsuperlu.dll`
  breaks silently: SuperLU exports no version query, so nothing detects it. The
  manifest records the version and both hashes, and nothing enforces either at
  load time. This is the real price of the shared shape and the one thing static
  linking was strictly better at.
* **The trim list is a repository-owned decision about vendor object files.**
  Justified by MC64's licence and validated by the link closing, but it must be
  revisited on every SuperLU upgrade - a renamed or newly-added ILU object would
  silently reintroduce MC64, and only the lane would catch it.
* **`complex16` is compiled and now exported** though the adapter is real64
  only, so the DLL is larger than it needs to be. Not trimmed deliberately
  (DG-7-2-E2-B): the trim list stays "objects with a licence problem" rather
  than becoming "whatever we believe is unused".
* **Static is no longer a supported configuration** (DG-7-2-E2-A). The smaller,
  skew-proof single-file deployment is gone; one validated shape remains,
  matching what oneMKL will be.
* Everything 7-2E left open stands unchanged: `complex128` and 32-bit-index
  provider paths untested, `--fault-alloc` unable to reach a provider's own
  allocations, `CAP_TRANSPOSE_SOLVE` implemented but unreachable from BUCHAR,
  and no performance measurement.
