// =============================================
// File: tests\pascalli\cases\compile\ai022_arrays\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation
program Guide;
// snippet-doc:begin declarations
var
  a: array[1..3] of integer;
  matrix: array[1..2] of array[0..2] of integer;
  offsets: array[-2..2] of integer;
// snippet-doc:end declarations
begin
// snippet-doc:begin statements
a[1] := 10;
matrix[2][1] := 7;
offsets[-2] := 4
// snippet-doc:end statements
end.
