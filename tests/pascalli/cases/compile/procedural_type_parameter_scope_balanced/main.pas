// =============================================
// File: tests\pascalli\cases\compile$1\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

// PASCALLI/SEM-FIX-3: a parameter named in a procedural type belongs to that
// type alone. Before, it was declared in the enclosing scope, so the variable
// `s` below silently became that parameter - and leaked its string - and the
// routine parameter `value` became the inner function type's parameter.
program ProceduralTypeParameterScopeBalanced;
type
  TShow = procedure(s: string);
var
  s: string;
  f: TShow;
  h: function(value: integer): integer;

procedure Show(t: string); begin writeln(t) end;
function Half(value: integer): integer; begin Half := value div 2 end;

function Apply(fn: function(value: integer): integer; value: integer): integer;
begin
  Apply := fn(value) + value
end;

begin
  s := 'abc' + 'def';
  f := Show;
  f(s);
  s := s + '!';
  writeln(s);
  h := Half;
  writeln(Apply(h, 10))
end.
