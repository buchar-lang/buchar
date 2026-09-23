// =============================================
// File: tests\\pascalli\\cases\\compile\\value_parameter_array_independence\\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

program ValueParameterArrayIndependence;
type IntTriple = array[0..2] of integer;
function Wipe(values: IntTriple): integer;
begin
  values[0] := 0;
  values[1] := 0;
  Wipe := values[0] + values[1] + values[2]
end;
var original: IntTriple;
begin
  original[0] := 10;
  original[1] := 20;
  original[2] := 30;
  writeln(Wipe(original));
  writeln(original[0] + original[1] + original[2])
end.

