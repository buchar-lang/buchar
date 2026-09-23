// =============================================
// File: tests\\pascalli\\cases\\compile\\arithmetic_four_results\\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

program ArithmeticFourResults;
var a, b, sum, difference, productValue, quotient: integer;
begin
  a := 10;
  b := 3;
  sum := a + b;
  difference := a - b;
  productValue := a * b;
  quotient := a div b;
  writeln(sum);
  writeln(difference);
  writeln(productValue);
  writeln(quotient)
end.

