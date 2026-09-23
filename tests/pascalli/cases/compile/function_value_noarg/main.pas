// =============================================
// File: tests\\pascalli\\cases\\compile\\function_value_noarg\\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

program FunctionValueNoarg;
function GetAnswer: real;
begin
  GetAnswer := 42.0
end;
var getter: function: real;
begin
  getter := GetAnswer;
  writeln(getter)
end.

