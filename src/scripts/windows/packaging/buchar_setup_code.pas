// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
//
// BUCHAR/INSTALL-3 S5 - the installer's Pascal Script half.
//
// CPack's Inno Setup generator writes the [Setup], [Components], [Files] and
// [Icons] sections from the components tests/packaging/install_set.py states.
// What it cannot write is behaviour, and this file is the whole of it:
//
//   * per-user PATH registration and its exact removal (DG-INSTALL-1-C: the
//     install needs no elevation, so every write here is under HKCU or
//     %LOCALAPPDATA% and nothing touches HKLM or %ProgramFiles%);
//   * the optional VS Code extension step, which hands the .vsix to VS Code's
//     own registry rather than copying it into an extensions directory
//     (DG-INSTALL-1-J1);
//   * the optional direct-solver step (DG-INSTALL-1-E as amended 2026-09-28),
//     which stages the USER'S OWN Intel runtime beside the adapter the image
//     already carries. Nothing Intel wrote is redistributed by this installer;
//     every byte copied comes off the machine it is copied on.
//
// The oneMKL file list is NOT here. It is generated into the script beside
// this file from providers/onemkl/runtime_files.py, which is the same module
// providers/onemkl/stage_pack.py imports - so the measured list has one
// author and two consumers rather than two copies. The finding that makes
// that worth a generator: a missing CPU kernel segfaults on the first
// factorization rather than diagnosing.

const
  PathValue = 'Path';
  EnvironmentKey = 'Environment';
  ProviderVariable = 'BUCHAR_DIRECT_PROVIDER';
  OneMklAdapter = 'buchar_direct_onemkl_v1.dll';

var
  OneMklRootCache: String;
  OneMklProbed: Boolean;

// --- PATH -------------------------------------------------------------------
//
// HKCU\Environment, never HKLM: this is a per-user product and a PATH entry
// that needed elevation would defeat the point of DG-INSTALL-1-C. Inno
// broadcasts WM_SETTINGCHANGE for us because the script sets
// ChangesEnvironment=yes, so a shell opened after the install sees it.

function PathContains(const Haystack, Needle: String): Boolean;
var
  Padded: String;
begin
  // Compared with separators on both sides so that an entry ending in the
  // installation directory's name - C:\Tools\Buchar-old, say - is not read as
  // the directory itself. Case-insensitively, because Windows paths are.
  Padded := ';' + Lowercase(Haystack) + ';';
  Result := Pos(';' + Lowercase(Needle) + ';', Padded) > 0;
end;

function PathWithout(const Haystack, Needle: String): String;
var
  Rest, Entry, Kept: String;
  Cut: Integer;
begin
  // Rebuilt entry by entry rather than cut by substring: a substring removal
  // over a value the user has since edited can join two unrelated entries
  // into one, and a PATH this installer corrupted is not recoverable from
  // anything it wrote down.
  //
  // Split by hand because `StringSplit` arrived in Inno Setup 6.3 and this
  // script must compile on the 6.x the packaging machine has. Measured, not
  // assumed: a probe using it fails to compile with "Unknown identifier".
  Kept := '';
  Rest := Haystack;
  while Rest <> '' do
  begin
    Cut := Pos(';', Rest);
    if Cut = 0 then
    begin
      Entry := Rest;
      Rest := '';
    end
    else
    begin
      Entry := Copy(Rest, 1, Cut - 1);
      Rest := Copy(Rest, Cut + 1, Length(Rest) - Cut);
    end;
    // An empty entry is dropped rather than carried: a trailing or doubled
    // separator is what a hand-edited PATH most often has, and preserving it
    // would make the removal look like it changed more than it did.
    if (Trim(Entry) <> '') and (CompareText(Trim(Entry), Needle) <> 0) then
    begin
      if Kept <> '' then
        Kept := Kept + ';';
      Kept := Kept + Entry;
    end;
  end;
  Result := Kept;
end;

procedure AddToUserPath(const Directory: String);
var
  Existing: String;
begin
  if not RegQueryStringValue(HKEY_CURRENT_USER, EnvironmentKey, PathValue,
                             Existing) then
    Existing := '';
  if PathContains(Existing, Directory) then
    Exit;
  if Existing = '' then
    Existing := Directory
  else
    Existing := Existing + ';' + Directory;
  // REG_EXPAND_SZ is the type Windows itself gives this value; writing it
  // keeps a %USERPROFILE% somebody else put there working.
  RegWriteExpandStringValue(HKEY_CURRENT_USER, EnvironmentKey, PathValue,
                            Existing);
end;

procedure RemoveFromUserPath(const Directory: String);
var
  Existing, Rebuilt: String;
begin
  if not RegQueryStringValue(HKEY_CURRENT_USER, EnvironmentKey, PathValue,
                             Existing) then
    Exit;
  // Asked before rebuilding rather than after. PathWithout also drops the
  // empty entries a hand-edited PATH collects, so comparing its output with
  // the input would rewrite the value on an uninstall that removed nothing
  // of ours - a change the user did not ask this uninstaller to make.
  if not PathContains(Existing, Directory) then
    Exit;
  Rebuilt := PathWithout(Existing, Directory);
  if Rebuilt = '' then
    // An empty Path is deleted rather than written back as an empty string:
    // the value did not exist before this product and should not after it.
    RegDeleteValue(HKEY_CURRENT_USER, EnvironmentKey, PathValue)
  else
    RegWriteExpandStringValue(HKEY_CURRENT_USER, EnvironmentKey, PathValue,
                              Rebuilt);
end;

// --- Visual Studio Code -----------------------------------------------------

function VsCodeOnPath(): Boolean;
var
  Found: String;
begin
  // `code` is a .cmd shim, so it is looked for by that name rather than by
  // .exe. When it is absent the task is hidden and the getting-started page
  // carries the one command instead - DG-INSTALL-1-J's own fallback.
  Result := FileSearch('code.cmd', GetEnv('PATH')) <> '';
  if not Result then
  begin
    Found := FileSearch('code.exe', GetEnv('PATH'));
    Result := Found <> '';
  end;
end;

// --- File types (BUCHAR/INSTALL-7) ------------------------------------------

function ExtensionUnclaimed(const Extension, ProgId: String): Boolean;
var
  Current: String;
begin
  // An extension's default value names the program that owns it, and Inno
  // cannot put back a value it overwrote: uninsdeletevalue deletes. So Setup
  // claims an extension only when this account has no owner for it yet, or
  // when the owner is already BUCHAR - which is what an upgrade sees. An entry
  // whose Check fails is never processed, so the uninstaller then leaves the
  // other program's claim alone too. HKCU only: a machine-wide owner under
  // HKLM is shadowed for this account while BUCHAR is installed and comes
  // back when it is removed, which is what per-user means.
  if not RegQueryStringValue(HKEY_CURRENT_USER, 'Software\Classes\' + Extension,
                             '', Current) then
    Result := True
  else
    Result := (Current = '') or (CompareText(Current, ProgId) = 0);
end;

// --- The oneMKL direct-solver step ------------------------------------------
//
// DG-INSTALL-1-E as amended. What this must NOT do is as load-bearing as what
// it does: redistribute Intel's code (every byte comes from this machine),
// require elevation (it reads %ProgramFiles% and writes only under
// %LOCALAPPDATA%), or write into Intel's own directory.
//
// The %PATH% fact is why the step exists at all. The loader resolves an
// adapter's imports from the application directory, System32,
// AddDllDirectory entries and the adapter's own directory - never from
// %PATH%, which is where Intel's setvars.bat puts oneMKL. Detecting an
// installed oneMKL and going no further would leave an adapter that loads and
// then cannot resolve mkl_rt.3.dll.

function OneMklFileIn(const Root, Name: String): String;
var
  Subdirs: TArrayOfString;
  Index: Integer;
  Candidate: String;
begin
  Result := '';
  Subdirs := OneMklSearchSubdirs();
  for Index := 0 to GetArrayLength(Subdirs) - 1 do
  begin
    Candidate := ExpandFileName(AddBackslash(Root) + Subdirs[Index] + '\' + Name);
    if FileExists(Candidate) then
    begin
      Result := Candidate;
      Exit;
    end;
  end;
end;

function OneMklRootIsComplete(const Root: String): Boolean;
var
  Wanted: TArrayOfString;
  Index: Integer;
begin
  // The whole required set, not the dispatcher alone. "Is Intel installed" is
  // not a sufficient probe: a set missing its baseline kernel crashes on the
  // first factorization instead of reporting anything, so an incomplete root
  // is treated as no root at all.
  Result := False;
  if Root = '' then
    Exit;
  Wanted := OneMklRequiredFiles();
  for Index := 0 to GetArrayLength(Wanted) - 1 do
    if OneMklFileIn(Root, Wanted[Index]) = '' then
      Exit;
  Result := True;
end;

function CompleteRootUnder(const Parent: String): String;
var
  Search: TFindRec;
  Candidate: String;
begin
  // `latest` first, because Intel keeps a junction there and the usual case
  // should cost one stat rather than a directory walk.
  Result := '';
  if not DirExists(Parent) then
    Exit;
  Candidate := AddBackslash(Parent) + OneMklPreferredVersionDir();
  if OneMklRootIsComplete(Candidate) then
  begin
    Result := Candidate;
    Exit;
  end;

  // Then whatever version directories are actually there. Enumerated rather
  // than guessed: this host's is 2026.1, and a list of version numbers
  // written into the installer would go stale the next time Intel ships one.
  if not FindFirst(AddBackslash(Parent) + '*', Search) then
    Exit;
  try
    repeat
      if (Search.Attributes and FILE_ATTRIBUTE_DIRECTORY) = 0 then
        Continue;
      if (Search.Name = '.') or (Search.Name = '..') then
        Continue;
      Candidate := AddBackslash(Parent) + Search.Name;
      if OneMklRootIsComplete(Candidate) then
      begin
        Result := Candidate;
        Exit;
      end;
    until not FindNext(Search);
  finally
    FindClose(Search);
  end;
end;

function FindOneMklRoot(): String;
var
  Parents, Suffixes: TArrayOfString;
  Index, Count: Integer;
  OneApiRoot: String;
begin
  Result := '';
  Suffixes := OneMklRootParents();

  // %ONEAPI_ROOT% already points at the oneAPI directory, so the layout below
  // it is `mkl` rather than `Intel\oneAPI\mkl`. It is tried first: an
  // operator who has run setvars.bat is pointing at the installation they
  // mean. An ordinary desktop session does not have it, which is why the two
  // Program Files roots follow.
  Count := 0;
  SetArrayLength(Parents, GetArrayLength(Suffixes) * 2 + 1);
  OneApiRoot := GetEnv('ONEAPI_ROOT');
  if OneApiRoot <> '' then
  begin
    Parents[Count] := AddBackslash(OneApiRoot) + OneMklOneApiParent();
    Count := Count + 1;
  end;
  for Index := 0 to GetArrayLength(Suffixes) - 1 do
  begin
    Parents[Count] := AddBackslash(ExpandConstant('{commonpf32}'))
                      + Suffixes[Index];
    Parents[Count + 1] := AddBackslash(ExpandConstant('{commonpf64}'))
                          + Suffixes[Index];
    Count := Count + 2;
  end;

  for Index := 0 to Count - 1 do
  begin
    Result := CompleteRootUnder(Parents[Index]);
    if Result <> '' then
      Exit;
  end;
  Result := '';
end;

function OneMklDetected(): Boolean;
begin
  // Probed once. The task page re-evaluates a Check function every time it
  // repaints, and walking three roots times nine files on each repaint is a
  // visible stall on a cold disk.
  if not OneMklProbed then
  begin
    OneMklRootCache := FindOneMklRoot();
    OneMklProbed := True;
  end;
  Result := OneMklRootCache <> '';
end;

function ProviderPackDir(): String;
begin
  Result := ExpandConstant('{app}\providers\onemkl');
end;

procedure AppendProviderIndex(const Line: String);
var
  Index: String;
  Existing: TArrayOfString;
  Position: Integer;
begin
  // direct_v1.index is what makes a library a candidate: discovery reads the
  // packager's list rather than whatever DLL happens to be present. The image
  // deliberately ships the adapter WITHOUT this line, because an adapter that
  // cannot resolve its imports should not be a candidate - so writing it is
  // the last act of the step, after the runtime is in place.
  Index := ExpandConstant('{app}\providers\direct_v1.index');
  if LoadStringsFromFile(Index, Existing) then
  begin
    for Position := 0 to GetArrayLength(Existing) - 1 do
      if CompareText(Trim(Existing[Position]), Line) = 0 then
        Exit;
  end
  else
    SetArrayLength(Existing, 0);

  Position := GetArrayLength(Existing);
  SetArrayLength(Existing, Position + 1);
  Existing[Position] := Line;
  SaveStringsToFile(Index, Existing, False);
end;

function StageOneMkl(): Boolean;
var
  Wanted: TArrayOfString;
  Index: Integer;
  Source, Pack: String;
begin
  Result := False;
  Pack := ProviderPackDir();
  if not DirExists(Pack) then
  begin
    MsgBox('The Intel oneMKL adapter is not installed, so there is nothing '
           + 'to stage a runtime beside. Re-run Setup and select the oneMKL '
           + 'component.', mbInformation, MB_OK);
    Exit;
  end;

  Wanted := OneMklRequiredFiles();
  for Index := 0 to GetArrayLength(Wanted) - 1 do
  begin
    Source := OneMklFileIn(OneMklRootCache, Wanted[Index]);
    if Source = '' then
    begin
      MsgBox('Setup could not find ' + Wanted[Index] + ' under '
             + OneMklRootCache + '.'#13#10#13#10
             + 'The direct solver was not set up. A set missing one of these '
             + 'files fails when a program first factorizes a matrix rather '
             + 'than when it starts, so Setup stages all of them or none.',
             mbError, MB_OK);
      Exit;
    end;
    if not FileCopy(Source, AddBackslash(Pack) + Wanted[Index], False) then
    begin
      MsgBox('Setup could not copy ' + Wanted[Index] + ' into ' + Pack + '.',
             mbError, MB_OK);
      Exit;
    end;
  end;

  // The optimised kernels are copied when present and passed over when not:
  // the machine Setup runs on is the machine the solver runs on, so a kernel
  // this CPU would never dispatch to is not worth a refusal.
  Wanted := OneMklOptionalFiles();
  for Index := 0 to GetArrayLength(Wanted) - 1 do
  begin
    Source := OneMklFileIn(OneMklRootCache, Wanted[Index]);
    if Source <> '' then
      FileCopy(Source, AddBackslash(Pack) + Wanted[Index], False);
  end;

  AppendProviderIndex('onemkl\' + OneMklAdapter);
  Result := True;
end;

procedure SetProviderVariable();
begin
  // Opt-in, and stated plainly on the task page, because it makes every
  // compiled BUCHAR program on this account use the adapter - which is the
  // shape of the failure the discovery policy exists to prevent. The
  // uninstaller clears it.
  RegWriteStringValue(HKEY_CURRENT_USER, EnvironmentKey, ProviderVariable,
                      AddBackslash(ProviderPackDir()) + OneMklAdapter);
end;

procedure ClearProviderVariable();
var
  Existing, Ours: String;
begin
  // Cleared only when it still names this installation. A user who pointed it
  // at a pack of their own after installing keeps their setting.
  if not RegQueryStringValue(HKEY_CURRENT_USER, EnvironmentKey,
                             ProviderVariable, Existing) then
    Exit;
  Ours := AddBackslash(ProviderPackDir()) + OneMklAdapter;
  if CompareText(Trim(Existing), Ours) = 0 then
    RegDeleteValue(HKEY_CURRENT_USER, EnvironmentKey, ProviderVariable);
end;

// --- The default component selection ----------------------------------------
//
// CPack's Inno Setup generator writes a `Types` membership only for REQUIRED
// components, and Inno pre-selects nothing under its `iscustom` type but the
// ones flagged `fixed`. So a reader who changes nothing got the compiler, the
// sysroot, the standard library, the documentation and the notices - and no
// examples, no editor support, no VS Code extension and no SuperLU pack.
// Measured against a silent install, not reasoned about.
//
// Repaired here rather than in [Components], because those rows are generated
// from tests/packaging/install_set.py and a hand-written one would be the
// second authority DG-INSTALL-2-A exists to prevent. The list below is
// generated from the same module: it is exactly its `installer_optional` set.
//
// A [Types] entry was tried first and is worth recording as rejected. Adding
// a `full` type ahead of the generator's `custom` made the default install
// land NOTHING: a component with no `Types` belongs to no type rather than to
// all of them, and `fixed` does not override that.

function CommandLineSelectsComponents(): Boolean;
var
  Index: Integer;
  Argument: String;
begin
  // /COMPONENTS= on the command line is an explicit choice and outranks this.
  Result := False;
  for Index := 1 to ParamCount do
  begin
    Argument := Uppercase(ParamStr(Index));
    if Copy(Argument, 1, 12) = '/COMPONENTS=' then
    begin
      Result := True;
      Exit;
    end;
  end;
end;

function IsUpgrade(): Boolean;
begin
  // An upgrade has Inno's own record of what the user chose last time, and
  // UsePreviousSetupType restores it before this runs. Re-ticking here would
  // silently put back a component they had deliberately removed.
  Result := RegKeyExists(HKEY_CURRENT_USER,
                         'Software\Microsoft\Windows\CurrentVersion\Uninstall\'
                         + '{#BucharAppId}' + '_is1');
end;

procedure InitializeWizard();
begin
  if CommandLineSelectsComponents() then
    Exit;
  if IsUpgrade() then
    Exit;
  WizardSelectComponents('{#BucharDefaultComponents}');
end;

// --- Step hooks -------------------------------------------------------------

procedure CurStepChanged(CurStep: TSetupStep);
begin
  if CurStep <> ssPostInstall then
    Exit;

  if WizardIsTaskSelected('addtopath') then
    AddToUserPath(ExpandConstant('{app}'));

  if WizardIsTaskSelected('onemkl') then
    if StageOneMkl() then
      if WizardIsTaskSelected('onemkl\setenv') then
        SetProviderVariable();
end;

procedure CurUninstallStepChanged(CurUninstallStep: TUninstallStep);
begin
  // usUninstall, before the files go: ClearProviderVariable has to read the
  // installation directory it is comparing against, and every path it needs
  // is still {app} at this point.
  if CurUninstallStep = usUninstall then
  begin
    RemoveFromUserPath(ExpandConstant('{app}'));
    ClearProviderVariable();
  end;
end;
