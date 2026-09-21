// =============================================
// File: tests\pascalli\cases\compile\divide_by_zero_runtime\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

program DivideByZeroRuntime;
var
  divisor: integer;
  value: integer;
begin
  divisor := 0;
  value := 17;
  writeln('before');
  writeln(value div divisor);
  writeln('unreachable')
end.
