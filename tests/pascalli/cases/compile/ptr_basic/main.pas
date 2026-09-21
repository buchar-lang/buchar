// =============================================
// File: tests\pascalli\cases\compile\ptr_basic\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

program PtrBasic;
var
  p: ^integer;
  x: integer;
begin
  new(p);
  p^ := 42;
  x := p^;
  writeln(x);
  p^ := p^ + 1;
  writeln(p^);
  dispose(p)
end.
