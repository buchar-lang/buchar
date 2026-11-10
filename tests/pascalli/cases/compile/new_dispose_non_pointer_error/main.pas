// =============================================
// File: tests\pascalli\cases\compile\new_dispose_non_pointer_error\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

// PASCALLI/GRAMMAR-FIX-3: the operand of `new` and `dispose` may be any
// variable reference, and one that holds no pointer is refused as a name of
// one is: a field, a field reached through a pointer, an element and a
// pointee, each reported once at its outermost selector. A field the record
// does not have, a field of a function's result and an unknown name are
// reported where they fail, and not refused again.
program NewDisposeNonPointerError;
type
  PNode = ^TNode;
  TNode = record
    v: integer;
    next: PNode;
  end;
  THolder = record
    count: integer;
    p: PNode;
  end;
var
  c: PNode;
  r: THolder;
  a: array[1..2] of integer;
  n: integer;

function Make: THolder;
begin
  Make.count := 0
end;

begin
  new(r.count);
  dispose(c^.v);
  new(a[1]);
  dispose(c^);
  new(c^.nosuch);
  new(Make.p);
  new(n);
  dispose(q)
end.
