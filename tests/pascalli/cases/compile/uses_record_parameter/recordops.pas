// =============================================
// File: tests\\pascalli\\cases\\compile\\uses_record_parameter\\recordops.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

unit recordops;
interface
  type Point = record
    x: integer;
    y: integer;
  end;
  var origin: Point;
  function SumXY(pointValue: Point): integer;
implementation
  function SumXY(pointValue: Point): integer;
  begin
    SumXY := pointValue.x + pointValue.y
  end;
initialization
  begin
    origin.x := 3;
    origin.y := 4
  end
end.

