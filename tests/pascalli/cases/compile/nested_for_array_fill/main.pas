// =============================================
// File: tests\\pascalli\\cases\\compile\\nested_for_array_fill\\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

program NestedForArrayFill;
var
  tableValue: array[0..2] of array[0..1] of integer;
  rowIndex, columnIndex: integer;
begin
  for rowIndex := 0 to 2 do
    for columnIndex := 0 to 1 do
      tableValue[rowIndex][columnIndex] := rowIndex * 2 + columnIndex;
  for rowIndex := 0 to 2 do
    for columnIndex := 0 to 1 do
      writeln(tableValue[rowIndex][columnIndex])
end.

