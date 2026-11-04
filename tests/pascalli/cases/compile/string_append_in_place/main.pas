// =============================================
// File: tests\pascalli\cases\compile\string_append_in_place\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

// BUCLE/STR-APPEND-1: `s := Concat(s, t)` appends in place when nothing else
// holds the string, and leaves every other variable sharing its payload as it
// was. Any other Concat builds a new string.
program StringAppendInPlace;
var
  s, t, u, d, line: string;
  f: string[8];
  i: integer;

function Suffix(n: integer): string;
begin
  Suffix := Copy('?!', n, 1)
end;

procedure Grow(var x: string);
begin
  x := Concat(x, '>')
end;

procedure Show(const a: string);
begin
  d := Concat(d, '!');
  writeln(a, ' ', d)
end;

begin
  d := Concat(d, 'start');
  writeln(d);
  Show(d);

  s := 'abc';
  t := s;
  s := Concat(s, 'def');
  writeln(s, ' ', t);
  t := Concat(t, '!');
  writeln(s, ' ', t);

  u := s;
  Grow(s);
  writeln(s, ' ', u);

  line := '';
  for i := 1 to 5 do
    line := Concat(line, 'x');
  writeln(line, ' ', Length(line));

  s := Concat(s, s);
  writeln(s);

  t := Concat(t, Suffix(1));
  writeln(t);

  t := Concat(Concat(t, '-'), t);
  writeln(t);

  f := 'ab';
  f := Concat(f, 'cd');
  writeln(f)
end.
