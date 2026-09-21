// =============================================
// File: tests\pascalli\cases\compile\goto_loop\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

program GotoLoop;
var n: integer;
begin
  n := 3;
  again: if n > 0 then
  begin
    writeln(n);
    n := n - 1;
    goto again
  end
end.
