<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Building the installer from scratch and testing it on a fresh system

This page takes you from a source checkout to a BUCHAR installer and to the
website export, then installs the installer in Windows Sandbox to check that
both the installer and the compiler work on a machine with nothing else
installed. Each step names the command from the
[Python Tooling Reference](python_tooling_reference.md) and says what you
should see.

Run every command in PowerShell from the root of the worktree you release
from (step 1). These instructions use the **Stable** tree. It compiles from the
submitted `languages/<lang>/` sources and needs no `bucle gen` step first. To
cut from Dev instead, put `dev` wherever `stable` appears and regenerate first,
as `AGENTS.md` describes.

## The pipeline at a glance

```
0  prerequisites        once per machine
1  choose the commit    the worktree is clean and holds every change to ship
2  provider packs       SuperLU (and optionally oneMKL); they reconfigure Stable
3  build                cmake configure + build (Stable); fixes the version $v
4  freshness gates      submitted sources, example results, benchmark content, pages match the tree
5  release inputs       HTML docs, VS Code .vsix, Pulsar package
6  check inputs         install_set.py lists nothing missing
7  cut the release      release.py: stage -> audit -> package -> editors -> record
8  export for the web   web_export.py, bound to the release record
9  import into the site buchar-lang: import_export.py, build_site.py
10 prove it is current  check_release_current.py: everything is HEAD, clean
11 test in Sandbox      automated gate, then by hand
```

This page cuts an **unsigned** release. A signed one changes steps 3, 7 and
11 and adds two parts before step 0; [A signed release](#a-signed-release)
gives the order.

Every output of this pipeline is a **copy** of the tree at one moment: the
image, the installer, `out/docs/html-buchar/`, `out/web-export/<version>/`, and
`buchar-lang`'s `imports/<version>/`. None of them updates itself, and none of
the commands checks that an existing copy is current - `install_set.py` reports
a *missing* input, never a stale one. So every step below runs every time, in
this order, and step 10's checker proves the result.

## Step 0 - prerequisites (once per machine)

| Tool | Why | Check |
| --- | --- | --- |
| Python 3.13 | every script; the docs renderer needs 3.13 | `python --version` |
| LLVM-MinGW toolchain, CMake, Ninja | the compiler build | see [LLVM-MinGW Toolchain Setup](llvm_mingw_toolchain_setup.md) |
| Node.js 22+ (`npx`) | packages the VS Code extension | `npx --version`; see [Editors Toolchain Setup](editors_toolchain_setup.md) |
| Inno Setup **6** at `C:\Program Files (x86)\Inno Setup 6\` | compiles the installer. CMake pins this path, and 7.x is not validated | `Test-Path "C:\Program Files (x86)\Inno Setup 6\ISCC.exe"` |
| Internet access | the SuperLU script downloads SuperLU once | |
| Windows Sandbox | the fresh-system test | see [Windows Sandbox Setup](windows_sandbox_setup.md), steps 1-3 |
| A `buchar-lang` checkout | receives the web export (step 9) | its own `README.md` |
| NumPy, on the reference machine | the benchmark records made before step 1: the `heat2d`, `spectralnorm`, `mandelbrot`, `matmul` and `lu` references use it | `python -c "import numpy"` |

Without `ISCC.exe` at that path, `cpack` cannot build the `-setup.exe` in
step 7.

Create the documentation renderer's Python environment once:

```powershell
python -m venv out/venv-docs
out\venv-docs\Scripts\python.exe -m pip install --upgrade pip
out\venv-docs\Scripts\python.exe -m pip install -r tests/docs/requirements-docs.txt
```

**Optional: a truly clean start.** Everything the pipeline produces is
untracked and lives under `out/`. To discard earlier results, delete
`out\build\llvm-mingw-release-stable-win`, `out\install`, `out\package`,
`out\docs\html-buchar`, `out\docs\html-bglab` and `out\web-export` before you
begin. Nothing tracked is lost, but the next build is a full one. Each release
day has its own version (step 3), so these folders keep one subfolder per
version you cut until you delete them.

## Step 1 - choose the commit you release

A release, and the export cut beside it, describe exactly one commit: the
`HEAD` of the worktree you run them in. A change that is not committed and
merged into that worktree's branch is not in the release, however recently you
made it. Release from a worktree whose branch carries the merge - the
integration worktree, or the canonical checkout once `main` has moved (see
[Git Pipeline](git_pipeline.md)) - never from a phase worktree. Find them with
`git worktree list`.

```powershell
git worktree list                         # pick the worktree, then cd into it
git status --short                        # must print nothing
git log --oneline -1                      # the commit you are about to ship
git log --oneline -5 -- examples docs     # your latest content change is listed
```

If `git status --short` prints anything, stop. A dirty tree makes the release
record and the export say `dirty`, and the published content would be a state
no commit can reproduce.

**The benchmark records come before this step, not inside it.** A benchmark
page shows one machine's timings, and timings cannot be regenerated byte for
byte the way an example's results are, so a release carries records that were
made for it (DG-WEB-3-C, R1). On the reference machine, from a clean tree at
the commit you mean to release, with the Stable tree built as step 3 builds it
(and the SuperLU pack from step 2 for `linear_solve`), run every recorded
benchmark against the Stable tree with `--record <machine>`, each
cross-language one with `--trials 10` as well, then
`python benchmarks/generate_content.py` and
`python tests/docs/render_snippet_docs.py`. The records, their content and the
pages are a change, so they are committed and merged like any other, and this
step then chooses the commit that carries them. Step 10 refuses a record made
from a dirty tree or older than a change to its benchmark's sources.

`<machine>` is the name the existing records already carry: a benchmark holding
two records is refused rather than drawn from either. Record every benchmark
before rendering any page, because a page the render rewrites makes the tree
dirty for the records after it.

```powershell
Get-ChildItem benchmarks/*/*/results -Name           # the existing record name
Get-ChildItem benchmarks/cross_language -Directory |
  Where-Object { Test-Path (Join-Path $_.FullName "results") } |
  ForEach-Object { python "benchmarks/cross_language/$($_.Name)/run.py" --build stable --trials 10 --record <machine> }
python benchmarks/buchar/linear_solve/run.py --build stable --onemkl `
  --sizes 20,40,80,160 --max-iterations 2000 --record <machine>
python benchmarks/generate_content.py                # draw every content/ from the records
python tests/docs/render_snippet_docs.py             # render the pages that quote it
```

## Step 2 - provider packs

```powershell
# SuperLU direct-solver pack -> out/package/buchar-release/providers/
powershell -File src/scripts/windows/providers/build_superlu_provider.ps1 -Build stable -Application buchar-release

# Intel oneMKL direct-solver pack -> out/build/llvm-mingw-release-stable-win/providers/onemkl/
# Optional, and only possible with Intel's oneMKL SDK installed (this command
# assumes the default oneAPI location). Builds the PARDISO adapter DLL only;
# Intel's own DLLs never go into the image.
cmake --preset llvm-mingw-release-stable "-DBUCHAR_ONEMKL_ROOT=C:/Program Files (x86)/Intel/oneAPI/mkl/latest"
cmake --build out/build/llvm-mingw-release-stable-win --target buchar_direct_onemkl
```

The SuperLU script is the slow one, and it is the only one that uses the
network. It downloads and builds SuperLU under `out/providers/superlu/`. It
also reconfigures the Stable preset with `BUCHAR_SUPERLU_ROOT` and builds the
adapter. That is why it comes before the full build in step 3. Re-runs can
skip the download with `-SkipFetch -SkipSuperluBuild`.

To confirm the oneMKL adapter builds and solves before you package it, run
`python tests/providers/check_onemkl_provider.py --onemkl-root "C:\Program Files (x86)\Intel\oneAPI\mkl\latest"`.
It works in its own scratch tree and needs no build tree.

**The oneMKL root is stored in the CMake cache.** Every later
`cmake --preset llvm-mingw-release-stable` keeps it, including the one in
step 3, so the adapter keeps building and shipping. To build without it again,
configure with `-DBUCHAR_ONEMKL_ROOT=`.

Without oneMKL the image simply lacks
`providers/onemkl/buchar_direct_onemkl_v1.dll`, and the audit reports a
`[skip]` rather than a failure.

## Step 3 - build the compiler

```powershell
cmake --preset llvm-mingw-release-stable
cmake --build --preset build-llvm-mingw-release-stable
```

Configure again even if the tree already exists. The install rules are
generated at configure time, and `cmake --install` does not refresh them.

The configure also fixes the **version** every later step names its output
by: `<major>.<minor>.<release>`, where major and minor are hand-set in
`project()` and the patch is the release number - the count of distinct days
that carry a commit reachable from `HEAD` (DG-INSTALL-9-A). It rises on the
first commit of a new day, so a commit made today releases under a new
version without anyone editing a file. Read it from the tree you just
configured and keep it for the rest of the page:

```powershell
$v = python src/scripts/windows/packaging/release.py --build stable --print-version
$v                                        # e.g. 0.1.194
```

It is what `buchar version` prints on its first line, and what `release.py`,
`web_export.py` and the site import name their folders by. A tree configured
before the commit you release names an older day: that is one more reason this
step's configure always runs.

Optional sanity check before packaging. It runs the BUCHAR compile suite
against the tree you just built:

```powershell
python tests/harness/test.py run buchar compile --strategy hardcoded --jobs auto --build stable --show-progress
```

## Step 4 - freshness gates

Four kinds of shipped content are committed copies of something else: the
submitted language sources Stable compiles from, the examples' recorded
`results/`, the benchmarks' `content/` drawn from their records, and the pages
generated from masters, results and content. Each is only as current as the
last time someone regenerated and committed it. These commands prove all four
match the tree and the compiler you just built:

```powershell
python tests/harness/test.py idempotence --build stable
python tests/examples/check_examples.py --build stable
python benchmarks/generate_content.py --check      # silent when every figure is current
python tests/docs/render_snippet_docs.py --check   # silent when every page is current
git status --short                        # must still print nothing
```

- `test.py idempotence` runs `bucle gen` and `bucle submit` for every
  language. On a current tree the submit rewrites `languages/<lang>/` byte for
  byte. A merged phase that changed a grammar or a language JSON without
  submitting leaves its generated files changed here. **The command prints
  `OK` either way**, because it checks that generation is repeatable, not that
  the commit was current. `git status` gives the verdict.
- `check_examples.py` compiles and runs every example and rewrites its
  `results/`. On a current tree it rewrites them byte for byte.
- `generate_content.py --check` reports a benchmark figure or table that
  differs from what its record draws now. It does not re-run a benchmark:
  that is step 1's.
- `render_snippet_docs.py --check` reports a generated page that differs from
  what its master and the result files it quotes produce now.

If any of them leaves a change or reports a stale page, the commit you chose
in step 1 does not hold current content. Do not release it. The fix belongs in
a phase that commits the regenerated files, and the release restarts at step 1
on the commit that carries them. The changed files are in your release
worktree; they are the fix that phase commits, not something to release.

## Step 5 - produce the release inputs

The installer carries three things the compiler build does not produce, besides
the SuperLU pack from step 2. If one is missing, the install step stops and
names it. **Run all three every time**, even when the output already exists:
each overwrites the previous one, and none of the later steps notices an old
one.

```powershell
# HTML documentation -> out/docs/html-buchar/ and out/docs/html-bglab/
out\venv-docs\Scripts\python.exe tests/docs/render_html_docs.py

# VS Code extensions -> out/editors/vscode/buchar-language-bu-<version>.vsix
# and bucle-grammar-bg-<version>.vsix, BUCHAR's and bglab's (DG-BGLAB-1-C)
powershell -File src/scripts/windows/editors/vscode/build_vsix.ps1

# Pulsar grammar package -> out/editors/pulsar/language-buchar/
powershell -File src/scripts/windows/editors/pulsar/build_package.ps1
```

The documentation render comes after step 4 so that it renders the pages step 4
proved current. Each image installs whatever its `out/docs/html-<product>/`
holds when step 7 runs.

The `.vsix` and the Pulsar package are also the release's editor downloads
(step 7), and an old one is the case this matters for: it installs and
highlights, just not the language `HEAD` accepts. Step 7 compares both with
`editors/` and fails its `editors` step when either is stale.

## Step 6 - confirm nothing is missing

```powershell
python tests/packaging/install_set.py
```

This prints the components and their sizes. **There must be no `missing:`
lines at the bottom.** Each `missing:` line names the command that produces
the missing input, which is always one of the commands in steps 2 and 5.

## Step 7 - cut the release

```powershell
python src/scripts/windows/packaging/release.py --build stable --trust none --replace-image
```

`--trust none` means *unsigned*. That is correct for a local test build: the
Stable tree has no `BUCHAR_SIGN_THUMBPRINT`, and `release.py` refuses any other
trust level for it. A tree configured for a signed release refuses
`--trust none` instead; its cut is part D of
[A signed release](#a-signed-release). `--replace-image` removes the image an earlier run left in
`out/install/<version>-buchar/`; without it, a re-run refuses to stage over that
image. Only a re-cut of the same version - the same release day - finds one.

The header it prints names the `version:` and the `commit:`. The version must
be `$v` from step 3, and the commit the one step 1 showed, with no
`(worktree dirty)` after it.

It runs these steps in order and stops at the first failure:

| Step | What happens | Output |
| --- | --- | --- |
| stage | `cmake --install` into the image directory | `out/install/<version>-buchar/` |
| audit | `check_install_image.py`: complete, relocatable, works from a non-ASCII path and read-only, licences, no build paths | `[ok]` lines |
| package | `cpack`: zip + Inno Setup installer | `out/package/buchar-<version>-win-x64.zip`, `...-setup.exe` |
| verify | skipped: an unsigned build has no signature to check | `[skip]` line |
| editors | one download per editor, from the image's `editors/`, each compared with `editors/` in the tree | `out/package/editors/buchar-<version>-editor-<name>.zip` and the `.vsix` |
| record | checksums and a release record, listing the zip, the installer and every editor download | `...-SHA256SUMS.txt`, `...-release.json` |

The final line reads `N checks, 0 failed, ...`. The record says
*not publishable*, which is correct for an unsigned build, and it does not
stop you testing.

### If the audit fails on `image_baseline_buchar.txt`

The image contents differ from `tests/packaging/image_baseline_buchar.txt`. Read the
difference first. A path a merged phase added on purpose (a new example, a new
page) means that phase did not re-record the baseline, and the fix is a commit,
not a release step. Do not re-record the baseline just to make the audit pass.

When you have confirmed every difference is intended, re-record it from the
image you just staged, review the diff, and commit it in a phase before you
release again from step 1:

```powershell
python tests/packaging/check_install_image.py --image out/install/$v-buchar --write-baseline
git diff tests/packaging/image_baseline_buchar.txt
```

**Never re-record the baseline from an image built without oneMKL.**
`--write-baseline` writes what it sees, so it would delete the oneMKL line from
`image_baseline_buchar.txt`, and a release built with oneMKL would then fail its
audit.

## Step 8 - export for the website

The website, in the separate `buchar-lang` repository, receives this
repository's documentation, examples, release record and identity only through
one folder, `out/web-export/<version>/`. `release.py` does not write it; this
command does:

```powershell
python src/scripts/windows/packaging/web_export.py --build stable `
    --release-record out/package/buchar-$v-win-x64-release.json --replace
```

What it does, and why each switch matters:

- It **renders the documentation again** into the export rather than copying
  `out/docs/html-buchar/`, and copies the example bundles straight from `examples/`.
  So the export holds the tree as it is now, not as an earlier render left it.
- `--release-record` binds the export to the release from step 7. The export
  is refused when the record was cut from another commit, so the image and
  the export cannot describe two different trees. It also carries the
  checksums into the export's `buchar/release/`, and the editor downloads the
  record lists into `buchar/release/editors/`. A record that lists none is refused: cut the
  release again.
- `--replace` replaces an earlier export of the same version. Without it the
  command refuses, and the old export stays exactly as it was.

It ends by printing `export:`, `version:`, `commit:`, `trust:`,
`publishable:` and `files:`. The commit must again be the one from step 1,
with no `(worktree dirty)`.

## Step 9 - import into `buchar-lang`

The import happens in the `buchar-lang` repository, under its own policy; its
`README.md` is the authority for these commands. Run them from the root of the
`buchar-lang` worktree you build the site in, naming the export folder of the
`buchar` worktree you released from:

```powershell
python tools/import/import_export.py <buchar-worktree>\out\web-export\$v --replace
python tools/import/import_export.py --verify $v
out\venv-site\Scripts\python.exe tools/build/build_site.py --unpinned $v
```

`--replace` is needed whenever `imports/<version>/` already exists, which it
does after the first import of a version: without it the import refuses and
the site keeps building from the old one. The import prints `commit:`, which
must be the commit from step 1, and `--verify` ends with
`verified: every file matches the manifest`.

`--unpinned` builds the imported version as a development build. Pinning an
import in `site.json` for publication is `buchar-lang`'s own release routine,
not part of this page.

## Step 10 - prove every artefact is current

Steps 7 to 9 each print the commit they were made from. This command checks
all of them against `HEAD` at once, and the files themselves against what each
step recorded. From the `buchar` worktree:

```powershell
python tests/packaging/check_release_current.py --build stable --site <buchar-lang-worktree>
```

It ends with `N checks, 0 failed, 0 skipped` and exits 0 only when:

- the worktree is still clean, so no step 4 gate left a change;
- the release record was cut from `HEAD` on a clean tree with this preset, and
  the zip, the installer and the editor downloads on disk are the ones it
  records;
- the record lists one download per editor, each equal to `editors/` as the
  worktree holds it now, and the export carries those downloads unchanged;
- the export was made from `HEAD` on a clean tree, matches its own manifest,
  carries this release record, and its example bundles equal `examples/` as
  the worktree holds them now;
- every benchmark record was made from a clean tree, no benchmark source has
  changed since, its `content/` is what it draws, and the export's benchmark
  figures are that content;
- the site's import is this export, byte for byte in its manifest, and matches
  that manifest.

Then the installer, the export and the site's import were all made from the
same clean commit, and step 4 proved that commit's content current. A failure
names the first step to redo. For example, an export left from an earlier
commit reports the commit it came from and, first, every example file it lacks.
Without `--site` the import check reports `[skip]`, which is not a pass.

To see one change with your own eyes as well, list it in each copy. For a
new example, for instance:

```powershell
Get-ChildItem out/install/$v-buchar/examples/buchar/<bundle> -Name
Get-ChildItem out/web-export/$v/buchar/examples/buchar/<bundle> -Name
Get-ChildItem <buchar-lang-worktree>\imports\$v\examples\buchar\<bundle> -Name
```

## Step 11 - test on a fresh system

### 11a - the automated gate

```powershell
python tests/packaging/check_sandbox_install.py
```

This uses the highest-version `out/package/buchar-*-setup.exe`, comparing the
versions as numbers. It opens Windows
Sandbox, installs silently, checks the layout, PATH and file types, compiles
and runs an example, checks the docs, uninstalls, and checks that nothing is
left behind. Expect `[ok] clean-machine lane: OK: 16 checks`. The first launch takes
several minutes.

### 11b - by hand

Follow *Installing by hand in Sandbox* in
[windows_sandbox_setup.md](windows_sandbox_setup.md). It maps `out\package\` onto
the sandbox desktop so that you can run the installer yourself. Once BUCHAR is
installed, open a **new** PowerShell in the sandbox and try the compiler:

```powershell
buchar version          # needs the "Add BUCHAR to my PATH" task;
                        # otherwise use "$env:LOCALAPPDATA\Programs\Buchar\buchar.exe"

# a program of your own
mkdir $HOME\Desktop\hello; cd $HOME\Desktop\hello
Set-Content hello.bu 'let name: string = "Sandbox";
print("Hello from BUCHAR in", name);'
buchar run hello.bu                                  # Hello from BUCHAR in Sandbox
buchar compile --emit exe --output-dir emit hello.bu
.\emit\hello.exe                                     # the same line, from a standalone .exe

# a shipped example (copy it first; the installed examples are read-only)
$prefix = "$env:LOCALAPPDATA\Programs\Buchar"
Copy-Item "$prefix\examples\buchar\physics\05_orbital_period" $HOME\Desktop -Recurse
cd $HOME\Desktop\05_orbital_period
buchar run main.bu
```

Then open `$prefix\docs\index.html` in Edge, and finish by uninstalling from
**Settings -> Apps**.

## A signed release

A signed release is the same pipeline with the maintainer's signing identity:
a code-signing certificate whose private key lives on a hardware token
(DG-SIGN-1-A, -B). Its commands, and the identity's values, are in the
maintainer's internal signing notes - `tooling_14_code_signing.md` in
`buchar-internal/docs/signing/`, beside the canonical checkout - and are not
part of this repository. This section fixes only **where each of its parts
falls**, because the order is what has gone wrong before: CPack packages its
own copy of the build tree, so a signature applied anywhere but inside step 7
never reaches the installer.

| When | Sheet 14 part | What it does |
| --- | --- | --- |
| Before step 0, once per machine | A | installs the signing tools and lets Windows see the token's certificate |
| Before step 0, once per certificate | B | puts the certificate on the token, records its subject and thumbprint, and runs the check's negative controls against it |
| Step 3, in place of its configure | C | configures Stable with the certificate's thumbprint; the build then signs every shipped PE inside `cpack` |
| Steps 4 to 6 | - | unchanged |
| Step 7, in place of its cut | D | `--trust release` with the certificate's subject, the token plugged in: one PIN prompt per file signed, and `release.py` verifies what shipped |
| Steps 8 to 10 | - | unchanged; the record and the export now say `trust: release` and publishable |
| Step 11, then once per certificate | E | the Sandbox gate on the signed installer, then a download-and-install on a clean Windows 11 that records what SmartScreen did |
| After the release | F | reconfigures Stable without the thumbprint, so the next test build needs no token |

Steps 1 to 10 still describe one commit, and the signed cut is still a copy of
it. Signing changes who vouches for the artefacts, not which tree they come
from, so a signed release starts again at step 1 exactly as an unsigned one
does.

**The thumbprint stays in the CMake cache.** Once part C has run, every later
`cmake --preset llvm-mingw-release-stable` keeps it, step 7's `--trust none` is
refused, and `cpack` asks for the token. Part F is what returns the tree to
unsigned; a build never requires a key.

## When you change something and go again

Every change reaches the installer and the website only through a commit, so
every row starts at step 1 on the commit that carries it, and runs step 3: its
configure records that commit and the version, which moves with the commit's
day. On a tree that only gained a commit the build is incremental and short.
The rows say which other steps you may skip because their output cannot have
changed.

| You changed | Run |
| --- | --- |
| compiler or language source | steps 1, 3 (Dev: regenerate first), then 4 to 10 |
| an example, or a page generated from a master | steps 1, 3, then 4 to 10 |
| a shipped documentation page | steps 1, 3, then 4 to 10 |
| a benchmark's sources, `driver.py`, or the release itself (records are re-made for each one) | the records before step 1, then steps 1, 3, then 4 to 10 |
| an editor adapter under `editors/`, the VS Code extension or the Pulsar grammar | steps 1, 3, then 5 to 10 (the release's editor downloads are compared with `editors/`; a new installer has new checksums, which the export carries) |
| `tests/packaging/install_set.py` | steps 1, 3 (the configure matters), then 4 to 10 |
| the installer scripts under `src/scripts/windows/packaging/` | steps 1, 3, then 4 to 10 |

When in doubt, run every step: none of them is harmful to repeat. Then run
step 11 again on the new installer. A re-run on the same release day finds the
same version, so step 7 needs `--replace-image`, step 8 `--replace`, and the
step 9 import `--replace`; on a new day each writes a new folder and the flags
are harmless.
