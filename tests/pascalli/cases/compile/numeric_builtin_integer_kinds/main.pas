// =============================================
// File: tests\pascalli\cases\compile\numeric_builtin_integer_kinds\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

// PASCALLI/SEM-FIX-6: Abs, Sqr, Trunc, Round and Sqrt take every integer kind,
// a subrange and real. Trunc, Round and Sqrt of a subrange failed IR
// verification, because lowering converted only the integer family to real
// and not a subrange of it. A parameterless function variable named alone is
// its call, so it is an argument of its result's type.
program NumericBuiltinIntegerKinds;
type
  TSmall = 1..20;
  TNoArg = function: real;
var
  i: integer;
  b: byte;
  si: shortint;
  w: word;
  lw: longword;
  t: TSmall;
  r: real;
  g: TNoArg;

function Quarter: real;
begin
  Quarter := 6.25
end;

begin
  i := -7; b := 9; si := -5; w := 300; lw := 70000; t := 16; r := -2.7;
  g := Quarter;
  writeln(abs(i), ' ', abs(b), ' ', abs(si), ' ', abs(w), ' ', abs(lw), ' ', abs(t), ' ', abs(r));
  writeln(sqr(i), ' ', sqr(b), ' ', sqr(si), ' ', sqr(w), ' ', sqr(lw), ' ', sqr(t), ' ', sqr(r));
  writeln(trunc(i), ' ', trunc(b), ' ', trunc(si), ' ', trunc(w), ' ', trunc(lw), ' ', trunc(t), ' ', trunc(r));
  writeln(round(i), ' ', round(b), ' ', round(si), ' ', round(w), ' ', round(lw), ' ', round(t), ' ', round(r));
  writeln(sqrt(b), ' ', sqrt(w), ' ', sqrt(lw), ' ', sqrt(t), ' ', sqrt(g));
  i := trunc(t) + round(t);
  i := i + abs(t) + sqr(t);
  r := sqrt(t) + sqrt(lw);
  writeln(i, ' ', r)
end.
