// =============================================
// File: tests\pascalli\cases\compile\function_result_dereference_error\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

// PASCALLI/SEM-FIX-9: a '^' after a function, or a function variable, whose
// result is no pointer is reported at the '^' as a non-pointer is, read,
// assigned and passed to a `var` parameter, inside the function's own body and
// outside it. Typed from the function itself, each was typed `error` with no
// diagnostic, and so was a function variable that takes arguments, which has
// no call to make here. A pointer result is checked as its pointee, so
// `s := GetP^` is a type mismatch rather than a failure of LLVM verification.
// `Cell^` of a function missing its argument is reported once, by the call
// rules, with no mismatch after it.
program FunctionResultDereferenceError;
type
  PInt = ^integer;
  TGetI = function: integer;
  TCellFn = function(v: integer): PInt;
var
  stored, n: integer;
  s: string;
  fi: TGetI;
  g: TCellFn;

function GetP: PInt;
begin
  GetP := @stored
end;

function GetI: integer;
begin
  GetI := 1;
  GetI^ := 2
end;

function GetS: string;
begin
  GetS := 'x'
end;

function Cell(v: integer): PInt;
begin
  Cell := @stored
end;

procedure Bump(var x: integer);
begin
  x := x + 1
end;

begin
  fi := GetI;
  g := Cell;
  writeln(GetI^);
  n := GetI^;
  GetI^ := 3;
  Bump(GetI^);
  writeln(GetS^);
  writeln(fi^);
  fi^ := 4;
  n := g^;
  writeln(g^);
  s := GetP^;
  n := Cell^;
  s := Cell^;
  writeln(GetP^)
end.
