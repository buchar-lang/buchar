// =============================================
// File: tests\pascalli\cases\compile\fixed_string_basic\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

program FixedStringBasic;
const MaxShort = 8;
var
  short: string[MaxShort];
  wide: string[16];
  heap: string;
begin
  short := 'hello';
  heap := short;
  wide := heap;
  writeln(short);
  writeln(wide);
  writeln(length(short));
  writeln(concat(short, '!'));
  writeln(copy(wide, 2, 3));
  writeln(pos('ell', short));
  insert('X', wide, 2);
  delete(wide, 3, 2);
  writeln(wide);
  writeln(short = heap);
  writeln(short <> 'other')
end.
