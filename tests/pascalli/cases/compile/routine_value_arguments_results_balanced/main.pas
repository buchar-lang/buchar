// =============================================
// File: tests\pascalli\cases\compile\routine_value_arguments_results_balanced\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

// PASCALLI/LOWER-FIX-5: a field or an element of a routine type, plain or
// behind a nested selector, is passed to a routine parameter as its value - to
// a function in an expression, to a procedure in a statement, and through a
// routine variable in both. A routine assigned to a function's routine-typed
// result is stored there, from a routine variable, a parameter, a function's
// name, a procedure's name, a field, an element and a call.
program RoutineValueArgumentsResultsBalanced;
type
  TFunc = function(v: integer): integer;
  TNoArg = function: integer;
  TProc = procedure(v: integer);
  TInner = record
    f: TFunc;
    p: TProc;
  end;
  TOuter = record
    inner: TInner;
    list: array[1..2] of TFunc;
  end;
  THolder = record
    f: TFunc;
    p: TProc;
  end;
var
  holder: THolder;
  outer: TOuter;
  table: array[1..2] of TFunc;
  procs: array[1..2] of TProc;
  recs: array[1..2] of THolder;
  fv, other: TFunc;
  gv: TNoArg;
  pv: TProc;
  applyVar: function(f: TFunc; v: integer): integer;
  runVar: procedure(p: TProc; v: integer);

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

procedure Run(p: TProc; v: integer);
begin
  p(v)
end;

procedure RunF(f: TFunc; v: integer);
begin
  writeln('runf ', f(v))
end;

function Through(f: TFunc): TFunc;
begin
  Through := f
end;

function PickVar(k: integer): TFunc;
begin
  PickVar := fv
end;

function PickName(k: integer): TFunc;
begin
  PickName := Twice
end;

function PickField(k: integer): TFunc;
begin
  PickField := holder.f
end;

function PickElem(k: integer): TFunc;
begin
  PickElem := table[2]
end;

function PickCall(f: TFunc): TFunc;
begin
  PickCall := Through(f)
end;

function PickProc(p: TProc): TProc;
begin
  PickProc := p
end;

function PickProcName(k: integer): TProc;
begin
  PickProcName := Show
end;

function PickNoArg(k: integer): TNoArg;
begin
  PickNoArg := gv
end;

function PickNoArgName(k: integer): TNoArg;
begin
  PickNoArgName := Seven
end;

begin
  holder.f := Twice;
  holder.p := Show;
  table[2] := Twice;
  procs[1] := Show;
  recs[2].f := Twice;
  outer.inner.f := Twice;
  outer.inner.p := Show;
  outer.list[1] := Twice;
  fv := Twice;
  gv := Seven;
  applyVar := Apply;
  runVar := Run;

  writeln(Apply(fv, 10));
  writeln(Apply(holder.f, 11));
  writeln(Apply(table[2], 12));
  writeln(Apply(outer.inner.f, 13));
  writeln(Apply(outer.list[1], 14));
  writeln(Apply(recs[2].f, 15));
  writeln(applyVar(holder.f, 16));
  Run(holder.p, 1);
  Run(procs[1], 2);
  Run(outer.inner.p, 3);
  runVar(holder.p, 4);
  RunF(holder.f, 17);
  RunF(outer.list[1], 18);

  other := Through(fv);
  writeln(other(19));
  other := PickVar(0);
  writeln(other(20));
  other := PickName(0);
  writeln(other(21));
  other := PickField(0);
  writeln(other(22));
  other := PickElem(0);
  writeln(other(23));
  other := PickCall(fv);
  writeln(other(24));
  other := Through(holder.f);
  writeln(other(25));
  pv := PickProc(Show);
  pv(5);
  pv := PickProcName(0);
  pv(6);
  gv := PickNoArg(0);
  writeln(gv);
  gv := PickNoArgName(0);
  writeln(gv)
end.
