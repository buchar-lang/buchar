// =============================================
// File: tests\pascalli\cases\compile\var_argument_string_char_balanced\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

// PASCALLI/LOWER-FIX-7: a string's character is a variable, so it is passed to
// a `var` or `out` parameter - copied into a temporary and stored back when the
// call returns. It is written in a string, a string[N], a field, an element and
// a pointer's target; through a parameter, from a nested routine, in a function
// call and through routine variables. A shared payload is copied first, so the
// other holder keeps its value; the index is evaluated once; the heap stays
// balanced.
program VarArgumentStringCharBalanced;
type
  TEntry = record
    n: integer;
    s: string;
  end;
  TSetter = procedure(var c: char);
  TMarker = function(var c: char): integer;
var
  s, t: string;
  f: string[4];
  r: TEntry;
  sa: array[1..2] of string;
  ps: ^string;
  setter: TSetter;
  marker: TMarker;
  calls, n: integer;

procedure SetC(var c: char);
begin
  c := 'X'
end;

procedure Next(var c: char);
begin
  c := Succ(c)
end;

procedure Swap(var x, y: char);
var k: char;
begin
  k := x; x := y; y := k
end;

procedure Clear(out c: char);
begin
  c := '-'
end;

function Mark(var c: char): integer;
begin
  Mark := Ord(c);
  c := '#'
end;

function Pick: integer;
begin
  calls := calls + 1;
  Pick := calls
end;

procedure InPlace(var u: string);
begin
  Next(u[2])
end;

procedure OnCopy(u: string);
begin
  SetC(u[1]);
  writeln('copy ', u)
end;

procedure Outer;
  procedure Inner;
  begin
    SetC(s[3])
  end;
begin
  Inner
end;

begin
  s := 'abcde';
  SetC(s[1]);
  writeln(s);

  t := s;
  Next(s[2]);
  writeln(s, ' ', t);

  Swap(s[1], s[5]);
  Clear(s[3]);
  writeln(s);

  calls := 0;
  Next(s[Pick]);
  writeln(s, ' ', calls);

  n := Mark(s[4]);
  writeln(s, ' ', n);

  f := 'pqrs';
  SetC(f[2]);
  Swap(f[1], f[4]);
  writeln(f);

  r.n := 0;
  r.s := 'field';
  SetC(r.s[1]);
  sa[1] := 'one';
  sa[2] := 'two';
  Next(sa[2][3]);
  writeln(r.s, ' ', sa[1], ' ', sa[2]);

  New(ps);
  ps^ := 'heap';
  SetC(ps^[4]);
  writeln(ps^);
  Dispose(ps);

  InPlace(s);
  OnCopy(s);
  writeln(s);

  Outer;
  writeln(s);

  setter := SetC;
  setter(t[2]);
  marker := Mark;
  n := marker(t[3]);
  writeln(t, ' ', n)
end.
