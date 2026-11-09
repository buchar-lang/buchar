// =============================================
// File: tests\pascalli\cases\compile\record_last_field_without_semicolon\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation
// PASCALLI/GRAMMAR-FIX-2: `;` separates record fields and may stand before
// `end` without being required there. A single field, several fields, a
// written trailing `;`, a nested record and an inline variable record all
// parse to the same fields.
program RecordLastFieldWithoutSemicolon;
type
  One = record v: integer end;
  Two = record x: integer; y: integer end;
  Trailing = record x: integer; y: integer; end;
  Outer = record inner: record a: integer end; b: integer end;
var
  o: One;
  t: Two;
  r: Trailing;
  n: Outer;
  w: record s: string end;
begin
  o.v := 1;
  t.x := 2;
  t.y := 3;
  r.x := 4;
  r.y := 5;
  n.inner.a := 6;
  n.b := 7;
  w.s := 'eight';
  writeln(o.v, ' ', t.x, ' ', t.y, ' ', r.x, ' ', r.y, ' ', n.inner.a, ' ', n.b, ' ', w.s)
end.
