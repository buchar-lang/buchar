// =============================================
// File: tests\pascalli\cases\compile\write_argument_unwritable_error\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

// PASCALLI/LOWER-FIX-4: Write and WriteLn print each argument with the writer
// for its kind. Lowering skipped an argument of any other kind without a word,
// so each argument below compiled and printed nothing. A function variable
// that takes arguments was called with none, and a function-typed field or
// element was passed to the integer writer and refused by IR verification.
program WriteArgumentUnwritableError;
type
  TRec = record
    a: integer;
  end;
  TArr = array[1..3] of integer;
  TSet = set of char;
  PInt = ^integer;
  TProc = procedure(v: integer);
  TFunc = function(v: integer): integer;
  TNoArg = function: integer;
  THolder = record
    f: TFunc;
    g: TNoArg;
  end;
var
  r: TRec;
  a: TArr;
  s: TSet;
  p: PInt;
  pv: TProc;
  fv: TFunc;
  holder: THolder;
  table: array[1..2] of TNoArg;

procedure Show(v: integer);
begin
  writeln(v)
end;

procedure Report(f: TFunc);
begin
  writeln(f)
end;

begin
  writeln(Show);
  writeln(pv);
  write(r);
  writeln(a);
  writeln(s);
  writeln(p);
  writeln(nil);
  writeln(fv);
  writeln(holder.f);
  writeln(holder.g);
  write('table ', table[1])
end.
