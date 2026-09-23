// =============================================
// File: tests\\pascalli\\cases\\frontend\\smoke\\numeric_builtins\\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

program NumericBuiltins;
var
  integerValue: integer;
  realValue: real;
begin
  integerValue := Abs(-5);
  realValue := Sqrt(9.0);
  integerValue := Round(3.7);
  integerValue := Trunc(3.7)
end.
