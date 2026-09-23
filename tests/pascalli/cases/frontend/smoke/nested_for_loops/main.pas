// =============================================
// File: tests\\pascalli\\cases\\frontend\\smoke\\nested_for_loops\\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

program NestedForLoops;
var
  i, j: integer;
  table: array[0..2] of array[0..1] of integer;
begin
  for i := 0 to 2 do
    for j := 0 to 1 do
      table[i][j] := i * 2 + j
end.

