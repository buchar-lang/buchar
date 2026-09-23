// =============================================
// File: tests\\pascalli\\cases\\compile\\record_field_mutation\\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

program RecordFieldMutation;
type Point = record
  x: real;
  y: real;
end;
var p: Point;
begin
  p.x := 1.0;
  p.y := 2.0;
  writeln(p.x);
  p.x := 7.0;
  writeln(p.x);
  writeln(p.y)
end.
