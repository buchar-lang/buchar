// =============================================
// File: tests\\pascalli\\cases\\compile\\fixed_string_output_and_empty\\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

program FixedStringOutputAndEmpty;
type Small = string[32];
var
  fixed: Small;
  emptyValue: string[4];
procedure Inspect(value: string[15]);
begin
  writeln(Length(value));
  writeln(value)
end;
begin
  fixed := 'alpha';
  writeln(fixed);
  Inspect(fixed);
  writeln(emptyValue);
  writeln(Length(emptyValue))
end.

