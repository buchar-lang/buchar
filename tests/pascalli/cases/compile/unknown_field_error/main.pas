// =============================================
// File: tests\pascalli\cases\compile\unknown_field_error\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

// PASCALLI/SEM-FIX-4: a field its base does not have is reported at the field
// name, read and assigned, for a plain, a chained, a dereferenced, an indexed,
// a parameter, a function-result and a non-record base. An assigned one stored
// nothing and a read one reached lowering. `r.nosuch.deeper` and `zz.x` each
// report once: a base already in error is not reported again.
program UnknownFieldError;
type
  TInner = record v: integer; end;
  TEntry = record name: string; inner: TInner; end;
  PEntry = ^TEntry;
  TArr = array[1..2] of TEntry;
var
  r: TEntry;
  p: PEntry;
  a: TArr;
  i: integer;
  s: string;

procedure Fill(var e: TEntry);
begin
  e.nosuch := 1;
  i := e.inner.missing
end;

function Make: TEntry;
begin
  Make.nosuch := 'm'
end;

begin
  r.nosuch := 'x';
  s := r.nosuch;
  r.inner.nosuch := 1;
  writeln(r.inner.nosuch);
  new(p);
  p^.nosuch := 'y';
  i := p^.inner.missing;
  a[1].nosuch := 'z';
  s := a[2].nosuch;
  writeln(Make.nosuch);
  i.name := 2;
  writeln(i.name);
  r.inner.v.w := 1;
  p.name := 'q';
  r.nosuch.deeper := 1;
  zz.x := 1;
  dispose(p)
end.
