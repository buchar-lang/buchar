// =============================================
// File: tests\\pascalli\\cases\\compile\\boolean_comparison_values\\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

program BooleanComparisonValues;
var
  x, y: integer;
  flag, same: boolean;
begin
  x := 5;
  y := 10;
  flag := x < y;
  same := x = y;
  writeln(x);
  writeln(y)
end.

