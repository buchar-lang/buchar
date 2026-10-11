// =============================================
// File: tests\pascalli\cases\compile\shift_count_semantics\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

// BUCHAR/1-60: `shr` stays logical in PASCALLI, a count of 64 or more
// saturates to 0, and the bitwise words keep their meaning.
program ShiftCountSemantics;
var a, n, m: integer;
begin
  a := -8;
  n := 64;
  m := 70;
  writeln(a shr 1);
  writeln(a >> 2);
  writeln(1 shl 63);
  writeln(1 shl n);
  writeln(-1 shr m);
  writeln(5 shl 2, ' ', 20 shr 2);
  writeln(1 shl 64, ' ', 1 shr 64);
  writeln(12 and 10, ' ', 12 or 10, ' ', 12 xor 10, ' ', not 12)
end.
