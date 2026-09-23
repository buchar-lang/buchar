// =============================================
// File: tests\\pascalli\\cases\\frontend\\smoke\\parameter_modes\\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

program ParameterModes;
procedure Multiply(var value: integer; factor: integer);
begin
  value := value * factor
end;
var value: integer;
begin
  Multiply(value, 2)
end.

