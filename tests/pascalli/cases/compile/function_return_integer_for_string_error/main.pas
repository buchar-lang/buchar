// =============================================
// File: tests\\pascalli\\cases\\compile\\function_return_integer_for_string_error\\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

program FunctionReturnIntegerForStringError;
function InvalidResult: string;
begin
  InvalidResult := 42
end;
begin
  writeln(InvalidResult)
end.

