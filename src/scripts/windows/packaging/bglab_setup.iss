; SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
; SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
;
; CLI/BUCLE-LAB-5 - the bglab installer's declarative half.
;
; The bglab installer is cut from the same CPackConfig.cmake as BUCHAR's, with
; CPACK_BUCHAR_PRODUCT=bglab (DG-BUCLE-LAB-2-A as amended 2026-11-01), and
; cpack_project_config.cmake puts this file where buchar_setup.iss would be.
; As there, the components, their titles, their REQUIRED flags, the [Files]
; entries and the documentation links come from
; tests/packaging/install_set.py through CMake and are not restated here.
;
; bglab is a single executable with its guide, its starters, its notices and
; the VS Code extension for .bg grammars: no file types and no direct solver.
; What remains is the PATH entry a command-line tool needs, the extension
; step, and the two folder links Explorer hides.
;
; One macro reaches this file through CPACK_INNOSETUP_DEFINE_<macro>:
;
;   BglabVsix   the .vsix file name, which install_set.py reads from the
;               extension's own package.json (DG-BGLAB-1-C).

[Tasks]
; Per-user, no elevation (DG-INSTALL-1-C, which bglab inherits): the one write
; is under HKCU, and the uninstaller removes it.
Name: "addtopath"; \
  Description: "Add bglab to my PATH, so I can run 'bglab' from any shell"; \
  GroupDescription: "Command line:"

; Hidden entirely when `code` is not on PATH, as BUCHAR's is: the extension is
; handed to VS Code's own registry so that update and removal behave, and the
; getting-started page carries the one command for a machine without `code`.
Name: "vscode"; \
  Description: "Install the .bg grammar extension into Visual Studio Code"; \
  GroupDescription: "Editor:"; \
  Components: bglab_vscode; Check: VsCodeOnPath

[Run]
; Through cmd because `code` is a .cmd shim, and --force so that running Setup
; again replaces the extension rather than failing on it.
Filename: "{cmd}"; \
  Parameters: "/C code --install-extension ""{app}\editors\{#BglabVsix}"" --force"; \
  StatusMsg: "Installing the .bg grammar extension into Visual Studio Code..."; \
  Flags: runhidden waituntilterminated; \
  Tasks: vscode

; The installation lives under the hidden AppData tree, so the finish page
; offers the folder a teacher opens first. Skipped in a silent install.
Filename: "{app}\examples\bglab"; \
  Description: "Open the bglab starter grammars folder"; \
  Flags: postinstall shellexec skipifsilent nowait; \
  Components: bglab_starters

[Icons]
; The starters link follows its component, so declining them leaves no link
; to a folder that is not there. Inno removes both on uninstall.
Name: "{group}\bglab starter grammars"; Filename: "{app}\examples\bglab"; \
  Components: bglab_starters
Name: "{group}\bglab installation folder"; Filename: "{app}"

[UninstallDelete]
; Emptied directories the uninstaller would otherwise leave standing, because
; a file it did not record - a grammar a teacher saved among the starters -
; kept one of them alive. dirifempty removes each only when nothing the user
; put there remains.
Type: dirifempty; Name: "{app}\examples"
Type: dirifempty; Name: "{app}\editors"
Type: dirifempty; Name: "{app}"
