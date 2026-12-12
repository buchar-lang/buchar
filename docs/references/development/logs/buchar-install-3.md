<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/INSTALL-3 - the installer and the clean-machine gate

**Commit:** `b4dab8c0` (2026-09-29)

S5 and S6. `BUCHAR/INSTALL-2` left an image that stages, audits and zips;
this turns it into a product a programmer-physicist downloads and runs, and
adds the gate that says so. `buchar-0.1.0-win-x64-setup.exe` is 22.5 MiB, it
installs to `%LOCALAPPDATA%\Programs\Buchar` with no elevation, and
`tests/packaging/check_sandbox_install.py` drives it through install, use and
uninstall and asserts that nothing is left.

Two decisions were taken at a gate before any of it was written, and their
option analysis is in `docs/visions.md` per DT4: `DG-INSTALL-3-A` gave the
oneMKL runtime file list one authority and two derived consumers, and
`DG-INSTALL-3-B` split the S6 gate into two lanes because Windows Sandbox is
not installed on the development host.

## What S5 adds, and what it deliberately does not

`DG-INSTALL-1-D` chose CPack's Inno Setup generator for one reason - it
consumes S2's components directly - and the implementation holds to it. The
components, their titles, their `REQUIRED` flags and their `[Files]` rows are
still `tests/packaging/install_set.py`'s, reaching the installer through the
same macro the ZIP already used. What this phase writes is the behaviour that
generator has no model for:

- **per-user `PATH` registration**, added and removed in `[Code]` so both
  directions sit together, with `ChangesEnvironment=yes` doing the
  `WM_SETTINGCHANGE` broadcast;
- **two Start-menu entries**, the documentation index and the getting-started
  page, through `CPACK_INNOSETUP_MENU_LINKS` - fixed relative paths from the
  executable, which is `DG-INSTALL-1-B`'s flat layout applied to
  documentation;
- **the optional VS Code step**, handing the `.vsix` to `code
  --install-extension` so VS Code's registry owns update and removal, hidden
  entirely when `code` is not on `PATH`;
- **the optional direct-solver step**, `DG-INSTALL-1-E` as amended;
- **upgrade and uninstall**, a fixed `AppId` for the first and an
  `[UninstallDelete]` over `{app}\providers` for the second - the one
  directory the installation grows after Setup wrote it.

Nothing here required elevation, and nothing writes outside `HKCU` and
`%LOCALAPPDATA%`.

## Four defects the first run found

Every one of these was found by running the installer, not by reading it, and
that is the whole argument `DG-INSTALL-3-B` rests on.

**The default install was missing half the product.** CPack's Inno Setup
generator writes a `Types` membership only for `REQUIRED` components, and Inno
pre-selects nothing under its `iscustom` type but the ones flagged `fixed`. A
Next-Next-Next install landed the compiler, the sysroot, the standard library,
the documentation and the notices - and **no examples, no editor support, no
VS Code extension and no SuperLU pack**. Every one of those is a component
`install_set.py` marks `installer_optional`, which means *the user may clear
it*, not *the user must find it*.

A `[Types]` entry was tried first and made it worse: adding a `full` type
ahead of the generator's `custom` made the default install land **nothing at
all**, because a component with no `Types` belongs to no type rather than to
all of them, and `fixed` does not override that. The repair is
`WizardSelectComponents` in `InitializeWizard`, over a list generated from
`install_set.py`'s own `installer_optional` set, and guarded twice: a
`/COMPONENTS=` on the command line outranks it, and an upgrade does not
re-tick a component the user removed last time.

**This machine's Inno Setup has no `StringSplit`.** Measured with a compile
probe that failed with `Unknown identifier`, which is the only way to know: the
installed `ISCC.exe` and `ISCmplr.dll` carry no version resource at all, and
the banner's copyright line bounds it at 2020 and no further. The `PATH` removal
splits by hand for that reason, and rebuilds the value entry by entry rather
than cutting a substring out of it: a substring removal over a value the user
has since edited can join two unrelated entries into one, and a `PATH` this
installer corrupted is not recoverable from anything it wrote down.

**A `[Code]` file is pure Pascal and rejects `;` comments.** The generated
oneMKL list carried the repository's SPDX header in Inno script syntax and the
compile aborted with `'BEGIN' expected` on line 1.

**`CPACK_INNOSETUP_SETUP_OutputBaseFilename` desynchronises from CPack.** The
generator derives both Inno's directive and the file it copies out of the
staging directory from `CPACK_PACKAGE_FILE_NAME`; overriding only the
directive makes ISCC write one name and CPack look for another, and it fails
as a copy error after a successful compile. The installer's name is set in a
`CPACK_PROJECT_CONFIG_FILE` instead, which is the only place a setting can
differ between the archive and the installer.

A fifth, smaller one: every `CPACK_*` value is written into
`CPackConfig.cmake` and re-parsed, so `{localappdata}\Programs` came back as
an invalid escape sequence. `CPACK_VERBATIM_VARIABLES` is the documented
answer and is now set.

## The oneMKL step, and the list behind it

`DG-INSTALL-3-A`. `providers/onemkl/runtime_files.py` is the measured set;
`stage_pack.py` imports it and the installer's Pascal form is generated into
the script at configure time. The list had to move rather than be copied
because of what it encodes: a set missing its baseline CPU kernel does not
fail to load and does not diagnose - it segfaults on the first factorization.

The installer detects a **complete** oneMKL rather than asking whether Intel
is installed, enumerates version directories under `Intel\oneAPI\mkl` after
trying `latest` rather than naming versions, copies the required set plus
whichever optimised kernels this machine has, appends the adapter to
`direct_v1.index` - which the image deliberately ships without - and, as a
separate opt-in, sets `BUCHAR_DIRECT_PROVIDER`. Every byte copied comes off
the user's own machine; nothing Intel wrote is redistributed.

Exercised end to end on the development host, which has oneMKL 2026.1: ten
DLLs staged, the index line written, the variable set, and all of it removed
by the uninstall.

## What S6 asserts

`tests/packaging/check_sandbox_install.py` fronts two lanes over one body of
assertions in `src/scripts/windows/packaging/sandbox_gate.ps1`. It is
PowerShell because the Sandbox image has no Python, and a clean-machine gate
that first needs a runtime installed is not one.

Sixteen checks: the installer exits 0 with no elevation; the flat layout is in
place; `PATH` gained the directory; a **copied** example compiles to an
executable and prints its expected results - copied because an example writes
beside its output and the installed set is a reading copy, which is the route
the getting-started page documents; the documentation index, the
getting-started page and the stylesheet the page actually links all resolve;
the Start-menu group carries its entries; all five hand-authored editor
adapters are installed and the `.vsix` resolves `.bu` to the BUCHAR grammar
and registers the problem matcher; the SuperLU pack is complete and named in
`direct_v1.index` while the oneMKL adapter is not; then the uninstall, and the
residue - the directory, the `PATH` entry, `BUCHAR_DIRECT_PROVIDER` and the
Start-menu group are all gone.

**The editor assertion is wider than S6 planned.** That stage was written to
assert the VS Code integration alone; the image has carried six BUCHAR
integrations since `DG-INSTALL-1-J`'s 2026-09-27 amendment, and five of them
reach the reader only by being copied into an editor's own configuration.

The `.wsb` is generated rather than tracked, because it names its mapped
folders by absolute host path and that path is the worktree it was generated
in. What is tracked is the template, the bootstrap and the gate.

## Two more defects, in the gate rather than the product

Windows Sandbox was enabled on the development host partway through this phase,
so the clean-machine lane did run after all - and its first run found two
defects in the reporting path. Both are recorded because both produce a lie
rather than an error.

**`Start-Transcript` does not capture a child process's stdout.** The bootstrap
transcribed its own session and invoked the gate as a child `powershell`, whose
output went to the sandbox console and nowhere else. The first clean-machine run
therefore reported `exit 0` fifteen seconds after boot with an empty
transcript - which is exactly what a real pass looks like, and exactly what a
gate that never ran looks like. The gate's output now travels as its own file,
tee'd to `out\gate.log` in the writable mapped folder.

**`Tee-Object` on Windows PowerShell 5.1 writes UTF-16LE** and has no
`-Encoding` parameter to say otherwise. Reading that as UTF-8 does not fail: it
yields text with a NUL between every character, which still `splitlines()` and
still compares unequal to everything, so it surfaced much later as *the gate
printed no verdict* while the log on screen plainly showed one. The reader
sniffs the BOM - `Tee-Object` writes UTF-16LE, `Start-Transcript` UTF-8 with a
BOM, and the bootstrap's own `Set-Content -Encoding ASCII` neither.

**What those two turned into is a rule the checker now enforces: an exit code
is not a verdict.** `exit 0` is accepted only when the log it came with carries
the `OK:` or `FAIL:` line the gate prints on reaching its own report. Without
that, a silent no-op and a clean run are the same observation - and this
campaign has a standing preference for a visible skip over an invisible pass.
A third, smaller one: printing the log crashed the checker outright, because a
Windows console is a legacy code page (cp1250 here) and could not encode the
BOM. Read as evidence the checker exists to deliver, losing it to an encoding
error is a defect in the checker.

## Files changed

- `CMakeLists.txt` - the Inno Setup generator and its directives, the oneMKL
  list generation, `CPACK_VERBATIM_VARIABLES`, the project config file.
- `tests/packaging/install_set.py` - the generated header gained the `.vsix`
  name and the default component list; both are read by the installer and
  neither is a second authority.
- `providers/onemkl/runtime_files.py` - **new.** The measured file set, the
  search layout, and the `--iss` emitter.
- `providers/onemkl/stage_pack.py` - imports the above instead of stating it.
- `src/scripts/windows/packaging/buchar_setup.iss` - **new.** `[Tasks]`,
  `[Run]`, `[UninstallDelete]`.
- `src/scripts/windows/packaging/buchar_setup_code.pas` - **new.** `PATH`,
  the component preselection, the oneMKL step, the uninstall side.
- `src/scripts/windows/packaging/cpack_project_config.cmake` - **new.**
- `src/scripts/windows/packaging/sandbox_gate.ps1` - **new.** S6's assertions.
- `src/scripts/windows/packaging/sandbox_bootstrap.ps1` - **new.** What
  Windows Sandbox runs at logon, and how the verdict reaches the host.
- `tests/packaging/check_sandbox_install.py` - **new.** The two lanes.
- `docs/visions.md` - `DG-INSTALL-3-A` and `-B`.
- `docs/references/development/install_image_pipeline.md` - the installer and
  the S6 gate.
- `docs/references/phases/buchar-install.md` - S5 and S6 marked delivered.
- `docs/todo.md` - the phase removed; `INSTALL-4` is the only class-Q member
  left.

## Generated files regenerated

All three languages regenerated before the first Dev build of the phase, and
the reason is worth recording: the worktree's `bucle.exe` predated the
branch's baseline and `gen --language bubas` failed on
`lower_bubas_shell` - an opcode that is in `src/gen/emit_lower_package.cpp` at
this baseline and was not in that binary. The documentation was re-rendered
for the same class of reason, and that one was caught by a gate rather than
noticed: `check_install_image.py` failed the staged image because the shipped
`buchar_ai_guide.md` no longer equalled its canonical source. This is the
second time this campaign has hit it; `BUCHAR/INSTALL-2B` hit it first.

## Validated

- `cmake --preset llvm-mingw-release-dev`, `cmake --build --preset
  build-llvm-mingw-release-dev` - clean.
- `cpack` over both generators: `buchar-0.1.0-win-x64.zip` (32.6 MiB) and
  `buchar-0.1.0-win-x64-setup.exe` (22.5 MiB). S4's archive name is unchanged.
- `python tests/packaging/check_install_image.py --image out/install/0.1.0` -
  **15 checks, all pass**, over 312 files matching the baseline.
- `python tests/packaging/check_sandbox_install.py --host-lane --onemkl` -
  **16 checks, all pass** on the host, against a throwaway prefix.
- `python tests/packaging/check_sandbox_install.py` - **the clean-machine run,
  and it passes.** Windows Sandbox was enabled on the development host during
  this phase, so the lane that DG-INSTALL-3-B expected to skip actually ran:
  14 checks inside a fresh Windows Sandbox 10.0.19041 with no Visual C++
  redistributable, no LLVM, no Python and no BUCHAR. It installed, compiled
  and linked a standard-library-importing example, ran it, and uninstalled
  leaving no directory, no `PATH` entry, no environment variable and no
  Start-menu group. The oneMKL step is a visible skip there, correctly: a
  clean machine has no Intel SDK to stage from.
- `python tests/docs/validate_agent_docs.py`, `git diff --check` - clean.

## Remaining risk

- **The clean-machine run has now happened, and one machine is what it is.**
  It passed on Windows Sandbox 10.0.19041 with networking disabled. That
  settles the property the campaign has owed since `BUCLE/TOOLCHAIN` - the
  product needs nothing the machine does not have - for that image. It says
  nothing about Windows 11, about an ARM64 host, or about a machine whose
  locale is not Czech-capable, and the Sandbox image tracks the host's own
  build, so re-running it on a different host is a different measurement
  rather than a repeat of this one.
- **The oneMKL step has never run on a clean machine**, by construction: the
  Sandbox has no Intel SDK, so that lane reports a skip there and was proved
  on the development host instead. A machine with an oneMKL the installer
  has never met is untested ground.
- **The installer is unsigned**, which is `BUCHAR/INSTALL-4`'s subject.
  SmartScreen will warn on it, and `CPACK_INNOSETUP_SETUP_SignTool` is the
  one directive that phase adds here.
- **`CPACK_VERBATIM_VARIABLES` now applies to every `CPACK_*` value**, not
  only the ones this phase added. Both generators were run afterwards and
  both produce what they did before, but it is a global change made for a
  local reason.
- **The component preselection is a workaround for a CPack limitation**, not
  a use of one of its features. If a later CMake teaches the Inno Setup
  generator to write `Types` memberships for optional components,
  `InitializeWizard` will be selecting what is already selected - harmless,
  but it should then go.
- **The default install prefix still does not record which preset staged the
  image**, so a release cut from the wrong tree would not announce itself.
  `INSTALL-2` left this and it is unchanged.
- **Neither lane drives `code --install-extension`.** The `[Run]` entry that
  does it is exercised by no test: asserting it would mean installing an
  extension into the developer's own VS Code, and in Sandbox there is no VS
  Code to install into. What the package contributes is asserted instead.
