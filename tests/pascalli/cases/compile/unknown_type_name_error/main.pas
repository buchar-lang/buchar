// =============================================
// File: tests\pascalli\cases\compile\unknown_type_name_error\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

// PASCALLI/SEM-FIX-5: a type name that names no type is reported where it is
// written, in an alias, an array element, a field, a set base, a pointer
// target, a variable, a parameter and a function result. `pointer`, `void` and
// `error` are no PASCALLI types and a variable is no type. A pointer's target
// may follow it in its section (PASCALLI/LOWER-FIX-8). `w: TBad` reports
// nothing more, since `TBad` was reported at `foo`; `tok` is `TOk` anyway.
program UnknownTypeNameError;
const
  Limit = 3;
type
  TBad = foo;
  TArr = array[1..2] of bar;
  TRec = record f: baz; end;
  TSet = set of qset;
  PNode = ^TNode;
  TNode = record v: integer; next: ^TNode; end;
  TOk = integer;
var
  q: foo;
  pp: pointer;
  pf: ^nosuch;
  x: integer;
  w: TBad;
  vv: void;
  ee: error;
  xx: x;
  lim: Limit;
  ok: tok;

procedure Take(a: qux; var b: TOk);
begin
  b := 1
end;

function Give: quux;
begin
end;

begin
  pp := @x;
  q := 2;
  w := 1;
  ok := 4;
  writeln(ok)
end.
