<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/INSTALL-7 - Windows icons for the executables and the BUCHAR file types

**Commit:** `7b1e5d11` (2026-10-06)

The icons in `graphics/icons/` reached Windows only as the setup program's own
icon. `buchar.exe` and `bucle.exe` carried no `ICON` resource, so Explorer, the
Start menu and *Apps & features* (whose `UninstallDisplayIcon` named
`buchar.exe`) all showed the generic program icon. Setup registered no file
type, so `.bu`, `.buex` and `.bud` files showed none of their three file icons.
`BUCLE/GRAPHICS-1` had left this wiring to `BUCHAR/INSTALL-1`, and no INSTALL
phase picked it up. The decision is `DG-INSTALL-7-A` in `docs/visions.md`.

## The executables

- `bucle_add_win_resource(TARGET RC_FILE)` compiles a target's own resource
  script by the same custom-command route as the UTF-8 manifest, with
  `graphics/icons/` on the include path, and links it as a second resource
  object. The manifest stays shared and untouched.
- **Measured before relying on it:** lld merged the manifest object and a
  four-group icon object into one resource tree. The scratch program carried
  the manifest, 4 icon groups and 28 images, so fallback A2 (installing the
  `.ico` files) was not needed.
- `bucle_add_cut_cli` links `languages/<L>/tools/<L>/<L>.rc` when the language
  provides one (LA1: the loop names no language).
  `languages/buchar/tools/buchar/buchar.rc` gives `buchar.exe` IDs 1-4: the
  program icon, then `.bu`, `.buex` and `.bud`.
  `src/platform/windows/bucle.rc` gives `bucle.exe` the BUCLE mark. `pascalli`
  and `bubas` provide no script and are unchanged.
- **`,-1` selects nothing.** `ExtractIconEx` reads an index of -1 as "count the
  icons". Measured on the built `buchar.exe`: `-2`, `-3` and `-4` resolve and
  `-1` does not. The program icon at ID 1 is unaffected, because Explorer takes
  the lowest-ID group without an index. A file type must never use ID 1, and
  `buchar.rc` says so.

## The file types

- A new `fileassoc` task (*Show BUCHAR icons for .bu, .buex and .bud files*,
  checked by default) and a `[Registry]` section in `buchar_setup.iss`. They
  write the ProgIDs `BUCHAR.Source`, `BUCHAR.Expression` and `BUCHAR.Data`
  under `HKCU\Software\Classes`, each with a type name and a `DefaultIcon` of
  `"{app}\buchar.exe",-<ID>`. No ProgID has a verb.
- **The claim is conditional.** `ExtensionUnclaimed` in `buchar_setup_code.pas`
  lets Setup write an extension's default value only when this account has no
  owner for it, or the owner is already the BUCHAR ProgID (an upgrade). Inno's
  `uninsdeletevalue` deletes on uninstall and cannot restore an overwritten
  value. An entry whose Check fails is never processed, so the uninstaller
  leaves a foreign claim alone too.
- `ChangesAssociations=yes`, so Inno calls `SHChangeNotify` at the end of
  install and uninstall. It is the file-type counterpart of the existing
  `ChangesEnvironment`.
- **Deviation from the approved C1:** C1 named an *Open with* listing
  (`OpenWithProgids`). It is not written: *Open with* lists only ProgIDs that
  carry an open verb, and C1 gives them none, so the entry would have done
  nothing.

## The gate

`sandbox_gate.ps1` selects `fileassoc` by default, and the host lane selects it
explicitly. It records each extension's owner before installing, and asserts:
each ProgID's type name; each `DefaultIcon` naming the installed exe and the
right ID; each extension claimed, or left with its earlier owner; and, after
uninstalling, no ProgID left and every extension back to its earlier owner.
The Sandbox lane goes from 14 checks to 16.

## Files changed

- `CMakeLists.txt`: `bucle_add_win_resource`; the cut-CLI hook; `bucle.exe`'s
  resource; `CPACK_INNOSETUP_SETUP_ChangesAssociations`.
- `src/platform/windows/bucle.rc` (new),
  `languages/buchar/tools/buchar/buchar.rc` (new).
- `src/scripts/windows/packaging/buchar_setup.iss`: `fileassoc` task,
  `[Registry]`.
- `src/scripts/windows/packaging/buchar_setup_code.pas`: `ExtensionUnclaimed`.
- `src/scripts/windows/packaging/sandbox_gate.ps1`,
  `tests/packaging/check_sandbox_install.py`: the file-type assertions and task.
- `docs/graphics.md`: *Registering the icons in Windows*, now describing what
  is wired, with the resource-ID table.
- `docs/visions.md`: `DG-INSTALL-7-A`.
- `docs/references/development/install_image_pipeline.md`,
  `installer_from_scratch.md`, `windows_sandbox_setup.md`: `[Registry]`, the
  task, and check counts.
- `docs/todo.md`: the phase entry was added, then removed on completion.

## Generated files regenerated

- `out/generated/languages/{buchar,pascalli,bubas}` before the first Dev build
  (policy). No tracked file changed.
- `out/docs/html/` re-rendered. The existing render predated
  `DOCS/EXAMPLES-2B`, and the image audit refused it. That is unrelated to this
  phase, and no shipped page changed here.
- `out/docs/phase_index.md`.

## Validated

- Dev and Stable presets: configured and built, exit 0.
- `llvm-readobj --coff-resources`: `buchar.exe` holds 4 `GROUP_ICON` (IDs 1-4),
  28 `ICON` and 1 `MANIFEST`; `bucle.exe` holds 1 `GROUP_ICON`, 7 `ICON` and
  1 `MANIFEST`; `pascalli.exe` and `bubas.exe` hold only the manifest.
- `ExtractIconEx` on Dev `buchar.exe`: `-2`, `-3` and `-4` resolve; `-1` and
  `-5` do not.
- `python tests/harness/test.py run buchar compile --strategy hardcoded --build dev`:
  1251 passed, 0 failed.
- `release.py --build stable --trust none --replace-image`: image audit 15/15,
  installer compiled by ISCC 6 with the `[Registry]` section and Pascal check,
  6 checks, 0 failed, 2 skipped (unsigned, no installer URL). The first attempt
  failed the documentation link-closure check on the stale render above.
- `python tests/packaging/check_sandbox_install.py` (Windows Sandbox lane):
  OK, 16 checks, including the file types being registered and gone after
  uninstall.
- `tests/docs/check_license_headers.py`, `tests/docs/validate_agent_docs.py`,
  `git diff --check`: pass.

## Remaining risk

- **An "always open with" choice hides the icon.** A ProgID with no verb makes
  double-click ask which program to use. If the user then picks one with
  *Always*, Windows records a `UserChoice` whose ProgID is that program's, and
  Explorer shows that program's icon for the type instead of BUCHAR's. Keeping
  the icon past that choice needs an open verb in the BUCHAR ProgID, which
  `DG-INSTALL-7-A` rejected for now.
- The host lane was not run. Its 18-check figure with `--onemkl` is derived
  from the two new checks, not measured.
- Explorer showing the icons was proven through the registry values and
  `ExtractIconEx`. Nobody has looked at an Explorer window.
- The branch was created as `claude/BUCHAR/INSTALL-6`, which collides with the
  queued `buchar examples` phase. The maintainer is renaming it to match this
  log.
