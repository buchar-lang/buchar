// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
//
// CLI/BUCLE-LAB-5 - the bglab installer's Pascal Script half.
//
// Included after setup_path.pas, whose PATH helpers and command-line probe it
// calls. BglabAppId and BglabDefaultComponents reach it from
// cpack_project_config.cmake through CPACK_INNOSETUP_DEFINE_<macro>; the
// second is generated from tests/packaging/install_set.py's
// `installer_optional` set for the bglab product.

// --- The default component selection ----------------------------------------
//
// The reason buchar_setup_code.pas gives: CPack's Inno Setup generator ticks
// only REQUIRED components, so a teacher who changes nothing would get no
// starter grammars without this.

function IsUpgrade(): Boolean;
begin
  // An upgrade has Inno's own record of what the user chose last time, and
  // UsePreviousSetupType restores it before this runs.
  Result := RegKeyExists(HKEY_CURRENT_USER,
                         'Software\Microsoft\Windows\CurrentVersion\Uninstall\'
                         + '{#BglabAppId}' + '_is1');
end;

procedure InitializeWizard();
begin
  if CommandLineSelectsComponents() then
    Exit;
  if IsUpgrade() then
    Exit;
  WizardSelectComponents('{#BglabDefaultComponents}');
end;

// --- Step hooks -------------------------------------------------------------

procedure CurStepChanged(CurStep: TSetupStep);
begin
  if CurStep <> ssPostInstall then
    Exit;
  if WizardIsTaskSelected('addtopath') then
    AddToUserPath(ExpandConstant('{app}'));
end;

procedure CurUninstallStepChanged(CurUninstallStep: TUninstallStep);
begin
  if CurUninstallStep = usUninstall then
    RemoveFromUserPath(ExpandConstant('{app}'));
end;
