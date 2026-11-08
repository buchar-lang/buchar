// =============================================
// File: tests\pascalli\cases\frontend\smoke\pointer_field_selector\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation
// PASCALLI/LOWER-FIX-1: a field selector after a dereference, assigned and
// read, alone and chained with a further field and a subscript.
program PointerFieldSelector;
type
  Inner = record
    x: integer;
  end;
  Entry = record
    count: integer;
    inner: Inner;
    vals: array[1..3] of integer;
  end;
  PEntry = ^Entry;
var
  p: PEntry;
  n: integer;
begin
  p^.count := 4;
  p^.inner.x := 5;
  p^.vals[2] := 6;
  n := p^.count + p^.inner.x + p^.vals[2]
end.
