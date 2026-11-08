// =============================================
// File: tests\pascalli\cases\compile\routine_value_call_result_mismatch_error\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

// PASCALLI/SEM-FIX-7: a routine named alone where a routine is expected is
// refused when neither it nor a call of it without arguments has the type
// expected - a function whose result is another routine, one that takes
// parameters, and a routine variable. Both signatures are named, where both
// used to read `cannot assign 'function' to 'function'`.
program RoutineValueCallResultMismatchError;
type
  TFunc = function(v: integer): integer;
  TProc = procedure(var v: integer);
var
  other: TFunc;
  p: TProc;
  mp: function: TProc;

procedure Bump(var v: integer);
begin
  v := v + 1
end;

function Twice(v: integer): integer;
begin
  Twice := v * 2
end;

function GetProc: TProc;
begin
  GetProc := Bump
end;

function Make(n: integer): TFunc;
begin
  Make := Twice
end;

function Apply(f: TFunc; v: integer): integer;
begin
  Apply := f(v)
end;

begin
  mp := GetProc;
  other := GetProc;
  other := Make;
  other := mp;
  p := Twice;
  writeln(Apply(GetProc, 1))
end.
