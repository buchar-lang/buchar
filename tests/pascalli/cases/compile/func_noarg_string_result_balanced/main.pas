// =============================================
// File: tests\pascalli\cases\compile\func_noarg_string_result_balanced\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

// BUCLE/ARC-FIX-1: a parameterless function's string result is a +1 the caller
// owns, called by its name or through a function variable. Each use below -
// bound, passed, nested, inside a routine, in a loop - releases it.
// PASCALLI/SEM-FIX-2: the function variable is a string argument to a string
// builtin, as the function's own name is.
program FuncNoargStringResultBalanced;
var
  t: string;
  g: function: string;
  i, n: integer;

function Greeting: string;
begin
  Greeting := Concat('hel', 'lo')
end;

function Twice: string;
begin
  Twice := Concat(Greeting, Greeting)
end;

procedure Local;
var u: string;
begin
  u := Greeting;
  writeln(u, ' ', Greeting)
end;

begin
  g := Greeting;
  for i := 1 to 3 do
  begin
    t := Greeting;
    writeln(t);
    writeln(Greeting);
    n := Length(Greeting);
    writeln(Concat(Greeting, '!'), ' ', n);
    writeln(Twice);
    Local;
    t := g;
    writeln(t, ' ', g);
    writeln(Concat(g, '?'), ' ', Length(g))
  end
end.
