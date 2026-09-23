// =============================================
// File: tests\\pascalli\\cases\\compile\\if_sets_result\\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

program IfSetsResult;
var x, result: integer;
begin
  x := 7;
  result := 0;
  if x > 5 then result := 1;
  writeln(result)
end.

