// =============================================
// File: tests\pascalli\cases\compile\char_literal_mismatch_error\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

// PASCALLI/CHAR-LITERAL: only a one-character literal is a char. A longer or
// empty literal stays a string where a char is expected, and a `var` char
// parameter still takes a variable. Ord, Succ and Pred refuse a non-ordinal
// and Chr a non-integer; a string used to reach lowering as its address.
program CharLiteralMismatchError;
var
  c: char;
  n: integer;

procedure Take(x: char);
begin
  writeln(x)
end;

procedure Bump(var x: char);
begin
  x := Succ(x)
end;

begin
  c := 'ab';
  c := '';
  Take('xy');
  Bump('x');
  if c = 'ab' then writeln(1);
  n := Ord('ab');
  c := Succ('');
  n := Ord(1.5);
  c := Chr('a');
  c := Chr(1.5)
end.
