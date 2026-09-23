// =============================================
// File: tests\\pascalli\\cases\\compile\\narrow_integer_array_elements\\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

program NarrowIntegerArrayElements;
var values: array[0..2] of shortint;
begin
  values[0] := 1;
  values[1] := 2;
  values[2] := 3;
  writeln(values[0]);
  writeln(values[1]);
  writeln(values[2]);
  values[0] := 9;
  writeln(values[0]);
  writeln(values[1]);
  writeln(values[2])
end.

