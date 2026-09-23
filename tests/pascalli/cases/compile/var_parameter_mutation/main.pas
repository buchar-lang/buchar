// =============================================
// File: tests\\pascalli\\cases\\compile\\var_parameter_mutation\\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

program VarParameterMutation;
procedure Multiply(var value: integer; factor: integer);
begin
  value := value * factor
end;
var value: integer;
begin
  value := 5;
  Multiply(value, 2);
  writeln(value)
end.

