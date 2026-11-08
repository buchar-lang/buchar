// =============================================
// File: tests\pascalli\cases\compile\ptr_string_record_new_dispose_balanced\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

// PASCALLI/ARC-FIX-1: `new` of a pointer to a record holding strings, and to
// an array of such records, starts every string field null and `dispose`
// releases each one. Before, the array of records crashed on its first field
// write, and a record assigned whole through `p^ := r` leaked what it copied.
program PtrStringRecordNewDisposeBalanced;
type
  TEntry = record
    name: string;
    n: integer;
    tags: array[1..2] of string;
  end;
  TEntries = array[1..2] of TEntry;
var
  p: ^TEntry;
  c: ^TEntries;
  r, back: TEntry;
begin
  r.name := 'first';
  r.n := 1;
  r.tags[2] := 'tag';
  new(p);
  p^ := r;
  r.name := r.name + '?';
  back := p^;
  writeln(back.name, ' ', back.n, ' ', back.tags[2], ' ', r.name);
  dispose(p);

  new(c);
  c^[2].name := 'cell';
  c^[2].tags[1] := c^[2].name + '-x';
  c^[1].n := 7;
  writeln(c^[2].name, ' ', c^[2].tags[1], ' ', c^[1].n, ' [', c^[1].name, ']');
  dispose(c)
end.
