// =============================================
// File: tests\\pascalli\\cases\\compile\\function_return_scalar_values\\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

program FunctionReturnScalarValues;
function GetInt: integer;
begin
  GetInt := 99
end;
function GetReal: real;
begin
  GetReal := 2.71
end;
function GetBool: boolean;
begin
  GetBool := true
end;
function GetString: string;
begin
  GetString := 'ok'
end;
begin
  writeln(GetInt);
  writeln(GetReal);
  writeln(GetBool);
  writeln(GetString)
end.

