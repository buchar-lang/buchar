// =============================================
// File: tests\pascalli\cases\compile\routine_value_call_result_balanced\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

// PASCALLI/SEM-FIX-7: a parameterless function, or a variable or parameter of
// a parameterless function type, named alone where a routine is expected is
// the routine itself when its own type is the one expected, and its call when
// only the call's result is - assigned to a routine variable, to a function's
// routine result, and passed to a function or a procedure parameter. Before,
// the call was refused as `cannot assign 'function' to 'function'`, and one
// returning a procedure stored the function itself. `calls` counts each call.
program RoutineValueCallResultBalanced;
type
  TFunc = function(v: integer): integer;
  TNoArg = function: integer;
  TProc = procedure(v: integer);
  TMaker = function: TFunc;
  TNoArgMaker = function: TNoArg;
  TProcMaker = function: TProc;
var
  calls: integer;
  other: TFunc;
  gv: TNoArg;
  p: TProc;
  mk: TMaker;
  nm: TNoArgMaker;
  pm: TProcMaker;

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

function PickVar: TFunc;
begin
  calls := calls + 1;
  PickVar := Twice
end;

function PickNoArg: TNoArg;
begin
  calls := calls + 1;
  PickNoArg := Seven
end;

function GetProc: TProc;
begin
  calls := calls + 1;
  GetProc := Show
end;

function Pass: TFunc;
begin
  Pass := PickVar
end;

function PassMaker(m: TMaker): TFunc;
begin
  PassMaker := m
end;

function Apply(f: TFunc; v: integer): integer;
begin
  Apply := f(v)
end;

procedure Run(q: TProc; v: integer);
begin
  q(v)
end;

procedure ApplyMaker(m: TMaker; v: integer);
begin
  writeln(Apply(m, v))
end;

begin
  calls := 0;
  other := PickVar;
  writeln(other(5), ' ', calls);
  gv := PickNoArg;
  writeln(gv, ' ', calls);
  p := GetProc;
  p(1);
  writeln(calls);

  other := Pass;
  writeln(other(6), ' ', calls);
  writeln(Apply(PickVar, 7), ' ', calls);
  Run(GetProc, 2);
  writeln(calls);

  mk := PickVar;
  nm := PickNoArg;
  pm := GetProc;
  writeln(calls);
  other := mk;
  writeln(other(8), ' ', calls);
  gv := nm;
  writeln(gv, ' ', calls);
  p := pm;
  p(3);
  writeln(Apply(mk, 9), ' ', calls);
  Run(pm, 4);
  writeln(calls);

  other := PassMaker(mk);
  writeln(other(10), ' ', calls);
  other := PassMaker(PickVar);
  writeln(other(11), ' ', calls);
  ApplyMaker(mk, 12);
  writeln(calls)
end.
