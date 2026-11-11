// =============================================
// File: tests\pascalli\cases\compile\const_param_pointee_store_balanced\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

// PASCALLI/SEM-FIX-10: what a pointer points at is no part of the `const`
// parameter that holds the pointer, so a store through a '^' is accepted and
// reaches the caller's storage: `k.p^`, `p^`, `q^.n`, `q^.a[1]`, and `new` and
// `dispose` of a field reached through `q^`. A field stored into a value
// parameter stays in the copy, and one stored into a `var` parameter reaches
// the caller.
program ConstParamPointeeStoreBalanced;
type
  PInt = ^integer;
  TArr = array[1..2] of integer;
  THolder = record
    n: integer;
    a: TArr;
    p: PInt;
  end;
  PHolder = ^THolder;
var
  h: THolder;
  ph: PHolder;
  cell: PInt;

procedure ThroughField(const k: THolder);
begin
  k.p^ := k.p^ + 10
end;

procedure ThroughPointers(const p: PInt; const q: PHolder);
begin
  p^ := 3;
  q^.n := 4;
  q^.a[1] := 5;
  new(q^.p);
  q^.p^ := 6
end;

procedure ReleaseField(const q: PHolder);
begin
  dispose(q^.p)
end;

procedure ByValue(k: THolder);
begin
  k.n := 99;
  k.a[2] := 99
end;

procedure ByReference(var k: THolder);
begin
  k.n := k.n + 1;
  k.a[2] := 8
end;

begin
  h.n := 1;
  h.a[1] := 2;
  h.a[2] := 0;
  new(h.p);
  h.p^ := 7;
  ThroughField(h);
  writeln(h.p^);
  new(cell);
  new(ph);
  ThroughPointers(cell, ph);
  writeln(cell^, ' ', ph^.n, ' ', ph^.a[1], ' ', ph^.p^);
  ReleaseField(ph);
  ByValue(h);
  writeln(h.n, ' ', h.a[2]);
  ByReference(h);
  writeln(h.n, ' ', h.a[2]);
  dispose(ph);
  dispose(cell);
  dispose(h.p)
end.
