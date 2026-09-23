// =============================================
// File: tests\\pascalli\\cases\\compile\\function_value_argument\\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

program FunctionValueArgument;
function Triple(value: real): real;
begin
  Triple := value * 3.0
end;
function Apply(fn: function(value: real): real; value: real): real;
begin
  Apply := fn(value)
end;
var selected: function(value: real): real;
begin
  selected := Triple;
  writeln(Apply(selected, 4.0))
end.

