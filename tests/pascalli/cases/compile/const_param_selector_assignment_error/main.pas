// =============================================
// File: tests\pascalli\cases\compile\const_param_selector_assignment_error\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

// PASCALLI/SEM-FIX-10: an element or a field of a `const` parameter is part of
// it, so a store to one is refused as one to the parameter is, at the
// parameter's name, however the chain mixes fields and elements and for a
// string's character too. The operand of `new` and `dispose` is stored into,
// so a `const` parameter is refused there, bare or selected. Each target is
// reported once.
program ConstParamSelectorAssignmentError;
type
  PInt = ^integer;
  TArr = array[1..2] of integer;
  TInner = record
    m: integer;
  end;
  THolder = record
    n: integer;
    a: TArr;
    p: PInt;
    s: string;
    inner: TInner;
    items: array[1..2] of TInner;
  end;

procedure Fields(const k: THolder);
begin
  k.n := 5;
  k.a[1] := 6;
  k.s[1] := 'x';
  k.inner.m := 7;
  k.items[2].m := 8;
  new(k.p);
  dispose(k.p)
end;

procedure Elements(const a: TArr; const s: string);
begin
  a[2] := 1;
  s[1] := 'y'
end;

procedure Pointers(const p: PInt);
begin
  new(p);
  dispose(p)
end;

begin
end.
