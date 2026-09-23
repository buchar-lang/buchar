// =============================================
// File: tests\\pascalli\\cases\\compile\\narrow_integer_adjacent_locals\\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

program NarrowIntegerAdjacentLocals;
function Probe: integer;
var
  first, second, third: shortint;
begin
  first := 1;
  second := 2;
  third := 3;
  first := 99;
  writeln(first);
  writeln(second);
  writeln(third);
  Probe := 0
end;
begin
  writeln(Probe)
end.

