// =============================================
// File: tests\pascalli\cases\compile\subrange_checked_stores_balanced\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation
// PASCALLI/ARRAY-BOUNDS: a value entering a subrange slot inside its range is
// stored unchanged - by assignment, as a value argument either way between a
// subrange and an integer, as a function result, through Read, into an element
// and a field, and as a for-loop control variable - and a negative subrange can
// be declared.
program SubrangeCheckedStores;
type
  TDigit = 0..9;
  TTemp = -5..5;
  TPair = record
    lo: TDigit;
    hi: TDigit;
  end;
var
  d: TDigit;
  e: 1..5;
  t: TTemp;
  n, m: integer;
  ds: array[1..2] of TDigit;
  r: TPair;

procedure Show(x: TDigit);
begin
  writeln(x)
end;

procedure Twice(x: integer);
begin
  writeln(x * 2)
end;

function Clamp(k: integer): TDigit;
begin
  if k > 9 then Clamp := 9 else Clamp := k
end;

begin
  n := 8;
  d := n;
  Show(5);
  Show(d);
  Twice(d);
  e := 3;
  d := e;
  writeln(d);
  t := -5;
  writeln(t);
  t := t + 10;
  writeln(t);
  writeln(Clamp(42));
  ds[2] := d + 1;
  r.hi := ds[2] + 5;
  writeln(ds[2], ' ', r.hi);
  Read(d);
  writeln(d);
  n := 0;
  for d := e to 9 do n := n + d;
  for d := 9 down to 0 do n := n + 1;
  m := 4;
  for d := 0 to m do n := n + d;
  writeln(n)
end.
