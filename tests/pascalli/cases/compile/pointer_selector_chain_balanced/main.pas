// =============================================
// File: tests\pascalli\cases\compile\pointer_selector_chain_balanced\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI/GRAMMAR-FIX-1: a pointer reached through a field, an element or
// another dereference is dereferenced in place, as a target, as a value and as
// a var argument. Before, `^` followed only the identifier, so `c^.next^.v`
// needed a temporary. Every node allocated is disposed.
program PointerSelectorChainBalanced;
type
  PNode = ^TNode;
  TNode = record
    v: integer;
    name: string;
    next: PNode;
  end;
  PInt = ^integer;
  PPInt = ^PInt;
  THolder = record
    p: PInt;
  end;
var
  head, m, t: PNode;
  a: array[1..2] of PInt;
  r: THolder;
  q1, q2, q3: PInt;
  pp: PPInt;

procedure Bump(var x: integer);
begin
  x := x + 10
end;

begin
  new(head);
  new(m);
  new(t);
  head^.v := 1;
  head^.next := m;
  head^.next^.v := 2;
  head^.next^.name := 'middle';
  head^.next^.next := t;
  head^.next^.next^.v := 3;
  head^.next^.next^.name := 'tail';
  head^.next^.next^.next := nil;
  writeln(head^.v, ' ', head^.next^.v, ' ', head^.next^.next^.v);
  writeln(head^.next^.name, ' ', head^.next^.next^.name);
  Bump(head^.next^.v);
  writeln(m^.v);
  head^.next^ := t^;
  writeln(m^.v, ' ', m^.name, ' ', m^.next = nil);
  new(q1);
  a[1] := q1;
  a[1]^ := 4;
  a[1]^ := a[1]^ + 1;
  writeln(a[1]^, ' ', q1^);
  new(q2);
  r.p := q2;
  r.p^ := 6;
  writeln(r.p^ * 2);
  new(q3);
  new(pp);
  pp^ := q3;
  pp^^ := 7;
  writeln(pp^^ + q3^);
  dispose(pp);
  dispose(q3);
  dispose(q2);
  dispose(q1);
  dispose(t);
  dispose(m);
  dispose(head)
end.
