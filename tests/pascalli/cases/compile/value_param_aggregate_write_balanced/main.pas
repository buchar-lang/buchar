// =============================================
// File: tests\pascalli\cases\compile\value_param_aggregate_write_balanced\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

// PASCALLI/ARC-FIX-2: a value parameter holding strings owns its own copy of
// them. Before, the callee borrowed the caller's strings: a write released the
// caller's string, nothing released the new one, and the caller released its
// freed string again. A string field, an element of an array field, a nested
// record's field, an element of an array parameter and a whole assignment are
// written, and a parameter only read stays balanced. A `const` record copies
// its strings in as a `const` string does, so the caller's record rewritten
// during the call frees nothing the parameter still reads.
program ValueParamAggregateWriteBalanced;
type
  TPair = array[1..2] of string;
  TInner = record
    s: string;
  end;
  TRec = record
    s: string;
    a: TPair;
    i: TInner;
    n: integer;
  end;
var
  r, q: TRec;
  p: TPair;
  k: integer;

procedure WriteField(b: TRec);
begin
  b.s := Concat(b.s, '+');
  b.s := Concat(b.s, '+');
  writeln('field ', b.s);
end;

procedure WriteArrayField(b: TRec);
begin
  b.a[1] := 'x';
  writeln('array field ', b.a[1], ' ', b.a[2]);
end;

procedure WriteNested(b: TRec);
begin
  b.i.s := Concat('in', 'ner');
  writeln('nested ', b.i.s);
end;

procedure WriteElement(b: TPair);
begin
  b[2] := Concat(b[2], '!');
  writeln('element ', b[1], ' ', b[2]);
end;

procedure WriteWhole(b: TRec);
begin
  b := q;
  writeln('whole ', b.s, ' ', b.a[2]);
end;

procedure ReadOnly(b: TRec);
begin
  writeln('read ', b.s, ' ', b.a[1], ' ', b.i.s);
end;

procedure ReadConst(const b: TRec);
begin
  writeln('const ', b.s, ' ', b.n);
end;

procedure ConstRewritten(const b: TRec);
begin
  q.s := Concat(q.s, '~');
  writeln('rewritten ', b.s, ' ', q.s);
end;

function Tagged(b: TRec): string;
begin
  b.s := Concat(b.s, '#');
  Tagged := b.s;
end;

begin
  r.s := Concat('ab', 'cd');
  r.a[1] := Concat('a', '1');
  r.a[2] := Concat('a', '2');
  r.i.s := Concat('i', 's');
  r.n := 7;
  q.s := Concat('q', 's');
  q.a[2] := Concat('q', '2');
  p[1] := Concat('p', '1');
  p[2] := Concat('p', '2');
  for k := 1 to 3 do
  begin
    WriteField(r);
    WriteArrayField(r);
    WriteNested(r);
    WriteElement(p);
    WriteWhole(r);
    ReadOnly(r);
    ReadConst(r);
    writeln('tagged ', Tagged(r));
    ConstRewritten(q);
  end;
  writeln('caller ', r.s, ' ', r.a[1], ' ', r.a[2], ' ', r.i.s, ' ', r.n);
  writeln('caller ', p[1], ' ', p[2], ' ', q.s);
end.
