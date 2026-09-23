// =============================================
// File: tests\\pascalli\\cases\\compile\\value_parameter_scalar_independence\\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

program ValueParameterScalarIndependence;
function Bump(value: integer): integer;
begin
  value := value + 100;
  Bump := value
end;
var original: integer;
begin
  original := 5;
  writeln(Bump(original));
  writeln(original)
end.

