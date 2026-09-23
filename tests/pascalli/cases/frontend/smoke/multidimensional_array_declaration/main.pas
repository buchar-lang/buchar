// =============================================
// File: tests\\pascalli\\cases\\frontend\\smoke\\multidimensional_array_declaration\\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

program MultidimensionalArrayDeclaration;
var
  values: array[0..3] of integer;
  cube: array[0..1] of array[0..2] of array[0..3] of real;
begin
  values[0] := 10;
  cube[1][2][3] := 4.0
end.

