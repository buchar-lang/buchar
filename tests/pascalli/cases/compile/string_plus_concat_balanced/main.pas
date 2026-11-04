// =============================================
// File: tests\pascalli\cases\compile\string_plus_concat_balanced\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

// PASCALLI/STR-PLUS: `+` concatenates any two of string, string[N] and char
// into a new string, which the expression owns until something keeps it. A
// chain, an argument, an operand of `=`, a function result and a char pair
// are each released once.
program StringPlusConcatBalanced;
type
  TName = string[8];
var
  s, t: string;
  f: TName;
  g: string[3];
  c, d: char;
  i: integer;

function Wrap(const x: string): string;
begin
  Wrap := '[' + x + ']'
end;

function Tail: string;
begin
  Tail := '>'
end;

begin
  s := 'ab' + 'cd';
  writeln(s);
  writeln(s + '-' + s);

  c := Chr(120);
  d := Chr(121);
  t := c + d;
  writeln(t, ' ', Length(t));
  writeln(s + c, ' ', d + s, ' ', c + 'z' + d);

  f := 'pq';
  g := 'rs';
  writeln(f + g, ' ', f + s, ' ', s + g, ' ', g + c);
  f := g + d;
  writeln(f, ' ', Length(f));

  writeln(Wrap(s + f));
  writeln(Length(s + s));
  writeln(Concat(s + '1', '2' + s));
  writeln(Tail + s + Tail);

  if s + 'e' = 'abcde' then writeln('equal');
  if c + d <> 'xy' then writeln('wrong') else writeln('pair');

  t := '';
  for i := 1 to 3 do
    t := Wrap(t) + c;
  writeln(t)
end.
