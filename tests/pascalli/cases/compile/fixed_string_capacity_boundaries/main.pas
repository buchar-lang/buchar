// =============================================
// File: tests\\pascalli\\cases\\compile\\fixed_string_capacity_boundaries\\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

program FixedStringCapacityBoundaries;
var
  exact: string[3];
  one, oneEmpty: string[1];
  grow: string[5];
begin
  exact := 'abc';
  writeln(exact);
  writeln(Length(exact));
  one := 'x';
  writeln(one);
  writeln(Length(oneEmpty));
  grow := 'abc';
  grow := 'de';
  writeln(grow);
  writeln(Length(grow));
  grow := 'fghij';
  writeln(grow);
  writeln(Length(grow))
end.

