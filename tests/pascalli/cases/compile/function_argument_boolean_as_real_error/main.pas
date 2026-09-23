// =============================================
// File: tests\\pascalli\\cases\\compile\\function_argument_boolean_as_real_error\\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

program FunctionArgumentBooleanAsRealError;
function ExpectsReal(value: real): real;
begin
  ExpectsReal := value
end;
begin
  writeln(ExpectsReal(true))
end.

