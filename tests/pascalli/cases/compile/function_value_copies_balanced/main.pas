// =============================================
// File: tests\pascalli\cases\compile\function_value_copies_balanced\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

// PASCALLI/LOWER-FIX-4: the places a function value may still be named alone.
// A field or an element of a function type is copied into a routine variable,
// which is then called; a parameterless function variable named alone is its
// call, written and assigned as its result; a function variable is passed to a
// function parameter and stored back into a field.
program FunctionValueCopiesBalanced;
type
  TFunc = function(v: integer): integer;
  TNoArg = function: integer;
  TProc = procedure(v: integer);
  THolder = record
    f: TFunc;
    g: TNoArg;
  end;
var
  holder: THolder;
  table: array[1..2] of TFunc;
  fv, other: TFunc;
  gv: TNoArg;
  pv: TProc;
  i: integer;

function Twice(v: integer): integer;
begin
  Twice := v * 2
end;

function Seven: integer;
begin
  Seven := 7
end;

procedure Show(v: integer);
begin
  writeln('show ', v)
end;

function Apply(f: TFunc; v: integer): integer;
begin
  Apply := f(v)
end;

begin
  holder.f := Twice;
  holder.g := Seven;
  table[2] := Twice;
  fv := holder.f;
  other := table[2];
  gv := holder.g;
  writeln(fv(5), ' ', other(6), ' ', gv, ' ', gv + 1);
  i := gv;
  writeln(i);
  holder.f := fv;
  fv := holder.f;
  writeln(Apply(fv, 10));
  pv := Show;
  pv(3);
  write(true, ' ', 'c', ' ', 1.5);
  writeln
end.
