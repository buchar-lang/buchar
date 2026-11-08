// =============================================
// File: tests\pascalli\cases\compile\record_result_argument_balanced\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

// PASCALLI/ARC-FIX-2: a record a function returns by value, passed straight
// to a value or a `const` parameter, is released by the caller once the
// statement ends. Before, nothing released it. Inside its own body a
// function's result is a variable: copying it, or passing it, leaves the
// result its strings. Before, `t := Kept` moved them out and both released
// them. An array result, which returns through a hidden destination, is
// covered beside it.
program RecordResultArgumentBalanced;
type
  TRec = record
    s: string;
    n: integer;
  end;
  TPair = array[1..2] of string;
var
  r: TRec;
  a: TPair;
  k: integer;

procedure Show(b: TRec);
begin
  b.s := Concat(b.s, '!');
  writeln('show ', b.s, ' ', b.n);
end;

procedure Peek(const b: TRec);
begin
  writeln('peek ', b.s, ' ', b.n);
end;

procedure Both(x: TRec; y: TRec);
begin
  x.s := y.s;
  writeln('both ', x.s, ' ', x.n, ' ', y.n);
end;

procedure ShowPair(b: TPair);
begin
  b[2] := 'z';
  writeln('pair ', b[1], ' ', b[2]);
end;

function Size(b: TRec): integer;
begin
  b.s := Concat(b.s, '..');
  Size := Length(b.s) + b.n;
end;

function Make(n: integer): TRec;
begin
  Make.s := Concat('mk', 'x');
  Make.n := n;
end;

function Kept(n: integer): TRec;
var
  t: TRec;
begin
  Kept.s := Concat('ke', 'pt');
  Kept.n := n;
  t := Kept;
  Show(Kept);
  writeln('inside ', t.s, ' ', Kept.s);
end;

function Pair: TPair;
var
  t: TPair;
begin
  Pair[1] := Concat('le', 'ft');
  Pair[2] := Concat('ri', 'ght');
  t := Pair;
  writeln('inside ', t[1], ' ', Pair[2]);
end;

begin
  for k := 1 to 2 do
  begin
    Show(Make(k));
    Peek(Make(k));
    Both(Make(k), Make(k + 10));
    writeln('size ', Size(Make(k)));
    ShowPair(Pair);
  end;
  r := Kept(5);
  a := Pair;
  writeln('caller ', r.s, ' ', r.n, ' ', a[1], ' ', a[2]);
end.
