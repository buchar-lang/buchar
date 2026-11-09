// =============================================
// File: tests\pascalli\cases\frontend\smoke\pointer_selector_chain\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation
// PASCALLI/GRAMMAR-FIX-1: a dereference after a field, an element and another
// dereference, assigned and read. Before, `^` followed only the identifier.
program PointerSelectorChain;
type
  PNode = ^TNode;
  TNode = record
    v: integer;
    next: PNode;
  end;
  PInt = ^integer;
  PPInt = ^PInt;
var
  c: PNode;
  a: array[1..2] of PInt;
  pp: PPInt;
  n: integer;
begin
  c^.next^.v := 2;
  c^.next^ := c^;
  c^.next^.next^.v := 3;
  a[1]^ := 4;
  pp^^ := 5;
  n := c^.next^.v + a[1]^ + pp^^
end.
