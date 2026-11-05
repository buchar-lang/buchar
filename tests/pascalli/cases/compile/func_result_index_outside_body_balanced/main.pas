// =============================================
// File: tests\pascalli\cases\compile\func_result_index_outside_body_balanced\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

// PASCALLI/SEM-FIX-2 (DG-SEM-FIX-2-A): outside its own body, a parameterless
// function named as a subscript base is called and its result indexed - an
// array of strings or integers, a string, a nested array - and so is a
// function variable. Before, `Pair[2]` in the main block stored a constant 0,
// which the string assignment retained, and `Nums[2]` and `Word3[2]` read 0.
// Each result is a temporary the statement releases.
program FuncResultIndexOutsideBodyBalanced;
type
  TPair = array[1..2] of string;
  TNums = array[1..3] of integer;
  TGrid = array[1..2] of array[1..2] of integer;
var
  s: string;
  c: char;
  n, i: integer;
  h: function: TPair;
  w: function: string;

function Pair: TPair;
begin
  Pair[1] := Concat('le', 'ft');
  Pair[2] := Concat('ri', 'ght')
end;

function Nums: TNums;
begin
  Nums[1] := 10;
  Nums[2] := 20;
  Nums[3] := 30
end;

function Word3: string;
begin
  Word3 := Concat('xy', 'z')
end;

function Grid: TGrid;
begin
  Grid[1][1] := 1;
  Grid[1][2] := 2;
  Grid[2][1] := 3;
  Grid[2][2] := 4
end;

function Later: TNums; forward;

procedure Nested;
begin
  writeln(Pair[1], ' ', Nums[3], ' ', Word3[3], ' ', Later[2])
end;

function Later: TNums;
begin
  Later[1] := 7;
  Later[2] := 8;
  Later[3] := Later[1] + Later[2]
end;

begin
  h := Pair;
  w := Word3;
  for i := 1 to 3 do
  begin
    s := Pair[2];
    writeln(s, ' ', Pair[1]);
    n := Nums[2];
    writeln(n, ' ', Nums[3] + Nums[i]);
    c := Word3[2];
    writeln(c, ' ', Word3[i]);
    writeln(Grid[2][1], ' ', Grid[i mod 2 + 1][2]);
    s := h[1];
    writeln(s, ' ', h[2], ' ', w[3], ' ', Later[3]);
    Nested
  end
end.
