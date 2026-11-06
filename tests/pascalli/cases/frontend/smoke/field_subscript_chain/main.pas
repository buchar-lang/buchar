// =============================================
// File: tests\pascalli\cases\frontend\smoke\field_subscript_chain\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

// PASCALLI/FIELD-INDEX: a chain mixes fields and subscripts in either order;
// the outermost link of an assignment target is the one given the lvalue role.
program FieldSubscriptChain;
var
  r: record
    name: string;
    vals: array[1..2] of integer;
  end;
  a: array[1..2] of record
    x: integer;
  end;
begin
  r.name := 'ab';
  r.name[1] := Chr(113);
  a[1].x := 2;
  r.vals[2] := a[1].x;
  a[2].x := r.vals[2];
  writeln(r.name[2], a[r.vals[2]].x)
end.
