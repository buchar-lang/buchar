// =============================================
// File: tests\pascalli\cases\compile\record_alias\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

program RecordAlias;
type
  Meters = integer;
  Box = record
    width: Meters;
    height: integer;
  end;
var
  b: Box;

function area(w: integer; h: integer): integer;
begin
  area := w * h
end;

begin
  b.width := 5;
  b.height := 3;
  writeln(b.width);
  writeln(b.height);
  writeln(area(b.width, b.height))
end.
