// =============================================
// File: tests\\pascalli\\cases\\compile\\function_double_integer\\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

program FunctionDoubleInteger;
function DoubleValue(n: integer): integer;
begin
  DoubleValue := n * 2
end;
var result: integer;
begin
  result := DoubleValue(21);
  writeln(result)
end.

