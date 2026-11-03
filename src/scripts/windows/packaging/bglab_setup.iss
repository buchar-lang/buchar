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
; bglab is a single executable with its guide, its starters and its notices:
; no file types, no editor step, no direct solver. What remains is the PATH
; entry a command-line tool needs, and the two folder links Explorer hides.

[Tasks]
; Per-user, no elevation (DG-INSTALL-1-C, which bglab inherits): the one write
; is under HKCU, and the uninstaller removes it.
Name: "addtopath"; \
  Description: "Add bglab to my PATH, so I can run 'bglab' from any shell"; \
  GroupDescription: "Command line:"

[Run]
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
Type: dirifempty; Name: "{app}"
