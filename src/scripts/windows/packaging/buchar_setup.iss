; SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
; SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
;
; BUCHAR/INSTALL-3 S5 - the installer's declarative half.
;
; CPack's Inno Setup generator includes this file at the top of the script it
; writes from tests/packaging/install_set.py's components. It adds what that
; generator has no model for, and nothing else: the components, their titles,
; their REQUIRED flags, the [Files] entries and the documentation links all
; come from CMake and must not be restated here. The [Icons] below are the
; exception: CPACK_INNOSETUP_MENU_LINKS names installed files and takes each
; link's component from its file, while these two name folders - one that must
; follow the examples component explicitly, and {app}, which belongs to none.
;
; Two macros reach this file from CMakeLists.txt through
; CPACK_INNOSETUP_DEFINE_<macro>:
;
;   BucharVsix   the .vsix file name, which install_set.py reads from the
;                extension's own package.json - so the installer cannot name a
;                version the image does not carry.
;   BucharExe    the shipped cut CLI's file name.

[Tasks]
; DG-INSTALL-1-C: per-user, no elevation. Every task here writes under HKCU or
; %LOCALAPPDATA%; none of them needs an administrator and none of them is
; offered on terms that would.

Name: "addtopath"; \
  Description: "Add BUCHAR to my PATH, so I can run '{#BucharExe}' from any shell"; \
  GroupDescription: "Command line:"

; Hidden entirely when `code` is not on PATH. DG-INSTALL-1-J1 hands the .vsix
; to VS Code's own registry so that update and removal behave; when there is
; no `code` to hand it to, the getting-started page carries the one command
; and Setup says nothing it cannot act on.
Name: "vscode"; \
  Description: "Install the BUCHAR extension into Visual Studio Code"; \
  GroupDescription: "Editor:"; \
  Components: vscode; Check: VsCodeOnPath

; BUCHAR/INSTALL-7. Checked by default: the icons are the visible half of
; installing a language, and the registration is per-user and removed by the
; uninstaller. The [Registry] section below is all of it.
Name: "fileassoc"; \
  Description: "Show BUCHAR icons for .bu, .buex and .bud files"; \
  GroupDescription: "File types:"

; DG-INSTALL-1-E as amended 2026-09-28. Unchecked by default and hidden unless
; a COMPLETE oneMKL is on this machine - "is Intel installed" is not a
; sufficient probe, because a set missing its baseline CPU kernel segfaults on
; the first factorization rather than diagnosing.
Name: "onemkl"; \
  Description: "Copy my Intel oneMKL runtime beside the PARDISO adapter"; \
  GroupDescription: "Direct solver (optional):"; \
  Components: provider_onemkl; Check: OneMklDetected; Flags: unchecked

; Stated plainly because of what it does: it makes every BUCHAR program this
; account compiles use the adapter, which is the shape of the failure the
; provider discovery policy exists to prevent. Opt-in, nested under the step
; that stages the runtime, and cleared by the uninstaller.
Name: "onemkl\setenv"; \
  Description: "Also set BUCHAR_DIRECT_PROVIDER, so every program I compile uses it"; \
  Components: provider_onemkl; Check: OneMklDetected; Flags: unchecked

[Run]
; Through cmd because `code` is a .cmd shim. --force so that re-running Setup
; over an existing install replaces the extension rather than failing on it,
; which is what DG-INSTALL-1-J means by the compiler and the extension
; shipping as one version.
Filename: "{cmd}"; \
  Parameters: "/C code --install-extension ""{app}\editors\{#BucharVsix}"" --force"; \
  StatusMsg: "Installing the BUCHAR extension into Visual Studio Code..."; \
  Flags: runhidden waituntilterminated; \
  Tasks: vscode

; BUCHAR/INSTALL-5. The installation lives under the hidden AppData tree, so
; the finish page offers the one folder a new user goes looking for. Skipped
; in a silent install, which keeps the clean-machine gate unattended.
Filename: "{app}\examples\buchar"; \
  Description: "Open the BUCHAR examples folder"; \
  Flags: postinstall shellexec skipifsilent nowait; \
  Components: examples

[Icons]
; BUCHAR/INSTALL-5. Without these the Start menu reaches the documentation and
; nothing else, and the installation directory is invisible in Explorer. The
; examples link follows its component, so declining the examples leaves no
; link to a folder that is not there. Inno removes both on uninstall.
Name: "{group}\BUCHAR examples"; Filename: "{app}\examples\buchar"; \
  Components: examples
Name: "{group}\BUCHAR installation folder"; Filename: "{app}"

[Registry]
; BUCHAR/INSTALL-7. One ProgID per BUCHAR file type, each with a type name and
; an icon, under HKCU\Software\Classes - per-user, like every other write this
; installer makes (DG-INSTALL-1-C). No ProgID has an open verb: what opens a
; BUCHAR file is the user's choice, which Windows asks for once and remembers.
;
; Each icon is ",-<ID>": a negative index selects buchar.exe's icon resource by
; ID rather than by position. The IDs are the ones
; languages/buchar/tools/buchar/buchar.rc gives them, and the two must agree.
;
; The extension's own default value - the claim - is written only when
; ExtensionUnclaimed allows it, so Setup never takes over a file type another
; program on this account already owns. The ProgIDs are always written: they
; are BUCHAR's own names and harm nothing unclaimed. Inno removes the ProgIDs
; whole and the claim by value on uninstall, and drops the extension key only
; if nothing else is left in it.

Root: HKCU; Subkey: "Software\Classes\BUCHAR.Source"; ValueType: string; \
  ValueName: ""; ValueData: "BUCHAR source"; Flags: uninsdeletekey; \
  Tasks: fileassoc
Root: HKCU; Subkey: "Software\Classes\BUCHAR.Source\DefaultIcon"; \
  ValueType: string; ValueName: ""; ValueData: """{app}\buchar.exe"",-2"; \
  Tasks: fileassoc
Root: HKCU; Subkey: "Software\Classes\.bu"; ValueType: string; \
  ValueName: ""; ValueData: "BUCHAR.Source"; \
  Flags: uninsdeletevalue uninsdeletekeyifempty; Tasks: fileassoc; \
  Check: ExtensionUnclaimed('.bu', 'BUCHAR.Source')

Root: HKCU; Subkey: "Software\Classes\BUCHAR.Expression"; ValueType: string; \
  ValueName: ""; ValueData: "BUCHAR saved symbolic expression"; \
  Flags: uninsdeletekey; Tasks: fileassoc
Root: HKCU; Subkey: "Software\Classes\BUCHAR.Expression\DefaultIcon"; \
  ValueType: string; ValueName: ""; ValueData: """{app}\buchar.exe"",-3"; \
  Tasks: fileassoc
Root: HKCU; Subkey: "Software\Classes\.buex"; ValueType: string; \
  ValueName: ""; ValueData: "BUCHAR.Expression"; \
  Flags: uninsdeletevalue uninsdeletekeyifempty; Tasks: fileassoc; \
  Check: ExtensionUnclaimed('.buex', 'BUCHAR.Expression')

Root: HKCU; Subkey: "Software\Classes\BUCHAR.Data"; ValueType: string; \
  ValueName: ""; ValueData: "BUCHAR binary data"; Flags: uninsdeletekey; \
  Tasks: fileassoc
Root: HKCU; Subkey: "Software\Classes\BUCHAR.Data\DefaultIcon"; \
  ValueType: string; ValueName: ""; ValueData: """{app}\buchar.exe"",-4"; \
  Tasks: fileassoc
Root: HKCU; Subkey: "Software\Classes\.bud"; ValueType: string; \
  ValueName: ""; ValueData: "BUCHAR.Data"; \
  Flags: uninsdeletevalue uninsdeletekeyifempty; Tasks: fileassoc; \
  Check: ExtensionUnclaimed('.bud', 'BUCHAR.Data')

[UninstallDelete]
; The providers directory is the one place the installation grows after Setup
; wrote it: the optional step copies the user's Intel runtime into
; providers\onemkl\ and appends a line to providers\direct_v1.index, and
; neither is a file Inno recorded. Without this the uninstaller would leave
; several hundred megabytes of Intel DLLs behind and S6's residue assertion
; would fail on them.
;
; It runs on uninstall only. An upgrade installs over the existing directory
; without running the old uninstaller, which is what S5 owes SuperLU: its pack
; is complete in the image and must survive one.
Type: filesandordirs; Name: "{app}\providers"

; Emptied directories the uninstaller would otherwise leave standing, because
; a file it did not record kept one of them alive. dirifempty removes each
; only when nothing the user put there remains.
Type: dirifempty; Name: "{app}\editors"
Type: dirifempty; Name: "{app}"
