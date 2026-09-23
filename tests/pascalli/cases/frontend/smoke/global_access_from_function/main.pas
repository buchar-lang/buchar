// =============================================
// File: tests\\pascalli\\cases\\frontend\\smoke\\global_access_from_function\\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

program GlobalAccessFromFunction;
const factor = 3;
var calls: integer;
function Scale(value: integer): integer;
begin
  calls := calls + 1;
  Scale := value * factor
end;
begin
  writeln(Scale(7))
end.

