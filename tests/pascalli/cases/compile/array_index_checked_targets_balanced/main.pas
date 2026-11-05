// =============================================
// File: tests\pascalli\cases\compile\array_index_checked_targets_balanced\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation
// PASCALLI/ARRAY-BOUNDS: every subscript inside its bounds still reaches the
// right element once checked - a variable index, an inner axis, a var
// parameter, a pointer's target written `p^[i]`, a function result, a Read
// target, a negative low bound and a byte index - and a subrange index whose
// range lies inside the bounds, which needs no check.
program ArrayIndexCheckedTargets;
type
  Row = array[1..3] of integer;
  PRow = ^Row;
  TPos = 1..3;
var
  a: Row;
  m: array[1..2] of array[1..3] of integer;
  z: array[-2..2] of integer;
  big: array[1..300] of integer;
  p: PRow;
  i, j: integer;
  b: byte;
  k: TPos;

procedure Put(var x: Row; at, v: integer);
begin
  x[at] := v
end;

function Ramp(n: integer): Row;
var q: integer;
begin
  for q := 1 to 3 do Ramp[q] := q * n
end;

begin
  for i := 1 to 3 do a[i] := i * 10;
  writeln(a[1], ' ', a[2], ' ', a[3]);
  for i := 1 to 2 do
    for j := 1 to 3 do m[i][j] := i * 10 + j;
  writeln(m[1][3], ' ', m[2][1]);
  Put(a, 2, 99);
  writeln(a[2]);
  New(p);
  for i := 1 to 3 do p^[i] := i + 100;
  i := 3;
  writeln(p^[1], ' ', p^[i]);
  Dispose(p);
  a := Ramp(7);
  writeln(a[1], ' ', a[3]);
  i := 2;
  Read(a[i]);
  writeln(a[2]);
  for i := -2 to 2 do z[i] := i * i;
  writeln(z[-2], ' ', z[0], ' ', z[2]);
  b := 250;
  big[b] := 5;
  writeln(big[b]);
  k := 3;
  writeln(a[k])
end.
