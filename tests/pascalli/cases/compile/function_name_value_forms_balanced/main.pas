// =============================================
// File: tests\pascalli\cases\compile\function_name_value_forms_balanced\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

// PASCALLI/LOWER-FIX-2: the places where a function that takes arguments may
// be named alone. Inside its own body the name is the result variable, also
// after a forward declaration. Where a function value is expected it is the
// function: a routine variable, and a record field or array element of a
// routine type, which before were lowered as a call with no arguments and
// refused by BIR verification.
program FunctionNameValueFormsBalanced;
type
  TGreet = function(name: string): string;
  THolder = record
    greet: TGreet;
  end;
var
  g: TGreet;
  holder: THolder;
  greeters: array[1..2] of TGreet;
  s: string;

function Twice(name: string): string; forward;

function Greet(name: string): string;
begin
  Greet := 'hello ' + name;
  writeln(Greet);
  Greet := Greet + '!'
end;

function Twice(name: string): string;
begin
  Twice := name;
  Twice := Twice + Twice
end;

begin
  g := Greet;
  s := g('ann');
  writeln(s);
  holder.greet := Greet;
  g := holder.greet;
  writeln(g('bob'));
  greeters[1] := Greet;
  greeters[2] := Twice;
  g := greeters[2];
  s := g('ab');
  writeln(s);
  g := greeters[1];
  writeln(g(s))
end.
