// =============================================
// File: tests\\pascalli\\cases\\compile\\enum_composite_usage\\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

program EnumCompositeUsage;
type
  Direction = (North, East, South, West);
  Heading = Direction;
  Compass = record
    heading: Direction;
  end;
function Advance(value: Direction): Direction;
begin
  Advance := Succ(value)
end;
var
  current: Heading;
  compassValue: Compass;
  visited: set of Direction;
begin
  current := East;
  compassValue.heading := current;
  visited := [North, current];
  writeln(Ord(current));
  writeln(Ord(Advance(current)));
  writeln(Pred(Advance(current)) = current);
  writeln(East in visited);
  writeln(West in visited);
  case Ord(compassValue.heading) of
    0: writeln(10);
    1: writeln(20);
  otherwise
    writeln(30)
  end
end.
