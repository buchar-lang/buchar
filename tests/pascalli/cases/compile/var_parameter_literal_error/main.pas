// =============================================
// File: tests\\pascalli\\cases\\compile\\var_parameter_literal_error\\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

program VarParameterLiteralError;
procedure DoubleValue(var value: integer);
begin
  value := value * 2
end;
begin
  DoubleValue(5)
end.

