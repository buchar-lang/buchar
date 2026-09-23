// =============================================
// File: tests\\pascalli\\cases\\compile\\value_parameter_array_read\\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

program ValueParameterArrayRead;
type IntTriple = array[0..2] of integer;
function SumThree(values: IntTriple): integer;
begin
  SumThree := values[0] + values[1] + values[2]
end;
var original: IntTriple;
begin
  original[0] := 7;
  original[1] := 8;
  original[2] := 9;
  writeln(SumThree(original));
  writeln(original[1])
end.

