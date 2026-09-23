// =============================================
// File: tests\\pascalli\\cases\\compile\\value_parameter_string_independence\\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

program ValueParameterStringIndependence;
function Clobber(value: string): string;
begin
  value := 'changed';
  Clobber := value
end;
var original: string;
begin
  original := 'alice';
  writeln(Clobber(original));
  writeln(original)
end.

