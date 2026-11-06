// =============================================
// File: tests\pascalli\cases\compile\record_inline_aggregate_fields_balanced\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

// PASCALLI/FIELD-INDEX: an array or a set held inside a record, an array or a
// pointee is laid out at its full size. Before, each took one 8-byte slot, so
// `v[2]` of an array field was the next field, a copy of the record stopped
// short, a set field failed IR verification and an array of sets or a set
// pointee crashed. A record holding strings is copied in when it is read out
// of an element or a field, and starts empty as a function result.
program RecordInlineAggregateFieldsBalanced;
type
  TBag = record
    k: integer;
    v: array[1..3] of integer;
    f: set of 0..130;
    tags: array[1..2] of string;
  end;
  TBags = array[1..2] of TBag;
  TFlags = set of 0..130;
var
  x, y: TBag;
  bags, copies: TBags;
  flags: array[1..2] of TFlags;
  fp: ^TFlags;
  w: array[1..3] of integer;
  t: array[1..2] of string;
  guard: integer;

procedure ShowBag(b: TBag);
begin
  writeln(b.k, ' ', b.v[1], b.v[2], b.v[3], ' ', 129 in b.f, ' ',
          b.tags[1], '/', b.tags[2])
end;

procedure Bump(var b: TBag);
begin
  b.v[3] := b.v[3] + 100;
  b.f := b.f + [5];
  b.tags[2] := 'bumped'
end;

function Make(n: integer): TBag;
var m: TBag;
begin
  m.k := n;
  m.v[1] := n;
  m.v[2] := n + 1;
  m.v[3] := n + 2;
  m.f := [129];
  m.tags[1] := 'made';
  m.tags[2] := 'fresh';
  Make := m
end;

begin
  guard := 77;
  x := Make(4);
  ShowBag(x);
  y := x;
  Bump(y);
  ShowBag(y);
  ShowBag(x);
  writeln(5 in y.f, ' ', 5 in x.f, ' ', guard);

  w[1] := 10;
  w[2] := 20;
  w[3] := 30;
  x.v := w;
  w := y.v;
  writeln(x.v[1] + x.v[2] + x.v[3], ' ', w[3], ' ', guard);

  bags[2] := y;
  copies := bags;
  y := copies[2];
  t := bags[2].tags;
  bags[2].tags[1] := 'changed';
  writeln(y.tags[1], ' ', t[1], ' ', copies[2].tags[2], ' ', bags[2].tags[1]);

  flags[1] := [130];
  flags[2] := flags[1] + [3];
  writeln(130 in flags[2], ' ', 3 in flags[1], ' ', guard);

  new(fp);
  fp^ := [7, 64];
  flags[1] := fp^;
  writeln(64 in fp^, ' ', 7 in flags[1], ' ', 8 in fp^);
  dispose(fp)
end.
