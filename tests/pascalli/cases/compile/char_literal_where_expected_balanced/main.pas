// =============================================
// File: tests\pascalli\cases\compile\char_literal_where_expected_balanced\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

// PASCALLI/CHAR-LITERAL: a one-character literal is the `char` it spells
// wherever a char or an ordinal is expected - an assignment, a value or const
// parameter, a comparison, Ord/Succ/Pred, a case label, a `for` bound and a set
// element - and a string everywhere else.
program CharLiteralWhereExpectedBalanced;
type
  Cell = record
    mark: char;
    name: string;
  end;
var
  c: char;
  s: string;
  f: string[4];
  box: Cell;
  row: array[1..3] of char;
  letters: set of char;
  i: integer;

procedure Show(x: char; const y: char);
begin
  writeln(x, y)
end;

function Grade(n: integer): char;
begin
  if n > 50 then Grade := 'A' else Grade := 'F'
end;

function Kind(x: char): string;
begin
  case x of
    'a', 'e', 'i', 'o', 'u': Kind := 'vowel';
    '0': Kind := 'zero';
  otherwise
    Kind := 'other'
  end
end;

begin
  c := 'q';
  s := 'abc';
  s[2] := 'X';
  f := 'wxyz';
  f[4] := '!';
  box.mark := '*';
  box.name := 'n';
  row[1] := 'r';
  row[2] := Succ('r');
  row[3] := Pred('r');
  writeln(c, ' ', s, ' ', f, ' ', box.mark, box.name, ' ', row[1], row[2], row[3]);

  Show('k', 'm');
  writeln(Grade(70), Grade(10));
  writeln(Ord('a'), ' ', Ord(Succ('y')));

  if c = 'q' then writeln('eq');
  if 'q' = c then writeln('eq reversed');
  if s[1] <> 'b' then writeln('ne');
  if (c > 'a') and (c <= 'z') then writeln('lower');

  writeln(Kind('e'), ' ', Kind('0'), ' ', Kind('z'));

  for c := 'a' to 'e' do write(c);
  writeln;
  for c := 'c' down to 'a' do write(c);
  writeln;

  letters := ['a'..'f', 'x', 'z'];
  writeln('c' in letters, ' ', 'y' in letters, ' ', s[1] in ['a'..'c']);
  i := 0;
  for c := 'a' to 'z' do
    if c in letters then i := i + 1;
  writeln(i);

  c := 'z';
  s := 'x';
  s := s + 'y' + c;
  Insert('!', s, 1);
  writeln(s, ' ', Length('q'), ' ', Pos('y', s), ' ', s = '!xyz', ' ', 'p' + 'q')
end.
