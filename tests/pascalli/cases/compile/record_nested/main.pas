// =============================================
// File: tests\pascalli\cases\compile\record_nested\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

program RecordNested;
type
  Inner = record
    v: integer;
  end;
  Outer = record
    n: integer;
    inner: Inner;
  end;
var
  o: Outer;
begin
  o.n := 10;
  o.inner.v := 99;
  writeln(o.n);
  writeln(o.inner.v);
  o.inner.v := o.inner.v + o.n;
  writeln(o.inner.v)
end.
