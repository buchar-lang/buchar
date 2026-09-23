// =============================================
// File: tests\\pascalli\\cases\\compile\\static_array_2d_corners\\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

program StaticArray2DCorners;
var matrix: array[0..1] of array[0..2] of real;
begin
  matrix[0][0] := 1.0;
  matrix[0][2] := 3.0;
  matrix[1][0] := 4.0;
  matrix[1][2] := 6.0;
  writeln(matrix[0][0]);
  writeln(matrix[0][2]);
  writeln(matrix[1][0]);
  writeln(matrix[1][2])
end.
