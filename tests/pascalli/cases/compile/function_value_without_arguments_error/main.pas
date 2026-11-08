// =============================================
// File: tests\pascalli\cases\compile\function_value_without_arguments_error\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

// PASCALLI/LOWER-FIX-4: a function variable or parameter named alone is a call
// of its value, so one that takes arguments cannot be assigned where no
// function value is expected. Semantics typed it as its call's result and
// lowering called it with no arguments. Only a name is called: a field or an
// element of a function type stays the function, and assigning it to an
// integer stored the function's address.
program FunctionValueWithoutArgumentsError;
type
  TFunc = function(v: integer): integer;
  TSum = function(a, b: integer): integer;
  TNoArg = function: integer;
  THolder = record
    f: TFunc;
    g: TNoArg;
  end;
var
  fv: TFunc;
  sum: TSum;
  holder: THolder;
  table: array[1..2] of TFunc;
  i: integer;

function Through(f: TFunc): integer;
begin
  Through := f
end;

begin
  i := fv;
  i := sum;
  i := Through(fv);
  i := holder.g;
  i := holder.f;
  i := table[1];
  writeln(i)
end.
