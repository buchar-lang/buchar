// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
//
// CLI/BUCLE-LAB-5 - the Pascal Script both installers share.
//
// The BUCHAR and bglab installers are cut from one CPack configuration
// (DG-BUCLE-LAB-2-A as amended 2026-11-01), and both offer a per-user PATH
// entry, offer to hand a .vsix to VS Code, and honour /COMPONENTS= on the
// command line. The code for both was
// written for BUCHAR/INSTALL-3 and moved here unchanged, so the two installers
// cannot come to edit PATH differently. Each installer's own code file decides
// when to call it and is included after this one: Pascal Script resolves a
// function only after its declaration.

const
  PathValue = 'Path';
  EnvironmentKey = 'Environment';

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
//
// Moved here unchanged from buchar_setup_code.pas when the bglab installer
// gained its own VS Code step (DOCS/BGLAB-1, DG-BGLAB-1-C), so the two
// installers find `code` the one way.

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

// --- The command line -------------------------------------------------------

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
