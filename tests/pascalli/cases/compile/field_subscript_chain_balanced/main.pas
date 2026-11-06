// =============================================
// File: tests\pascalli\cases\compile\field_subscript_chain_balanced\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

// PASCALLI/FIELD-INDEX: a field and a subscript chain in either order, read
// and assigned - a byte of a string field and of a string[N] field, an element
// of an array field and of a two-dimensional one, a field of an array element,
// a string element of an array field of an array element, and a field of an
// element reached through a pointer. Before, `r.name[1]` and `a[1].x` were
// parse errors in both statement and expression position.
program FieldSubscriptChainBalanced;
type
  TEntry = record
    name: string;
    code: string[4];
    vals: array[1..3] of integer;
    grid: array[1..2] of array[1..2] of integer;
  end;
  TPoint = record
    x: integer;
    tags: array[1..2] of string;
  end;
  TCells = array[1..2] of record
    x: integer;
    y: integer;
  end;
var
  r, s: TEntry;
  a: array[1..2] of TPoint;
  p: ^TCells;
  c: char;
  n, i: integer;
begin
  r.name := 'abc';
  s := r;
  r.name[1] := Chr(65);
  c := r.name[2];
  writeln(r.name, ' ', s.name, ' ', c, ' ', r.name[3]);

  r.code := 'wxyz';
  r.code[4] := r.name[1];
  writeln(r.code, ' ', r.code[1]);

  r.vals[2] := 7;
  for i := 1 to 3 do
    r.vals[i] := r.vals[i] + i;
  n := r.vals[2];
  writeln(n, ' ', r.vals[1], ' ', r.vals[3]);

  r.grid[2][1] := 5;
  r.grid[1][2] := r.grid[2][1] * 2;
  writeln(r.grid[2][1] + r.grid[1][2]);

  a[1].x := 4;
  a[2].x := a[1].x * 10;
  n := a[2].x;
  writeln(a[1].x, ' ', n);

  a[1].tags[2] := 'tag';
  a[1].tags[2][1] := Chr(84);
  a[2].tags[1] := a[1].tags[2];
  writeln(a[1].tags[2], ' ', a[1].tags[2][3], ' ', a[2].tags[1]);

  new(p);
  p^[2].x := 9;
  p^[2].y := p^[2].x + 1;
  writeln(p^[2].x, ' ', p^[2].y);
  dispose(p)
end.
