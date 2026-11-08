// =============================================
// File: tests\pascalli\cases\compile\function_name_missing_arguments_error\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

// PASCALLI/LOWER-FIX-2: a function's bare name is a call of it, so a function
// that takes arguments cannot be named alone. Semantics accepted each name
// below as the function's result, and lowering emitted a call with no
// arguments, which BIR verification refused. Inside a routine nested in the
// function the name is a call too, not the result variable.
program FunctionNameMissingArgumentsError;
type
  PInt = ^integer;
var
  i: integer;
  s: string;
  stored: integer;

function Half(v: integer): integer;
  function Inner: integer;
  begin
    Inner := Half
  end;
begin
  Half := v div 2 + Inner
end;

function Sum(a, b: integer): integer;
begin
  Sum := a + b
end;

function Greet(name: string): string;
begin
  Greet := 'hello ' + name
end;

function Cell(v: integer): PInt;
begin
  stored := v;
  Cell := @stored
end;

begin
  i := Half;
  i := 1 + Sum;
  writeln(Half);
  s := Greet;
  i := Cell^;
  writeln(i, s)
end.
