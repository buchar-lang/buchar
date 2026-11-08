// =============================================
// File: tests\pascalli\cases\compile\narrow_integer_real_operators\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

// PASCALLI/SEM-FIX-6 (DG-SEM-FIX-6-A): a byte, a shortint, a word, a longword
// and an integer subrange are numbers beside a real, under `/`, under a sign
// and `not`, and under the bitwise operators; each was refused as an operator
// not defined for its type. A quotient of two integers is real: `i / j` was
// their integer quotient converted, and `writeln(7 / 2)` failed IR
// verification.
program NarrowIntegerRealOperators;
type
  TSmall = 1..20;
var
  b: byte;
  si: shortint;
  w: word;
  lw: longword;
  t: TSmall;
  r: real;
  i, j: integer;
begin
  b := 4; si := -3; w := 6; lw := 8; t := 5; r := 0.5; i := 7; j := 2;
  writeln(r + b, ' ', b - r, ' ', si * r, ' ', lw + r, ' ', t + r);
  writeln(b / 2, ' ', 2 / w, ' ', t / t, ' ', b / r, ' ', j / t, ' ', r / t, ' ', t / 2);
  writeln(i / j, ' ', 7 / 2, ' ', lw / 16, ' ', si / 2);
  r := i / j;
  writeln(r);
  writeln(b < r, ' ', r = t, ' ', si >= 1.5, ' ', t > r, ' ', r < lw, ' ', w <> 6.0);
  writeln(-b, ' ', -t, ' ', -t + 0.5, ' ', +w, ' ', -si, ' ', not b, ' ', not t);
  writeln(b and 3, ' ', w shl 1, ' ', t xor 1, ' ', b or t, ' ', lw shr 2, ' ', si and 7);
  writeln(sqr(t) / t, ' ', sqrt(t) < t, ' ', abs(si) * 0.5)
end.
