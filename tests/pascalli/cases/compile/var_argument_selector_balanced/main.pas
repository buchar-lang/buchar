// =============================================
// File: tests\pascalli\cases\compile\var_argument_selector_balanced\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

// PASCALLI/LOWER-FIX-6: an element, a field and a pointer's target are
// variables, so each is passed to a `var` or `out` parameter by its address -
// alone, in a chain, through a parameter, from a nested routine and in a
// function call. Each write lands in the caller's storage, a string field's
// included, and the heap stays balanced.
program VarArgumentSelectorBalanced;
type
  TEntry = record
    n: integer;
    s: string;
  end;
  TArr = array[1..3] of integer;
  TBox = record
    a: TArr;
    e: TEntry;
  end;
  PEntry = ^TEntry;
var
  a: TArr;
  m: array[1..2] of TArr;
  r: TEntry;
  ra: array[1..2] of TEntry;
  b: TBox;
  p: PEntry;
  pn: ^integer;
  i: integer;

procedure IncI(var x: integer);
begin
  x := x + 1
end;

procedure IncR(var e: TEntry);
begin
  e.n := e.n + 10;
  e.s := e.s + '!'
end;

procedure Mark(var t: string);
begin
  t := t + '?'
end;

procedure IncA(var q: TArr);
begin
  q[2] := q[2] + 100
end;

procedure Zero(out x: integer);
begin
  x := 0
end;

procedure Swap(var x, y: integer);
var t: integer;
begin
  t := x;
  x := y;
  y := t
end;

function IncTwice(var x: integer): integer;
begin
  x := x + 1;
  IncTwice := x * 2
end;

procedure ThroughVar(var e: TEntry; var q: TArr);
begin
  IncI(e.n);
  Mark(e.s);
  IncI(q[3])
end;

procedure ThroughValue(q: TArr);
begin
  IncI(q[1]);
  writeln('copy ', q[1])
end;

procedure Outer;
  procedure Inner;
  begin
    IncI(a[3]);
    IncI(ra[2].n)
  end;
begin
  Inner
end;

begin
  a[1] := 1; a[2] := 2; a[3] := 3;
  m[2][1] := 20;
  r.n := 5; r.s := 'r';
  ra[1].n := 7; ra[1].s := 'x';
  ra[2].n := 8; ra[2].s := 'y';
  b.a[2] := 0; b.a[3] := 30; b.e.n := 40; b.e.s := 'b';
  new(p); p^.n := 50; p^.s := 'p';
  new(pn); pn^ := 60;
  i := 2;

  IncI(a[1]);
  IncI(a[i]);
  IncI(r.n);
  IncI(ra[1].n);
  IncR(ra[1]);
  IncI(m[2][1]);
  IncI(b.a[3]);
  IncI(b.e.n);
  IncR(b.e);
  IncA(b.a);
  IncI(p^.n);
  IncR(p^);
  IncI(pn^);
  Mark(r.s);
  Mark(ra[2].s);
  Zero(m[2][2]);
  writeln(IncTwice(a[3]));
  Swap(a[1], a[2]);
  Swap(ra[1].n, ra[2].n);
  ThroughVar(ra[2], b.a);
  ThroughValue(a);
  Outer;

  writeln(a[1], ' ', a[2], ' ', a[3]);
  writeln(m[2][1], ' ', m[2][2]);
  writeln(r.n, ' ', r.s);
  writeln(ra[1].n, ' ', ra[1].s, ' ', ra[2].n, ' ', ra[2].s);
  writeln(b.a[2], ' ', b.a[3], ' ', b.e.n, ' ', b.e.s);
  writeln(p^.n, ' ', p^.s, ' ', pn^);
  dispose(p);
  dispose(pn)
end.
