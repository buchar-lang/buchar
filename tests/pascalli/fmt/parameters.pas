// =============================================
// File: tests\pascalli\fmt\parameters.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

program Parameters;
type
  Action = procedure;
  Report = procedure(a: integer; b: integer);
  Source = function: integer;
  Scale = function(value: real): real;
procedure Hello;
begin
  writeln('Hello')
end;
procedure Show(a: integer; b: integer);
begin
  writeln(a + b)
end;
function Answer: integer;
begin
  Answer := 42
end;
function Half(value: real): real;
begin
  Half := value / 2.0
end;
var
  act: Action;
  rep: Report;
  src: Source;
  sc: Scale;
begin
  act := Hello;
  rep := Show;
  src := Answer;
  sc := Half;
  act();
  rep(1, 2);
  writeln(sc(1.0))
end.
