// =============================================
// File: tests\pascalli\cases\compile\while_countdown\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

program WhileCountdown;
var n: integer;
begin
  n := 3;
  while n > 0 do
  begin
    writeln(n);
    n := n - 1
  end
end.
