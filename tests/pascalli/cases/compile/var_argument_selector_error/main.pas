// =============================================
// File: tests\pascalli\cases\compile\var_argument_selector_error\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

// PASCALLI/LOWER-FIX-6: an element or a field passed to a `var` or `out`
// parameter is refused when it is no variable's storage - selected from a
// call's result, whose write would be lost, from a `const` parameter, or from
// a function's own name, which is refused alone. A field of the wrong type is
// still reported as a type mismatch. PASCALLI/LOWER-FIX-7: a string's character
// is a variable when its string is, so it is refused from the same three bases,
// and a character passed as an integer is a type mismatch.
program VarArgumentSelectorError;
type
  TEntry = record
    n: integer;
    s: string;
  end;
  TArr = array[1..3] of integer;
var
  r: TEntry;
  s: string;

procedure IncI(var x: integer);
begin
  x := x + 1
end;

procedure SetC(var c: char);
begin
  c := 'z'
end;

procedure Zero(out x: integer);
begin
  x := 0
end;

function GetArr: TArr;
var t: TArr;
begin
  t[1] := 1; t[2] := 2; t[3] := 3;
  GetArr := t
end;

function GetRec: TEntry;
var t: TEntry;
begin
  t.n := 1; t.s := 'g';
  GetRec := t
end;

function GetStr: string;
begin
  GetStr := 'g'
end;

procedure ByConst(const c: TEntry; const q: TArr; const cs: string);
begin
  IncI(c.n);
  Zero(q[1]);
  SetC(cs[1])
end;

function Own: TArr;
begin
  Own[1] := 0;
  IncI(Own[1])
end;

function OwnS: string;
begin
  OwnS := 'o';
  SetC(OwnS[1])
end;

begin
  s := 'abc';
  IncI(GetArr[1]);
  IncI(GetRec.n);
  SetC(GetStr[1]);
  IncI(s[1]);
  IncI(r.s)
end.
