// =============================================
// File: tests\pascalli\cases\compile\function_name_argument_balanced\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

// PASCALLI/VAR-FUNC-FIX-1: a function named as the argument of a routine
// parameter is passed as its address. Before, it was first called with no
// arguments: BIR verification refused that call for a function of one or two
// parameters, and a parameterless function or function variable ran once for
// nothing, so `calls` below counted two calls for every one.
program FunctionNameArgumentBalanced;
var
  calls: integer;
  g: function: integer;

function Half(v: integer): integer;
begin
  Half := v div 2
end;

function Sum(a, b: integer): integer;
begin
  Sum := a + b
end;

function Greet(name: string): string;
begin
  Greet := 'hello ' + name
end;

function Seven: integer;
begin
  calls := calls + 1;
  Seven := 7
end;

function Apply(fn: function(v: integer): integer; w: integer): integer;
begin
  Apply := fn(w)
end;

function Combine(fn: function(a, b: integer): integer; x, y: integer): integer;
begin
  Combine := fn(x, y)
end;

function Decorate(fn: function(name: string): string; who: string): string;
begin
  Decorate := fn(who) + '!'
end;

function Bump(fn: function: integer): integer;
begin
  Bump := fn + 1
end;

begin
  writeln(Apply(Half, 10));
  writeln(Combine(Sum, 3, 4));
  writeln(Decorate(Greet, 'world'));
  calls := 0;
  writeln(Bump(Seven));
  writeln(calls);
  g := Seven;
  writeln(Bump(g));
  writeln(calls)
end.
