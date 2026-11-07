// =============================================
// File: tests\pascalli\cases\compile\char_enum_arithmetic_error\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI/CHAR-LITERAL: a char and an enumeration value are no numbers, so
// `+`, `-`, `*`, `div` and `mod` refuse them; Ord, Chr, Succ and Pred convert.
// `char + char` is a string and stays legal.
program CharEnumArithmeticError;
type
  Color = (Red, Green, Blue);
var
  c, d: char;
  e: Color;
  n: integer;
begin
  c := 'a';
  d := 'b';
  e := Green;
  n := c + 1;
  n := d - c;
  n := c * 2;
  n := c div 2;
  n := c mod 3;
  n := e + 1;
  n := 1 + e;
  n := e - e;
  n := Ord(d) - Ord(c);
  c := Chr(Ord(c) + 1);
  e := Succ(e);
  writeln(n, c, d + c)
end.
