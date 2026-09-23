// =============================================
// File: tests\\pascalli\\cases\\frontend\\smoke\\function_value_type\\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

program FunctionValueType;
type FloatFunction = function(value: real): real;
function Identity(value: real): real;
begin
  Identity := value
end;
var selected: FloatFunction;
begin
  selected := Identity;
  writeln(selected(1.0))
end.

