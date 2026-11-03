// =============================================
// File: tests\pascalli\fmt\blank_lines.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

program BlankLines;
const
  limit = 3;
type
  point = record
    x: integer;
    y: integer;
  end;
var
  p: point;
  i: integer;
procedure Nothing;
begin
end;
procedure Count(n: integer);
var
  k: integer;
begin
  k := 0;
  while k < n do
  begin
    k := k + 1
  end;
  writeln(k)
end;
begin
  p.x := limit;
  p.y := 0;
  for i := 1 to 2 do
  begin
  end;
  Nothing();
  Count(p.x)
end.
