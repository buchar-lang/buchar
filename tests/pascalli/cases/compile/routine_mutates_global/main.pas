// =============================================
// File: tests\\pascalli\\cases\\compile\\routine_mutates_global\\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

program RoutineMutatesGlobal;
var counter: integer;
function Bump: integer;
begin
  counter := counter + 1;
  Bump := counter
end;
begin
  counter := 0;
  writeln(Bump);
  writeln(Bump);
  writeln(counter)
end.

