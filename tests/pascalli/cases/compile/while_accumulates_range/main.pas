// =============================================
// File: tests\\pascalli\\cases\\compile\\while_accumulates_range\\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

program WhileAccumulatesRange;
var i, sum: integer;
begin
  i := 0;
  sum := 0;
  while i < 5 do
  begin
    sum := sum + i;
    i := i + 1
  end;
  writeln(sum)
end.

