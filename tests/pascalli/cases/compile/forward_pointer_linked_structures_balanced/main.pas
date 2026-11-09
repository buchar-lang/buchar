// =============================================
// File: tests\pascalli\cases\compile\forward_pointer_linked_structures_balanced\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

// PASCALLI/LOWER-FIX-8: a pointer type names a type declared after it in the
// same section, through an alias (`PNode = ^TNode`) and inside the record it
// points at (`next: ^TCell`). Before, both were reported as used before their
// declaration, so no linked structure could be declared. Two records that
// point at each other, a pointer to itself, a routine's own section, and two
// records of one shape that each point at themselves are declared too; every
// node holding a string is disposed.
program ForwardPointerLinkedStructuresBalanced;
type
  PNode = ^TNode;
  TNode = record
    v: integer;
    name: string;
    next: PNode;
  end;
  TCell = record
    v: integer;
    next: ^TCell;
  end;
  PA = ^TA;
  PB = ^TB;
  TA = record v: integer; other: PB; end;
  TB = record w: integer; other: PA; end;
  PSelf = ^PSelf;
  PInt = ^TInt;
  TInt = integer;
  TTwinA = record v: integer; n: ^TTwinA; end;
  TTwinB = record v: integer; n: ^TTwinB; end;

var
  head, n: PNode;
  c, d: ^TCell;
  a: PA;
  b: PB;
  s: PSelf;
  i: PInt;
  twa: ^TTwinA;
  twb: ^TTwinB;
  k: integer;

function Sum(p: PNode): integer;
var
  total: integer;
begin
  total := 0;
  while p <> nil do
  begin
    total := total + p^.v;
    p := p^.next
  end;
  Sum := total
end;

procedure Local;
type
  PItem = ^TItem;
  TItem = record s: string; next: PItem; end;
var
  x, y: PItem;
begin
  new(x);
  new(y);
  x^.s := 'local';
  x^.next := y;
  y^.s := x^.s + '!';
  y^.next := nil;
  y := x^.next;
  writeln(x^.s, ' ', y^.s);
  dispose(y);
  dispose(x)
end;

begin
  head := nil;
  for k := 1 to 3 do
  begin
    new(n);
    n^.v := k;
    n^.name := 'node';
    n^.name := n^.name + '-' + 'x';
    n^.next := head;
    head := n
  end;
  n := head;
  while n <> nil do
  begin
    writeln(n^.name, ' ', n^.v);
    n := n^.next
  end;
  writeln('sum ', Sum(head));
  while head <> nil do
  begin
    n := head^.next;
    dispose(head);
    head := n
  end;

  new(c);
  new(d);
  c^.v := 3;
  c^.next := d;
  d^.v := 4;
  d^.next := nil;
  d := c^.next;
  writeln('cell ', c^.v + d^.v);
  dispose(d);
  dispose(c);

  new(a);
  new(b);
  a^.v := 1;
  b^.w := 2;
  a^.other := b;
  b^.other := a;
  a := b^.other;
  b := a^.other;
  writeln('mutual ', a^.v, ' ', b^.w);
  dispose(b);
  dispose(a);

  s := nil;
  if s = nil then writeln('self nil');
  new(i);
  i^ := 42;
  writeln('int ', i^);
  dispose(i);

  new(twb);
  twb^.v := 5;
  twb^.n := nil;
  twa := twb;
  writeln('twin ', twa^.v);
  dispose(twb);

  Local
end.
