// =============================================
// File: tests\pascalli\cases\compile\func_value_var_argument_error\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

// PASCALLI/SEM-FIX-2: a function variable passed where a `var` string is
// expected is its call's result, not a variable; where a function parameter
// takes it, it is the variable (`func_arg_var`).
program FuncValueVarArgumentError;
var
  g: function: string;

function Greeting: string;
begin
  Greeting := 'hi'
end;

procedure Grow(var s: string);
begin
  s := Concat(s, '!')
end;

begin
  g := Greeting;
  Grow(g)
end.
