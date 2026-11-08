// =============================================
// File: tests\pascalli\cases\compile\char_enum_operator_error\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

// PASCALLI/SEM-FIX-6 (DG-SEM-FIX-6-A): the ordinal typing rows that make a
// byte, a word and a subrange numbers under `/`, a sign, `not` and the bitwise
// operators, and beside a real, admit a char and an enumeration value with
// them. Neither is a number, so each use below is refused; `Ord` and `Chr` are
// the conversions.
program CharEnumOperatorError;
type
  TColor = (Red, Green);
var
  c: char;
  e: TColor;
  r: real;
  i: integer;
  ok: boolean;
begin
  c := 'a'; e := Red; r := 0.5;
  r := c / 2;
  r := 2 / e;
  i := c and 1;
  i := e or 1;
  i := c xor 1;
  i := e shl 1;
  i := c shr 1;
  r := c + r;
  r := r * e;
  ok := c < r;
  ok := r = e;
  i := -c;
  i := +e;
  i := not c;
  i := not e
end.
