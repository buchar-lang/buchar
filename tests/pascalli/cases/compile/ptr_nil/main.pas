// =============================================
// File: tests\pascalli\cases\compile\ptr_nil\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

program PtrNil;
var
  p: ^integer;
begin
  p := nil;
  if p = nil then
    writeln(1)
  else
    writeln(0);
  new(p);
  p^ := 99;
  if p <> nil then
    writeln(p^)
  else
    writeln(0);
  dispose(p);
  p := nil;
  if p = nil then
    writeln(1)
  else
    writeln(0)
end.
