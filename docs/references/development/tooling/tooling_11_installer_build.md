<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# 11 - Build the installer from scratch, export, test in Sandbox

Authority: `docs/references/development/installer_from_scratch.md` (steps 0-11
below use its numbering). Sheets 4-10's and 12-13's publication halves are
subsets of this.

**Signed release.** The same steps, in the same order, with sheet 14's parts
where the `[M if signed]` lines below put them. Sheet 14 is
`tooling_14_code_signing.md` in the maintainer's internal signing notes
(`buchar-internal/docs/signing/`), not in this repository; the recipe's
*A signed release* section is the authority for the order.

| Order | Signed release runs |
| --- | --- |
| before 0 | 14 A once per machine, 14 B once per certificate |
| 3 | 14 C instead of the configure |
| 7 | 14 D instead of the cut |
| 11 | 14 E after 11a |
| after the release | 14 F, back to unsigned |

## 0. Prerequisites (once per machine)

```powershell
# [M if signed] sheet 14 A (once per machine), then 14 B (once per certificate)
python --version  # 3.13 (docs renderer needs it)
npx --version  # Node.js: packages the .vsix
Test-Path "C:\Program Files (x86)\Inno Setup 6\ISCC.exe"  # True, else cpack makes no -setup.exe
python -c "import numpy"  # benchmark references (reference machine)
python -m venv out/venv-docs  # docs renderer environment
out\venv-docs\Scripts\python.exe -m pip install --upgrade pip
out\venv-docs\Scripts\python.exe -m pip install -r tests/docs/requirements-docs.txt
```

Optional clean start (all untracked):

```powershell
Remove-Item -Recurse -Force out\build\llvm-mingw-release-stable-win, out\install, out\package, out\docs\html-buchar, out\docs\html-bglab, out\web-export -ErrorAction SilentlyContinue
```

## Before 1. Benchmark records (reference machine, once per release)

Needs Stable built (step 3) and the SuperLU pack (step 2). Commit the result in a
phase (sheets 2-3), then come back to step 1 on the commit that carries it.

```powershell
Get-ChildItem benchmarks/*/*/results -Name  # existing record name = <machine>
Get-ChildItem benchmarks/cross_language -Directory |
  Where-Object { Test-Path (Join-Path $_.FullName "results") } |
  ForEach-Object { python "benchmarks/cross_language/$($_.Name)/run.py" --build stable --trials 10 --record ultra5-238v }   # record all first
python benchmarks/buchar/linear_solve/run.py --build stable --onemkl `
  --sizes 20,40,80,160 --max-iterations 2000 --record ultra5-238v                      # solver record
python benchmarks/generate_content.py  # content/ from records
python tests/docs/render_snippet_docs.py  # pages quoting content/
git status --short  # records + content + pages = the change to commit
```

## 1. Choose the commit

```powershell
git worktree list  # release from integration (or canonical after promotion)
# <integration>: the integration worktree (git worktree list)
Set-Location <integration>
git status --short  # must print nothing
git log --oneline -1  # the commit you ship
git log --oneline -5 -- examples docs benchmarks  # your latest content change is listed
```

## 2. Provider packs

```powershell
powershell -File src/scripts/windows/providers/build_superlu_provider.ps1 -Build stable -Application buchar-release  # SuperLU pack; reconfigures Stable
# re-runs: add -SkipFetch -SkipSuperluBuild
cmake --preset llvm-mingw-release-stable "-DBUCHAR_ONEMKL_ROOT=C:/Program Files (x86)/Intel/oneAPI/mkl/latest"  # optional oneMKL adapter (stays in cache)
cmake --build out/build/llvm-mingw-release-stable-win --target buchar_direct_onemkl
python tests/providers/check_onemkl_provider.py --onemkl-root "C:\Program Files (x86)\Intel\oneAPI\mkl\latest"  # optional: adapter builds and solves
```

## 3. Build the compiler

```powershell
# [M if signed] sheet 14 C replaces the next line (configure with the thumbprint)
cmake --preset llvm-mingw-release-stable  # always reconfigure: install rules, commit and version are fixed here
cmake --build --preset build-llvm-mingw-release-stable
$v = python src/scripts/windows/packaging/release.py --build stable --print-version  # <major>.<minor>.<release>; every later step uses it
$env:BUCLE_BUILD = "stable"
python tests/harness/test.py run buchar compile --strategy hardcoded --jobs auto --build stable --show-progress  # optional sanity run
```

## 4. Freshness gates

```powershell
python tests/harness/test.py idempotence --build stable  # submitted sources (prints OK regardless - check git status)
python tests/examples/check_examples.py --build stable  # example results/ byte for byte
python benchmarks/generate_content.py --check  # benchmark content = records (silent when current)
python tests/docs/render_snippet_docs.py --check  # generated pages current (silent when current)
git status --short  # must still print nothing - else stop, fix in a phase
```

## 5. Release inputs (always re-run)

```powershell
out\venv-docs\Scripts\python.exe tests/docs/render_html_docs.py  # -> out/docs/html-buchar/
powershell -File src/scripts/windows/editors/vscode/build_vsix.ps1  # -> out/editors/vscode/*.vsix, BUCHAR's and bglab's
powershell -File src/scripts/windows/editors/pulsar/build_package.ps1  # -> out/editors/pulsar/language-buchar/
```

## 6. Nothing missing

```powershell
python tests/packaging/install_set.py  # no "missing:" lines at the bottom
```

## 7. Cut the release

```powershell
# [M if signed] sheet 14 D replaces the next line (--trust release, token plugged in)
python src/scripts/windows/packaging/release.py --build stable --trust none --replace-image  # BUCHAR, then bglab: stage, audit, package, verify(skip), editors, record; version: = $v, commit: = step 1's, not dirty
```

Audit fails on `image_baseline_buchar.txt` and every difference is intended (never from an image without oneMKL):

```powershell
python tests/packaging/check_install_image.py --image out/install/$v-buchar --write-baseline
git diff tests/packaging/image_baseline_buchar.txt  # review; commit in a phase; restart at step 1
```

The bglab audit fails on `image_baseline_bglab.txt` and every difference is intended:

```powershell
python tests/packaging/check_install_image.py --product bglab --image out/install/$v-bglab --write-baseline
git diff tests/packaging/image_baseline_bglab.txt  # review; commit in a phase; restart at step 1
```

## 8. Export for the website

```powershell
python src/scripts/windows/packaging/web_export.py --build stable `
    --release-record out/package/buchar-$v-win-x64-release.json `
    --release-record out/package/bglab-$v-win-x64-release.json --replace   # -> out/web-export/$v, bglab/ inside
```

## 9. Import into buchar-lang

```powershell
# <buchar-lang>: the buchar-lang site worktree (its path on this machine)
Set-Location <buchar-lang>
# <integration>: the integration worktree (git worktree list)
python tools/import/import_export.py <integration>\out\web-export\$v --replace  # import (prints commit)
python tools/import/import_export.py --verify $v  # "verified: every file matches the manifest"
out\venv-site\Scripts\python.exe tools/build/build_site.py --unpinned $v  # dev build of the site
Set-Location <integration>
```

## 10. Prove everything is current

```powershell
# <buchar-lang>: the buchar-lang site worktree (its path on this machine)
python tests/packaging/check_release_current.py --build stable --site <buchar-lang>  # "N checks, 0 failed, 0 skipped"
# <bundle>: basic | physics | math | symbolic | data | pde
Get-ChildItem out/install/$v-buchar/examples/buchar/<bundle> -Name  # optional: see one change in each copy
Get-ChildItem out/web-export/$v/buchar/examples/buchar/<bundle> -Name
Get-ChildItem <buchar-lang>\imports\$v\examples\buchar\<bundle> -Name
```

## 11. Test on a fresh system

```powershell
python tests/packaging/check_sandbox_install.py  # 11a: install/use/uninstall both installers in one Windows Sandbox (highest-version out/package/<product>-*-setup.exe)
# [M if signed] then sheet 14 E (SmartScreen on a clean Windows 11), and after the release 14 F (back to unsigned)
```

11b by hand, inside Sandbox (`windows_sandbox_setup.md`, *Installing by hand in Sandbox*):

```powershell
buchar version  # needs the PATH task; else "$env:LOCALAPPDATA\Programs\Buchar\buchar.exe"
mkdir $HOME\Desktop\hello; cd $HOME\Desktop\hello
Set-Content hello.bu 'let name: string = "Sandbox";
print("Hello from BUCHAR in", name);'
buchar run hello.bu  # Hello from BUCHAR in Sandbox
buchar compile --emit exe --output-dir emit hello.bu
.\emit\hello.exe  # same line from a standalone exe
$prefix = "$env:LOCALAPPDATA\Programs\Buchar"
Copy-Item "$prefix\examples\buchar\physics\05_orbital_period" $HOME\Desktop -Recurse  # installed examples are read-only
cd $HOME\Desktop\05_orbital_period; buchar run main.bu
Start-Process msedge "$prefix\docs\index.html"  # check docs; then uninstall via Settings -> Apps
```

## Going again after a change

Every row runs step 3: its configure records the commit and the version (a new day = a new `$v`).
Same-day re-run: step 7 `--replace-image`, step 8 `--replace`, step 9 import `--replace` (harmless on a new day).

| Changed | Run |
| --- | --- |
| compiler / language source | 1, 3, 4-10 |
| example or master-generated page | 1, 3, 4-10 |
| shipped documentation page | 1, 3, 4-10 |
| benchmark sources, `driver.py`, or a new release | records, then 1, 3, 4-10 |
| editor adapter, VS Code extension, Pulsar grammar | 1, 3, 5-10 |
| `tests/packaging/install_set.py` | 1, 3, 4-10 |
| installer scripts under `src/scripts/windows/packaging/` | 1, 3, 4-10 |

Then step 11 again on the new installer.
