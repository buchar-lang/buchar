// =============================================
// File: tests\pascalli\cases\compile\string_insert_delete_unique\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

// BUCHAR/1-57: assignment shares a string's payload, so Insert and Delete copy
// a shared string before writing it and leave every other variable as it was.
program StringInsertDeleteUnique;
var
  s, t, p, q, only: string;
  a: array[1..2] of string;

procedure Bump(var x: string);
begin
  Insert('<', x, 1);
end;

begin
  s := 'abc';
  t := s;
  Insert('!', s, 1);
  writeln(s, ' ', t);
  Delete(s, 1, 2);
  writeln(s, ' ', t);

  p := 'pq';
  q := p;
  Bump(p);
  writeln(p, ' ', q);

  a[1] := t;
  a[2] := t;
  Delete(t, 1, 1);
  writeln(t, ' ', a[1], ' ', a[2]);

  only := 'solo';
  Insert('+', only, 5);
  Delete(only, 1, 1);
  writeln(only);
end.
