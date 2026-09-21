// =============================================
// File: tests\pascalli\cases\compile\ptr_alias\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

program PtrAlias;
type
  PInt = ^integer;
var
  p: PInt;
  q: PInt;
begin
  new(p);
  new(q);
  p^ := 10;
  q^ := 20;
  writeln(p^);
  writeln(q^);
  writeln(p^ + q^);
  dispose(p);
  dispose(q)
end.
