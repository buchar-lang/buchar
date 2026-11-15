// =============================================
// File: tests\pascalli\cases\compile\boolean_and_or_short_circuit\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

// BUCHAR/1-96, DG-1-96-A. Boolean `and` and `or` evaluate the right operand
// only when the left one leaves the answer open, as Free Pascal does by
// default. Integer `and` and `or` stay bitwise and evaluate both operands.
program BooleanAndOrShortCircuit;
var
  i, n: integer;
  b: boolean;

function Check(tag: integer; v: boolean): boolean;
begin
  writeln(tag);
  Check := v
end;

function Bits(tag: integer; v: integer): integer;
begin
  writeln(tag);
  Bits := v
end;

begin
  b := Check(1, false) and Check(2, true);
  writeln(b);
  b := Check(3, true) and Check(4, false);
  writeln(b);
  b := Check(5, true) or Check(6, true);
  writeln(b);
  b := Check(7, false) or Check(8, false);
  writeln(b);
  n := 3;
  i := 0;
  while (i < n) and Check(10 + i, true) do
    i := i + 1;
  writeln(i);
  if (n > 5) and Check(20, true) then
    writeln(21);
  writeln(Bits(30, 6) and Bits(31, 3));
  writeln(Bits(32, 0) or Bits(33, 5))
end.
