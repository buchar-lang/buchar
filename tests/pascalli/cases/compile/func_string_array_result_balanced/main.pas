// =============================================
// File: tests\pascalli\cases\compile\func_string_array_result_balanced\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

// BUCLE/ARC-FIX-2: a function returning an array of strings fills a hidden
// destination the caller owns. The destination starts empty, an element
// written into it is retained, and its old value is released, whether the
// result is filled element by element or assigned whole from a local, called
// with arguments, without, or through a function variable.
// PASCALLI/SEM-FIX-2: the function variable is a value argument of its
// result type, `Show(h)`, as the function's own name is.
program FuncStringArrayResultBalanced;
type
  TPair = array[1..2] of string;
var
  p, q: TPair;
  h: function: TPair;
  i: integer;

function Elements(k: integer): TPair;
begin
  Elements[1] := Concat('le', 'ft');
  Elements[1] := Concat(Elements[1], '!');
  Elements[2] := Concat('ri', 'ght');
  writeln(Length(Elements[1]) + k)
end;

function Whole(k: integer): TPair;
var r: TPair;
begin
  Whole[1] := Concat('st', 'ale');
  r[1] := Concat('up', 'per');
  r[2] := Concat('lo', 'wer');
  Whole := r;
  writeln(Concat(Whole[2], '?'), ' ', k)
end;

function ElementsNoArgs: TPair;
begin
  ElementsNoArgs[1] := Concat('no', 'rth');
  ElementsNoArgs[2] := Concat('so', 'uth')
end;

function WholeNoArgs: TPair;
var r: TPair;
begin
  r[1] := Concat('ea', 'st');
  r[2] := Concat('we', 'st');
  WholeNoArgs := r
end;

function Unassigned: TPair;
begin
end;

procedure Show(x: TPair);
begin
  writeln('[', x[1], '|', x[2], ']')
end;

procedure Local;
var u: TPair;
begin
  u := Whole(2);
  Show(u);
  Show(ElementsNoArgs)
end;

begin
  h := WholeNoArgs;
  for i := 1 to 3 do
  begin
    p := Elements(i);
    Show(p);
    p := Whole(i);
    Show(p);
    Show(Elements(i));
    q := ElementsNoArgs;
    Show(q);
    q := WholeNoArgs;
    Show(q);
    Show(WholeNoArgs);
    p := h;
    Show(p);
    Show(h);
    p := Unassigned;
    Show(p);
    Local
  end
end.
