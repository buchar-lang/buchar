// =============================================
// File: tests\\pascalli\\cases\\compile\\static_array_3d_corners\\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

program StaticArray3DCorners;
type
  Row = array[0..3] of integer;
  Plane = array[0..2] of Row;
  Cube = array[0..1] of Plane;
var values: Cube;
begin
  values[0][0][0] := 1;
  values[1][2][3] := 24;
  writeln(values[0][0][0]);
  writeln(values[1][2][3])
end.

