// =============================================
// File: tests\pascalli\cases\compile\ptr_param\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

program PtrParam;
var
  p: ^integer;

procedure increment(ptr: ^integer);
begin
  ptr^ := ptr^ + 1
end;

begin
  new(p);
  p^ := 5;
  writeln(p^);
  increment(p);
  writeln(p^);
  increment(p);
  increment(p);
  writeln(p^);
  dispose(p)
end.
