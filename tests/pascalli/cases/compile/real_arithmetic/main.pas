// =============================================
// File: tests\pascalli\cases\compile\real_arithmetic\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

program RealArithmetic;
var x: real; y: real;
begin
  x := 1.5;
  y := 2.5;
  writeln(x + y);
  writeln(x * y);
  writeln(y - x);
  writeln(y / x)
end.
