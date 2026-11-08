// =============================================
// File: tests\pascalli\cases\compile\function_argument_signature_error\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

// PASCALLI/VAR-FUNC-FIX-1: a routine passed to a routine parameter must have
// that parameter's signature, as one assigned to a routine variable must.
// Before, any function or procedure was accepted where any routine was
// expected, and a function variable of another signature was never compared.
program FunctionArgumentSignatureError;
var
  h: function(v: integer): integer;

function Half(v: integer): integer;
begin
  Half := v div 2
end;

function Scale(v: integer): real;
begin
  Scale := v * 1.5
end;

procedure Show(v: integer);
begin
  writeln(v)
end;

function Apply(fn: function(v: integer): integer; w: integer): integer;
begin
  Apply := fn(w)
end;

function Combine(fn: function(a, b: integer): integer): integer;
begin
  Combine := fn(1, 2)
end;

begin
  h := Half;
  writeln(Apply(Show, 10));
  writeln(Apply(Scale, 10));
  writeln(Combine(Half));
  writeln(Combine(h))
end.
