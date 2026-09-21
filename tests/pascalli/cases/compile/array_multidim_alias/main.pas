// =============================================
// File: tests\pascalli\cases\compile\array_multidim_alias\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

program ArrayMultiDimAlias;
type
  Matrix = array[1..3] of array[1..4] of integer;
var
  m: Matrix;
  s: integer;
  i: integer;
begin
  m[1][1] := 10;
  m[1][2] := 20;
  m[2][1] := 30;
  m[2][2] := 40;
  s := m[1][1] + m[1][2] + m[2][1] + m[2][2];
  writeln(s)
end.
