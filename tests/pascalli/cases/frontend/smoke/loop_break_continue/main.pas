// =============================================
// File: tests\\pascalli\\cases\\frontend\\smoke\\loop_break_continue\\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

program LoopBreakContinue;
var i: integer;
begin
  while true do
  begin
    i := i + 1;
    if i = 3 then continue;
    if i = 6 then break
  end
end.

