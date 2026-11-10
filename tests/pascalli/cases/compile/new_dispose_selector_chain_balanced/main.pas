// =============================================
// File: tests\pascalli\cases\compile\new_dispose_selector_chain_balanced\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

// PASCALLI/GRAMMAR-FIX-3: `new` and `dispose` take any variable reference
// that holds a pointer - a field reached through a pointer, an element, a
// field of a record variable or of an element, and a pointer's pointee - not
// only a name. Before, `new(c^.next)` needed a temporary. Pointees that own a
// string, directly or through a record field, and an array pointee are
// allocated through a field too, so their initialization and release are
// covered; `dispose` of a nil field stays a no-op. Every node allocated is
// disposed.
program NewDisposeSelectorChainBalanced;
type
  PNode = ^TNode;
  TNode = record
    v: integer;
    name: string;
    next: PNode;
  end;
  PInt = ^integer;
  PPInt = ^PInt;
  PStr = ^string;
  PArr = ^TArr;
  TArr = array[1..3] of integer;
  THolder = record
    p: PInt;
    s: PStr;
    arr: PArr;
    node: PNode;
  end;
var
  c: PNode;
  a: array[1..2] of PNode;
  r: THolder;
  pp: PPInt;
  hs: array[1..2] of THolder;
  i: integer;
begin
  new(c);
  new(c^.next);
  new(c^.next^.next);
  c^.next^.next^.v := 3;
  c^.next^.next^.name := 'third';
  c^.next^.next^.next := nil;
  c^.next^.v := 2;
  c^.next^.name := 'second';
  writeln(c^.next^.v, ' ', c^.next^.next^.v, ' ', c^.next^.next^.name);
  new(a[1]);
  a[1]^.v := 10;
  new(a[1]^.next);
  a[1]^.next^.v := 11;
  a[1]^.next^.name := 'eleven';
  a[1]^.next^.next := nil;
  writeln(a[1]^.v + a[1]^.next^.v, ' ', a[1]^.next^.name);
  new(r.p);
  r.p^ := 7;
  new(r.s);
  r.s^ := 'held';
  new(r.arr);
  for i := 1 to 3 do
    r.arr^[i] := i * i;
  new(r.node);
  r.node^.name := 'record';
  writeln(r.p^, ' ', r.s^, ' ', r.arr^[1] + r.arr^[2] + r.arr^[3], ' ', r.node^.name);
  new(pp);
  new(pp^);
  pp^^ := 5;
  writeln(pp^^);
  new(hs[2].p);
  hs[2].p^ := 9;
  writeln(hs[2].p^);
  hs[1].p := nil;
  dispose(hs[1].p);
  dispose(hs[2].p);
  dispose(pp^);
  dispose(pp);
  dispose(r.node);
  dispose(r.arr);
  dispose(r.s);
  dispose(r.p);
  dispose(a[1]^.next);
  dispose(a[1]);
  dispose(c^.next^.next);
  dispose(c^.next);
  dispose(c)
end.
