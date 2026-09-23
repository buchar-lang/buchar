// =============================================
// File: tests\\pascalli\\cases\\compile\\var_parameter_array_writethrough\\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

program VarParameterArrayWritethrough;
type IntTriple = array[0..2] of integer;
procedure SetFirst(var values: IntTriple);
begin
  values[0] := 42
end;
var original: IntTriple;
begin
  original[0] := 7;
  original[1] := 8;
  original[2] := 9;
  SetFirst(original);
  writeln(original[0]);
  writeln(original[1])
end.

