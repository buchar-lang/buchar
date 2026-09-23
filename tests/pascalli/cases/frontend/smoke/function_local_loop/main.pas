// =============================================
// File: tests\\pascalli\\cases\\frontend\\smoke\\function_local_loop\\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

program FunctionLocalLoop;
function SumTo(limit: integer): integer;
var
  index, total: integer;
begin
  total := 0;
  for index := 1 to limit do total := total + index;
  SumTo := total
end;
begin
  writeln(SumTo(5))
end.

