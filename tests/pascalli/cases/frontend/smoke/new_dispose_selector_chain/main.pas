// =============================================
// File: tests\pascalli\cases\frontend\smoke\new_dispose_selector_chain\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation
// PASCALLI/GRAMMAR-FIX-3: `new` and `dispose` of a field reached through a
// pointer, an element, a field and a pointee. Before, each took only a name;
// `new(c)` and `dispose(c)` keep their trees.
program NewDisposeSelectorChain;
type
  PNode = ^TNode;
  TNode = record
    v: integer;
    next: PNode;
  end;
  PInt = ^integer;
  PPInt = ^PInt;
  THolder = record
    p: PInt;
  end;
var
  c: PNode;
  a: array[1..2] of PNode;
  r: THolder;
  pp: PPInt;
begin
  new(c);
  new(c^.next^.next);
  new(a[1]);
  new(r.p);
  new(pp^);
  dispose(pp^);
  dispose(r.p);
  dispose(a[1]);
  dispose(c^.next^.next);
  dispose(c)
end.
