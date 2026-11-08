// =============================================
// File: tests\pascalli\cases\compile\numeric_builtin_argument_error\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

// PASCALLI/SEM-FIX-6: Abs, Sqr, Trunc, Round and Sqrt take one integer or
// real. Any other argument reached lowering as the wrong type: a set, a
// pointer and a function value failed IR verification, `r := abs(r)` passed,
// and a second argument was dropped without a word. Each call is reported
// once, so neither a nested call nor the consumer of a refused result adds a
// diagnostic.
program NumericBuiltinArgumentError;
type
  TColor = (Red, Green);
  TRec = record
    a: integer;
  end;
  TArr = array[1..3] of integer;
  TSet = set of 1..9;
  PInt = ^integer;
  TProc = procedure(v: integer);
  TFunc = function(v: integer): integer;
  THolder = record
    f: TFunc;
  end;
var
  x: integer;
  y: real;
  r: TRec;
  a: TArr;
  s: TSet;
  p: PInt;
  pv: TProc;
  fv: TFunc;
  holder: THolder;
  c: char;
  b: boolean;
  t: string;
  e: TColor;

procedure Show(v: integer);
begin
  writeln(v)
end;

function Twice(v: integer): integer;
begin
  Twice := v * 2
end;

procedure Report(f: TFunc);
begin
  writeln(sqrt(f))
end;

begin
  x := trunc(s);
  x := round(p);
  writeln(sqrt(fv));
  r := abs(r);
  writeln(sqr(r));
  x := abs(abs(r));
  x := trunc(a);
  y := sqrt(nil);
  x := abs(c);
  x := sqr(b);
  x := round(t);
  x := trunc(e);
  y := sqrt(Show);
  y := sqrt(pv);
  y := sqrt(Twice);
  y := sqrt(holder.f);
  x := abs(1, 2);
  x := sqr(3, 4);
  x := trunc(1.7, 2.7);
  x := round(1.7, 2.7);
  y := sqrt(4.0, 9.0)
end.
