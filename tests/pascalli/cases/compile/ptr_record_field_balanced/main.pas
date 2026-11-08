// =============================================
// File: tests\pascalli\cases\compile\ptr_record_field_balanced\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

// PASCALLI/LOWER-FIX-1: `p^.f` reads and writes a field of the pointee, in
// statement and expression position. Before, the parser accepted only `:=`
// and a subscript after `^`, so a field took a whole-record copy through
// `r := p^`. A string field is overwritten, read into a variable that outlives
// the overwrite, and shared through a second pointer; a nested field and a
// string element of an array field chain after the dereference.
program PtrRecordFieldBalanced;
type
  TInner = record
    x: integer;
    tag: string;
  end;
  TEntry = record
    name: string;
    count: integer;
    inner: TInner;
    names: array[1..2] of string;
  end;
  PEntry = ^TEntry;
var
  p, q: PEntry;
  r: TEntry;
  s: string;
begin
  new(p);
  p^.name := 'alpha';
  p^.count := 3;
  p^.inner.x := 10;
  p^.inner.tag := 'inner';
  p^.names[1] := 'n1';
  p^.names[2] := p^.name + '-' + p^.names[1];
  writeln(p^.name, ' ', p^.count + 1);
  writeln(p^.inner.x, ' ', p^.inner.tag);
  writeln(p^.names[2]);

  s := p^.name;
  p^.name := 'beta';
  writeln(s, ' ', p^.name);

  q := p;
  q^.name := q^.name + '!';
  writeln(p^.name);

  r := p^;
  p^.inner.tag := 'changed';
  writeln(r.name, ' ', r.inner.tag, ' ', p^.inner.tag);
  dispose(p)
end.
