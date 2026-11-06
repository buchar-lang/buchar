// =============================================
// File: tests\pascalli\cases\compile\func_result_field_balanced\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

// PASCALLI/FIELD-INDEX: a field of a function's own result is assigned inside
// its body, as `F[i]` is, and outside it a parameterless function, or a
// function variable, is called and the field read from the result, alone or
// in a chain. Before, `F.x := v` stored nothing and `F.x` read nothing. Each
// result read this way is a temporary the statement releases.
program FuncResultFieldBalanced;
type
  TItem = record
    k: integer;
    s: string;
    v: array[1..2] of integer;
  end;
  TItems = array[1..2] of TItem;
var
  x: TItem;
  g: function: TItem;
  s: string;

function Make: TItem;
begin
  Make.k := 3;
  Make.s := Concat('ma', 'de');
  Make.v[2] := Make.k + 5
end;

function Pair: TItems;
begin
  Pair[2].k := 4;
  Pair[2].s := Concat('pa', 'ir')
end;

function MakeN(n: integer): TItem;
begin
  MakeN.k := n;
  MakeN.s := 'n';
  MakeN.v[1] := n * 2
end;

begin
  x := Make;
  writeln(x.k, ' ', x.s, ' ', x.v[2]);
  writeln(Make.k, ' ', Make.s, ' ', Make.v[2], ' ', Make.s[1]);
  s := Pair[2].s;
  writeln(Pair[2].k, ' ', s);
  g := Make;
  writeln(g.k, ' ', g.s);
  x := MakeN(6);
  writeln(x.k, ' ', x.s, ' ', x.v[1])
end.
