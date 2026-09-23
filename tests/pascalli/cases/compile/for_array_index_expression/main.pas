// =============================================
// File: tests\\pascalli\\cases\\compile\\for_array_index_expression\\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

program ForArrayIndexExpression;
var
  values: array[0..4] of integer;
  indexValue, total: integer;
begin
  values[0] := 10;
  values[1] := 20;
  values[2] := 30;
  values[3] := 40;
  values[4] := 50;
  total := 0;
  for indexValue := 0 to 3 do total := total + values[indexValue + 1];
  writeln(total)
end.

