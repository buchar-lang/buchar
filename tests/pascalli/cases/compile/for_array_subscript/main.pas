// =============================================
// File: tests\\pascalli\\cases\\compile\\for_array_subscript\\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

program ForArraySubscript;
var
  values: array[0..3] of integer;
  indexValue: integer;
begin
  for indexValue := 0 to 3 do values[indexValue] := indexValue * 10;
  for indexValue := 0 to 3 do writeln(values[indexValue])
end.

