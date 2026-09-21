// =============================================
// File: tests\pascalli\cases\compile\record_basic\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

program RecordBasic;
type
  Point = record
    x: integer;
    y: integer;
  end;
var
  p: Point;
begin
  p.x := 42;
  p.y := 7;
  writeln(p.x);
  writeln(p.y);
  p.x := p.x + p.y;
  writeln(p.x)
end.
