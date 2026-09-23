// =============================================
// File: tests\\pascalli\\cases\\compile\\value_parameter_record_independence\\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

program ValueParameterRecordIndependence;
type Point = record
  x: integer;
  y: integer;
end;
function Clobber(pointValue: Point): integer;
begin
  pointValue.x := 99;
  Clobber := pointValue.x
end;
var original: Point;
begin
  original.x := 3;
  original.y := 4;
  writeln(Clobber(original));
  writeln(original.x)
end.

