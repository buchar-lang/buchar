<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# How the Install Image Is Formed

What a BUCHAR installation contains, where each piece comes from, how to see
the whole of it without building anything, and what to change when the image
should differ. The companion to
[Shipped Documentation Pipeline](shipped_documentation_pipeline.md), which
covers the `docs` component alone.

Related references:

* [Shipped Documentation Pipeline](shipped_documentation_pipeline.md)
* [Documentation Toolchain Setup](documentation_toolchain_setup.md) — the
  Python environment the `docs` component's input needs
* `docs/references/phases/buchar-install.md` — the campaign, its stages and
  its gates
* `docs/references/development/logs/buchar-install-2.md` — the image's phase
  record; `buchar-install-3.md` is the installer's

## The one-paragraph version

`tests/packaging/install_set.py` states what the image contains. CMake reads
it at configure time and generates its `install()` rules from it, so
`cmake --install` stages the image and `cpack` zips it and builds the
installer from the same components. Nothing about the release's contents is
written twice: a component's membership either lives in that module or is
delegated, by name, to an authority that already holds it.

## The parts, in order

```
tests/packaging/install_set.py        the inventory - what ships, where, why
   │
   ├── imports tests/docs/shipped_docs.py     the docs and examples sets
   │
   ├── --cmake -> <build>/gen/install_rules.cmake
   │        install() rules + BUCHAR_INSTALL_<C> options
   │        + buchar_declare_cpack_components()
   │              │
   │              └── CMakeLists.txt include()s it
   │                        │
   │                        ├── cmake --install -> out/install/<version>-buchar/
   │                        └── cpack -> out/package/buchar-<ver>-win-x64.zip
   │
   └── tests/packaging/check_install_image.py     the audit
            compares the image to the inventory and to
            tests/packaging/image_baseline_buchar.txt, runs it relocated,
            from a non-ASCII directory and read-only, and writes
            the hash manifest
```

## Seeing what ships, without building

```powershell
python tests/packaging/install_set.py              # the components and sizes
python tests/packaging/install_set.py --inventory  # every file, with reasons
python tests/packaging/install_set.py --list       # image paths, one per line
```

The overview names each component's **authority** — who decides its
membership. That distinction is the point of the module, so it is worth
reading rather than skimming:

| Component | Destination | Membership decided by |
| --- | --- | --- |
| `compiler` | `.` | the `buchar` CMake target (DG-INSTALL-1-A) |
| `sysroot` | `lib/` | `_MG_SYSROOT_FILES` in `CMakeLists.txt` |
| `stdlib` | `languages/buchar/stdlib/` | **the inventory**, module by module |
| `docs` | `docs/` | `tests/docs/shipped_docs.py` |
| `examples` | `examples/buchar/` | `shipped_docs.EXAMPLE_BUNDLES` |
| `vscode` | `editors/` | `build_vsix.ps1`'s one output |
| `editors` | `editors/` | **the inventory**, file by file |
| `provider_superlu` | `providers/` | `build_superlu_provider.ps1`'s staged pack |
| `provider_onemkl` | `providers/onemkl/` | **the inventory**; conditional |
| `licenses` | `licenses/` | `_BUCLE_LICENCE_FILES` in `CMakeLists.txt` |

Everything sits in the executable's own directory (DG-INSTALL-1-B, flat),
because every exe-relative lookup the compiler performs already resolves that
way.

**Two components are enumerated here**, and in both cases because nothing
else stated them. The `editors` component holds `DG-EDITORS-A`'s five native
adapters - Vim/Neovim, Emacs, KSyntaxHighlighting, Notepad++ and Pulsar -
which `DG-INSTALL-1-J` was written as though it did not have; see the
amendment of 2026-09-27. Pulsar's four files come from `out/` rather than the
repository, because `build_package.ps1` copies the TextMate grammar in from
the VS Code package, and a `Member` may override its component's root for
exactly that case.

**The standard library is the other**, and the reason is that it
was the one component stated nowhere at all. `DG-INSTALL-1-H` recorded 18
modules; the tree holds 22, and the four that joined — `io/plot/canvas.bu`,
`film.bu`, `pdf.bu` and `serve.bu` — would have reached a release under an
`install(DIRECTORY)` rule with nobody having decided. The other six
components each already had an authority, and restating one here would be the
second copy `DG-HELP-1-J` exists to remove.

**Two components are conditional**, and that is a category rather than a
special case. The external direct-solver adapters are opt-in at configure
time - both release presets must build with every SDK root absent - so their
rules carry a `TARGET` guard, and the audit reports a visible skip and
excuses their paths from the baseline when an image does not carry them. A
build with no vendor SDK is a smaller release, not a failure and not a
silence.

**The two solvers ship differently, and the difference is the point.**
SuperLU ships **whole** - adapter, `libsuperlu.dll`, `provider.json` with
per-file hashes, both notices, and the `direct_v1.index` that makes it a
candidate - because it is BSD-3 and has no usable Windows binary
distribution, so an adapter alone would be a capability nobody can reach.
oneMKL ships as the **adapter alone**, because that is the only part that is
ours; the Intel runtime is copied beside it from the user's own installation.

**The shipped index is what makes `buchar run` work with no configuration.**
Discovery reads `<directory of the running executable>/providers/
direct_v1.index`, and under `buchar run` the running executable is
`buchar.exe` - so the image's own pack is found. A *compiled* program has its
own directory and does not see it; `docs/howto/
enable_external_direct_solvers.md` is where that distinction is explained to
a reader.

## Changing what ships

| You want to | Change |
| --- | --- |
| Add or drop a standard-library module | the `STDLIB` tuple in `install_set.py`, with a reason |
| Add or drop an editor adapter | the `EDITORS` tuple, with a reason, and a section in `docs/editors/installed_editor_support.md` saying where the file goes |
| Add or drop a documentation page | `DG-INSTALL-1-H`, then `shipped_docs.py` |
| Add a whole component | a `Component` in `install_set.py` |
| Add a component that may legitimately be absent | `conditional=True` and a `target_guard` on it |
| Stage a smaller image | `-DBUCHAR_INSTALL_<COMPONENT>=OFF` |
| Let the user decline a component | `installer_optional=True` on it |

After any of them, re-run configure, then re-stage and re-record the
baseline.

**Re-run configure explicitly, and do not rely on the build to do it.**
Editing the inventory is a `CMAKE_CONFIGURE_DEPENDS` input, so a *build*
regenerates the rules - but `cmake --install` does not, so an install into a
tree that has not been reconfigured since the edit stages the previous
inventory in silence. It happened once during `BUCHAR/INSTALL-2` and the
image audit is what caught it: the staged image was 16 files short of the
baseline, named all sixteen, and the component check named the component.

**A file joining the image joins three checks**, and the image audit is where
they meet: `check_license_notices.py` wants a component group and a notice
line, `check_license_headers.py` wants a classification, and the baseline
wants a path. A component added without them fails staging rather than
shipping unrecorded.

## Building the image

Two inputs are produced by release steps rather than by the build, and the
install rules name the command for each when it is absent rather than failing
with a path and no remedy:

```powershell
# the docs component's input
out\venv-docs\Scripts\python.exe tests/docs/render_html_docs.py

# the vscode component's input
powershell -File src/scripts/windows/editors/vscode/build_vsix.ps1 -Extension buchar

# the editors component's one built member (Pulsar's grammar)
powershell -File src/scripts/windows/editors/pulsar/build_package.ps1
```

Then:

```powershell
cmake --preset llvm-mingw-release-dev
cmake --build --preset build-llvm-mingw-release-dev
cmake --install out/build/llvm-mingw-release-dev-win
cpack --config out/build/llvm-mingw-release-dev-win/CPackConfig.cmake
```

The prefix defaults to `out/install/<version>-buchar/` and `--prefix` overrides it.
`cpack` runs both generators and writes
`out/package/buchar-<version>-win-x64.zip` and
`out/package/buchar-<version>-win-x64-setup.exe`. All of it is untracked.

## The installer

`BUCHAR/INSTALL-3` S5. `DG-INSTALL-1-D` chose CPack's Inno Setup generator
because it consumes the same components, so the installer restates nothing:
the component rows, their titles, their `REQUIRED` flags and their `[Files]`
entries are all generated from `install_set.py`. What is authored sits in
`src/scripts/windows/packaging/`:

| File | What it holds |
| --- | --- |
| `buchar_setup.iss` | `[Tasks]`, `[Run]`, `[Icons]` for the two folder links, `[Registry]` for the `.bu`/`.buex`/`.bud` file types, `[UninstallDelete]` — included at the top of the generated script |
| `buchar_setup_code.pas` | `PATH`, the default component selection, the oneMKL step, the file-type claim check, the uninstall side |
| `cpack_project_config.cmake` | the one setting that differs between the archive and the installer: the file name |
| `buchar_sandbox_gate.ps1`, `sandbox_bootstrap.ps1` | S6's assertions, and what Windows Sandbox runs at logon |

Install to `%LOCALAPPDATA%\Programs\Buchar` with `PrivilegesRequired=lowest`,
so no UAC dialog can appear; a fixed `AppId` makes a reinstall an upgrade.
`ChangesEnvironment=yes` broadcasts `WM_SETTINGCHANGE`, and the `PATH` entry
itself is added and removed in `[Code]` so both directions sit together.

**Three traps live in this seam**, and each cost a build to find:

* **CPack writes a `Types` membership only for `REQUIRED` components**, and
  Inno pre-selects nothing under an `iscustom` type but the ones flagged
  `fixed`. A default install therefore took no examples, no editor support,
  no VS Code extension and no SuperLU pack. `InitializeWizard` calls
  `WizardSelectComponents` over the `installer_optional` list
  `install_set.py` generates. Adding a `[Types]` entry instead makes it
  worse: a component with no `Types` belongs to no type rather than to all
  of them, so a `full` type installs nothing at all.
* **`CPACK_INNOSETUP_SETUP_OutputBaseFilename` must not be set.** CPack
  derives both that directive and the file it copies out afterwards from
  `CPACK_PACKAGE_FILE_NAME`; overriding one makes ISCC write a name CPack
  does not look for, and it fails as a copy error after a successful
  compile. The name is set per generator in `cpack_project_config.cmake`.
* **Every `CPACK_*` value is written into `CPackConfig.cmake` and
  re-parsed**, so a Windows path comes back as an invalid escape sequence.
  `CPACK_VERBATIM_VARIABLES` is set for that reason.

The oneMKL file list the optional direct-solver step stages is generated into
the script from `providers/onemkl/runtime_files.py`, which
`providers/onemkl/stage_pack.py` imports (`DG-INSTALL-3-A`). A set missing its
baseline CPU kernel segfaults on the first factorization rather than
diagnosing, which is why that list has one author and no copies.

## Auditing the installer

```powershell
python tests/packaging/check_sandbox_install.py
python tests/packaging/check_sandbox_install.py --host-lane --onemkl
```

Two lanes over one body of assertions (`DG-INSTALL-3-B`): a Windows Sandbox
lane, which is the clean-machine run — 16 checks, since the oneMKL step has no
SDK to stage from there — and an opt-in host lane against a throwaway prefix
under `local/tmp/`, 18 checks with `--onemkl`. The host lane writes
`HKCU\Environment`, the `.bu`/`.buex`/`.bud` file types under
`HKCU\Software\Classes` and a Start-menu group and asserts the uninstall
removes all three, which is why it is not the default.

**Where Sandbox is not installed the first lane reports a visible skip**, and
when neither lane runs the checker prints a skip rather than a pass — *nothing
failed* and *the product was tested* are different statements. Enabling the
feature is `Containers-DisposableClientVM` and needs an administrator, so the
checker looks for `WindowsSandbox.exe` rather than asking DISM, which would
need elevation to answer.

**Three traps live in the reporting path**, and all three were found by the
Sandbox lane's own first run rather than by reading it:

* **`Start-Transcript` does not capture a child process's stdout.** The
  bootstrap transcribes its own session; the gate runs as a child
  `powershell`, whose output goes to the sandbox console and nowhere else.
  That first run reported `exit 0` with an empty transcript fifteen seconds
  after boot — indistinguishable from a gate that never ran. The gate's
  output is now tee'd to `out\gate.log`.
* **`Tee-Object` on Windows PowerShell 5.1 writes UTF-16LE** and takes no
  `-Encoding`. Decoding it as UTF-8 does not raise: it yields text with a NUL
  between every character, which still `splitlines()` and still compares
  unequal to everything, so it fails much later as *no verdict in the log*.
  The reader sniffs the BOM — `Tee-Object` UTF-16LE, `Start-Transcript`
  UTF-8-with-BOM, `Set-Content -Encoding ASCII` neither.
* **A Windows console is a legacy code page.** Printing the log verbatim died
  on the BOM under cp1250 before a single line reached the screen, which is a
  checker losing the evidence it exists to deliver.

**So an exit code is not a verdict.** `exit 0` is believed only when the log
it came with carries the `OK:` or `FAIL:` line the gate prints on reaching its
own report — the same principle as the skip above, one level in.

## Auditing the image

```powershell
$v = python src/scripts/windows/packaging/release.py --build stable --print-version
python tests/packaging/check_install_image.py --image out/install/$v-buchar
```

Thirteen checks. Five ask whether the image is the declared set; the rest ask
whether it is an installation:

* **relocated** — copied elsewhere, with `PATH` cut to the two Windows system
  directories, it compiles and runs a standard-library-importing program.
* **non-ASCII install directory** — the same, from `Bučhár ěščř`. This is
  `DG-INSTALL-1-F`'s replacement obligation. The gate's premise was false, the
  property is load-bearing for a release, and nothing asserted it *at the
  install layer*: `check_clean_machine.py` covers non-ASCII source and output
  paths and never covered the directory the compiler is installed in, which is
  how a false claim about it survived two phases that both read that file.
* **read-only** — the same, with the image's own directory denied for writing.
  S0 proved the compiler *writes nothing* beside itself by comparing 47 files
  before and after; this proves it *cannot*, which is the stronger statement a
  per-machine install would need.
* **documentation link closure**, **licence notices**, **no build path**, and
  a **hash manifest** beside the image.

`--write-baseline` re-records `tests/packaging/image_baseline_buchar.txt` after you
have reviewed what changed. It holds paths and never hashes, so it moves when
the release gains or loses a file and stays still when a page's prose changes
— which is what makes a diff in it worth reading.

## Two traps this pipeline already stepped in

**`shipped_docs.example_sources()` is not the shipped example set.** It
returns `*.bu` only, which is right for its four consumers — they resolve
documentation links — and wrong for an install rule. The `pde` examples read
a `configs/*.txt` per run and `basic/02_read_and_answer` reads `stdin.txt`, so
a rule built on that function ships eleven examples that cannot run. The
`examples` component installs whole bundle directories instead;
`examples/buchar/README.md` sits above them and is excluded by construction,
which is what `DG-INSTALL-1-H` asks for.

**The examples land at `examples/buchar/`, not `examples/`.** A shipped page
links an example with the same relative steps that reached it in the
repository, and `DG-INSTALL-1-I` forbids a packaging step that rewrites prose.
So the image takes the repository's shape here rather than the page taking the
image's. `check_rendered_image.py --stage` already models it that way, which
is how the disagreement was found: the flat spelling passed every check that
reads Markdown and failed the one that reads the image.
