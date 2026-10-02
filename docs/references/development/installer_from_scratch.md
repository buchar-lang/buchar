<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Building the installer from scratch and testing it on a fresh system

This page takes you from a source checkout to a BUCHAR installer, then installs
it in Windows Sandbox to check that both the installer and the compiler work on
a machine with nothing else installed. Each step names the command from the
[Python Tooling Reference](python_tooling_reference.md) and says what you should see.

Run every command in PowerShell from the root of your worktree. These
instructions use the **Stable** tree. It compiles from the submitted
`languages/<lang>/` sources and needs no `bucle gen` step first. To cut from
Dev instead, put `dev` wherever `stable` appears and regenerate first, as
`AGENTS.md` describes.

## The pipeline at a glance

```
1  prerequisites        once per machine
2  release inputs       HTML docs, VS Code .vsix, Pulsar package, SuperLU pack
3  build                cmake configure + build (Stable)
4  check inputs         install_set.py lists nothing missing
5  cut the release      release.py: stage -> audit -> package -> record
6  test in Sandbox      automated gate, then by hand
```

`release.py` is the one command that turns a build into an installer. Steps 1
to 4 make sure it has everything it needs, and step 6 tests the result.

## Step 1 - prerequisites (once per machine)

| Tool | Why | Check |
| --- | --- | --- |
| Python 3.13 | every script; the docs renderer needs 3.13 | `python --version` |
| LLVM-MinGW toolchain, CMake, Ninja | the compiler build | see [LLVM-MinGW Toolchain Setup](llvm_mingw_toolchain_setup.md) |
| Node.js (`npx`) | packages the VS Code extension | `npx --version` |
| Inno Setup **6** at `C:\Program Files (x86)\Inno Setup 6\` | compiles the installer. CMake pins this path, and 7.x is not validated | `Test-Path "C:\Program Files (x86)\Inno Setup 6\ISCC.exe"` |
| Internet access | the SuperLU script downloads SuperLU once | |
| Windows Sandbox | the fresh-system test | see [Windows Sandbox Setup](windows_sandbox_setup.md), steps 1-3 |

When this page was written, `ISCC.exe` was **not** at that path on this
machine. Install Inno Setup 6 before step 5, or `cpack` cannot build the
`-setup.exe`.

Create the documentation renderer's Python environment once:

```powershell
python -m venv out/venv-docs
out\venv-docs\Scripts\python.exe -m pip install --upgrade pip
out\venv-docs\Scripts\python.exe -m pip install -r tests/docs/requirements-docs.txt
```

**Optional: a truly clean start.** Everything the pipeline produces is
untracked and lives under `out/`. To discard earlier results, delete
`out\build\llvm-mingw-release-stable-win`, `out\install` and `out\package`
before you begin. Nothing tracked is lost, but the next build is a full one.

## Step 2 - produce the release inputs

The installer carries four things the compiler build does not produce. If one
is missing, the install step stops and names it. A fifth, the oneMKL adapter,
is optional.

```powershell
# HTML documentation -> out/docs/html/
out\venv-docs\Scripts\python.exe tests/docs/render_html_docs.py

# VS Code extension -> out/vsix/buchar-language-bu-<version>.vsix
powershell -File src/scripts/windows/editors/vscode/build_vsix.ps1 -Extension buchar

# Pulsar grammar package -> out/editors/pulsar/language-buchar/
powershell -File src/scripts/windows/editors/pulsar/build_package.ps1

# SuperLU direct-solver pack -> out/package/buchar-release/providers/
powershell -File src/scripts/windows/providers/build_superlu_provider.ps1 -Build stable -Application buchar-release

# Intel oneMKL direct-solver pack -> out/build/llvm-mingw-release-stable-win/providers/onemkl/
# Optional, and only possible with Intel's oneMKL SDK installed (this command
# assumes the default oneAPI location). Builds the PARDISO adapter DLL only;
# Intel's own DLLs never go into the image.
cmake --preset llvm-mingw-release-stable "-DBUCHAR_ONEMKL_ROOT=C:/Program Files (x86)/Intel/oneAPI/mkl/latest"
cmake --build out/build/llvm-mingw-release-stable-win --target buchar_direct_onemkl
```

To confirm the adapter builds and solves before you package it, run
`python tests/providers/check_onemkl_provider.py --onemkl-root "C:\Program Files (x86)\Intel\oneAPI\mkl\latest"`.
It works in its own scratch tree and needs no build tree.

**The oneMKL root is stored in the CMake cache.** Every later
`cmake --preset llvm-mingw-release-stable` keeps it, including the one the
SuperLU script runs and the one in step 3, so the adapter keeps building and
shipping. To build without it again, configure with `-DBUCHAR_ONEMKL_ROOT=`.

Without oneMKL the image simply lacks
`providers/onemkl/buchar_direct_onemkl_v1.dll`, and the audit reports a
`[skip]` rather than a failure. **But never re-record the image baseline from
an image built without oneMKL.** `--write-baseline` writes what it sees, so it
would delete that line from `tests/packaging/image_baseline.txt`, and a release
built with oneMKL would then fail its audit.

The SuperLU script is the slow one, and it is the only one that uses the
network. It downloads and builds SuperLU under `local/providers/superlu/`. It
also reconfigures the Stable preset with `BUCHAR_SUPERLU_ROOT` and builds the
adapter. That is why it comes before the full build in step 3. Re-runs can
skip the download with `-SkipFetch -SkipSuperluBuild`.

## Step 3 - build the compiler

```powershell
cmake --preset llvm-mingw-release-stable
cmake --build --preset build-llvm-mingw-release-stable
```

Configure again even if the tree already exists. The install rules are
generated at configure time, and `cmake --install` does not refresh them.

Optional sanity check before packaging. It runs the BUCHAR compile suite
against the tree you just built:

```powershell
python tests/harness/test.py run buchar compile --strategy hardcoded --jobs auto --build stable --show-progress
```

## Step 3.2 - Stage a new image

```powershell
python src/scripts/windows/packaging/release.py --build stable --trust none --replace-image
```

## Step 3.5 - re-record the baseline from the image you already staged (OPTIONAL):


```powershell
python tests/packaging/check_install_image.py --image out/install/0.1.0 --write-baseline
```

Check that the diff is exactly those 12 lines and nothing else:


```powershell
git diff --stat tests/packaging/image_baseline.txt   # expect: 12 insertions(+), 0 deletions
git diff tests/packaging/image_baseline.txt
```

## Step 4 - confirm nothing is missing

```powershell
python tests/packaging/install_set.py
```

This prints the components and their sizes. **There must be no `missing:`
lines at the bottom.** Each `missing:` line names the command that produces
the missing input, which is always one of the commands in step 2.

## Step 5 - cut the release

```powershell
python src/scripts/windows/packaging/release.py --build stable --trust none --replace-image
```

`--trust none` means *unsigned*. That is correct for a local test build: the
Stable tree has no `BUCHAR_SIGN_THUMBPRINT`, and `release.py` refuses any other
trust level for it. If an earlier image is still in `out/install/<version>/`,
add `--replace-image`.

It runs these steps in order and stops at the first failure:

| Step | What happens | Output |
| --- | --- | --- |
| stage | `cmake --install` into the image directory | `out/install/<version>/` |
| audit | `check_install_image.py`: complete, relocatable, works from a non-ASCII path and read-only, licences, no build paths | `[ok]` lines |
| package | `cpack`: zip + Inno Setup installer | `out/package/buchar-<version>-win-x64.zip`, `...-setup.exe` |
| verify | skipped: an unsigned build has no signature to check | `[skip]` line |
| record | checksums and a release record | `...-SHA256SUMS.txt`, `...-release.json` |

The final line reads `N checks, 0 failed, ...`. The record says
*not publishable*, which is correct for an unsigned build or a dirty
worktree, and it does not stop you testing.

If **audit** fails with paths that differ from `image_baseline.txt`, the image
contents have changed since the baseline was recorded. Read the diff; do not
re-record the baseline just to make it pass.

## Step 6 - test on a fresh system

### 6a - the automated gate

```powershell
python tests/packaging/check_sandbox_install.py
```

This uses the newest `out/package/buchar-*-setup.exe`. It opens Windows
Sandbox, installs silently, checks the layout and PATH, compiles and runs an
example, checks the docs, uninstalls, and checks that nothing is left behind.
Expect `[ok] clean-machine lane: OK: 14 checks`. The first launch takes
several minutes.

### 6b - by hand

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

## When you change something and go again

| You changed | Redo from |
| --- | --- |
| compiler or language source | step 3 (Dev: regenerate first) |
| a shipped documentation page | step 2, docs line only, then step 5 |
| VS Code extension or Pulsar grammar | step 2, that line, then step 5 |
| `tests/packaging/install_set.py` | step 3 (the configure matters), then step 5 |
| the installer scripts under `src/scripts/windows/packaging/` | step 3, then step 5 |

Every re-run of step 5 needs `--replace-image`.
