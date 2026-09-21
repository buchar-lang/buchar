// =============================================
// File: tests\pascalli\cases\compile\arithmetic_chain_integer\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

program ArithmeticChainInteger;
var
  a, b, c: integer;
begin
  a := 1;
  b := 2 * 3 + 4;
  c := -a + b * 2;
  writeln(c)
end.
