// =============================================
// File: tests\pascalli\cases\compile\string_plus_append_in_place\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

// PASCALLI/STR-PLUS: `s := s + t` appends in place when nothing else holds the
// string, and leaves every other variable sharing its payload as it was. A
// string never assigned starts empty. Any other `+` builds a new string.
program StringPlusAppendInPlace;
var
  s, t, u, d, line: string;
  f: string[8];
  c: char;
  i: integer;

function Suffix(n: integer): string;
begin
  Suffix := Copy('?!', n, 1)
end;

procedure Grow(var x: string);
begin
  x := x + '>'
end;

procedure Show(const a: string);
begin
  d := d + '!';
  writeln(a, ' ', d)
end;

begin
  d := d + 'start';
  writeln(d);
  Show(d);

  s := 'abc';
  t := s;
  s := s + 'def';
  writeln(s, ' ', t);
  t := t + '!';
  writeln(s, ' ', t);

  u := s;
  Grow(s);
  writeln(s, ' ', u);

  c := Chr(120);
  line := '';
  for i := 1 to 5 do
    line := line + c;
  writeln(line, ' ', Length(line));

  s := s + s;
  writeln(s);

  t := t + Suffix(1);
  writeln(t);

  t := t + '-' + t;
  writeln(t);

  f := 'ab';
  f := f + 'cd';
  writeln(f)
end.
