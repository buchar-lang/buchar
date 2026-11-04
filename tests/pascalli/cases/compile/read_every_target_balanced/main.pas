// =============================================
// File: tests\pascalli\cases\compile\read_every_target_balanced\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

// PASCALLI/STR-PLUS: Read stores into every variable reference - a narrow
// integer, a subrange, a record field, a pointer's target, an array element, a
// string byte, a value or var parameter - where it used to store into a plain
// variable of four type names and skip the rest without consuming input. A
// char is the next character exactly, so the first one after a number is the
// line end.
program ReadEveryTargetBalanced;
type
  TRec = record
    x: integer;
    name: string;
  end;
var
  n: integer;
  b: byte;
  w: word;
  k: 1..9;
  r: TRec;
  p: ^integer;
  a: array[1..2] of integer;
  ca: array[1..2] of char;
  c, d: char;
  x: real;
  s, t, u: string;
  f: string[8];
  names: array[1..2] of string;

procedure Fill(v: integer; var target: integer);
begin
  Read(v, target);
  writeln(v, ' ', target)
end;

begin
  New(p);
  Read(n, b, w, k, r.x, p^, a[2], x);
  writeln(n, ' ', b, ' ', w, ' ', k, ' ', r.x, ' ', p^, ' ', a[2], ' ', Round(x * 10));
  ReadLn(c, d);
  writeln(Ord(c), ' ', d);
  ReadLn(s);
  ReadLn(names[2]);
  ReadLn(r.name);
  writeln(s, '|', names[2], '|', r.name);
  t := 'abc';
  u := t;
  Read(t[2], ca[1]);
  ReadLn;
  writeln(t, ' ', u, ' ', ca[1]);
  ReadLn(f);
  writeln(f, ' ', Length(f));
  Fill(0, n);
  writeln(n);
  Dispose(p)
end.
