// =============================================
// File: tests\\pascalli\\cases\\compile\\static_array_sum\\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

program StaticArraySum;
var
  values: array[0..3] of integer;
  sum: integer;
begin
  values[0] := 10;
  values[1] := 20;
  values[2] := 30;
  values[3] := 40;
  sum := values[0] + values[1] + values[2] + values[3];
  writeln(sum)
end.

