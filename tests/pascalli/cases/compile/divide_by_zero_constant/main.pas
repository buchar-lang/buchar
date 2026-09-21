// =============================================
// File: tests\pascalli\cases\compile\divide_by_zero_constant\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

program DivideByZeroConstant;
const
  Nothing = 0;
var
  value: integer;
begin
  value := 17;
  writeln(value div 0);
  writeln(value mod 0);
  writeln(value div Nothing)
end.
