// =============================================
// File: tests\pascalli\cases\compile\array_basic\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

program ArrayBasic;
var
  a: array[1..3] of integer;
begin
  a[1] := 10;
  a[2] := 20;
  a[3] := 30;
  writeln(a[1]);
  writeln(a[2]);
  writeln(a[3])
end.
