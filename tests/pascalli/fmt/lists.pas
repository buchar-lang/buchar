// =============================================
// File: tests\pascalli\fmt\lists.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

program Lists;
uses SysUtils, Math;
label Again, Done;
type
  Color = (Red, Green, Blue);
  Report = procedure(a, b: integer; var c: integer);
var
  i, j, k: integer;
  s: set of 0..9;
procedure Show(a, b: integer; var c: integer; const d, e: real);
begin
  c := a + b
end;
function Twice(const x: integer): integer;
begin
  Twice := x * 2
end;
procedure Later;
begin
end;
begin
  s := [1, 2, 3];
  case i of
    1, 2: writeln('low', i);
    3: writeln('three');
  end;
  Show(1, 2, k, 1.0, 2.0);
  Again: writeln(i, j, Twice(k));
  Done: writeln;
  Later()
end.
