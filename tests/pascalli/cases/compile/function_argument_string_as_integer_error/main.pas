// =============================================
// File: tests\\pascalli\\cases\\compile\\function_argument_string_as_integer_error\\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

program FunctionArgumentStringAsIntegerError;
function ExpectsInteger(value: integer): integer;
begin
  ExpectsInteger := value
end;
begin
  writeln(ExpectsInteger('hello'))
end.

