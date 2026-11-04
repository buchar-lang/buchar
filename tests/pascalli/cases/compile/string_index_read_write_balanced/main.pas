// =============================================
// File: tests\pascalli\cases\compile\string_index_read_write_balanced\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

// PASCALLI/STR-PLUS: `s[i]` is the `char` at 1-based position i of a string
// or string[N], read and written through a bounds check. A write copies a
// payload another variable shares, so only the written variable changes.
program StringIndexReadWriteBalanced;
var
  s, t: string;
  f: string[8];
  c: char;
  i: integer;
  k: 1..4;
  names: array[1..2] of string;

procedure Up(var x: string);
var j: integer;
begin
  for j := 1 to Length(x) do
    x[j] := Chr(Ord(x[j]) - 32)
end;

function FirstOf(const x: string): char;
begin
  FirstOf := x[1]
end;

function Shout(x: string): string;
begin
  x[1] := Chr(33);
  Shout := x
end;

function Built: string;
begin
  Built := 'abc';
  Built[2] := Chr(66)
end;

begin
  s := 'abcd';
  f := 'wxyz';
  c := s[2];
  writeln(c, ' ', Ord(c), ' ', f[3], ' ', s[Length(s)]);

  t := s;
  s[1] := Chr(65);
  writeln(s, ' ', t);
  f[1] := s[1];
  writeln(f);

  Up(t);
  writeln(t, ' ', s);
  writeln(FirstOf(t), ' ', Shout(s), ' ', s);

  names[1] := 'one';
  names[2] := names[1];
  names[2][1] := Chr(79);
  writeln(names[1], ' ', names[2], ' ', names[2][3]);

  k := 4;
  writeln(s[k]);
  for i := 1 to Length(s) do
    write(s[i] + s[i] + '.');
  writeln;
  writeln(Built)
end.
