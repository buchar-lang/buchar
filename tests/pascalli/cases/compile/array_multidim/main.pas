// =============================================
// File: tests\pascalli\cases\compile\array_multidim\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

program ArrayMultiDim;
var
  m: array[1..3] of array[1..4] of integer;
begin
  m[2][3] := 42;
  writeln(m[2][3])
end.
