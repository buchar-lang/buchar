// =============================================
// File: tests\\pascalli\\cases\\compile\\break_continue_sequence\\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

program BreakContinueSequence;
var i: integer;
begin
  i := 0;
  while true do
  begin
    i := i + 1;
    if i = 3 then continue;
    if i = 6 then break;
    writeln(i)
  end
end.

