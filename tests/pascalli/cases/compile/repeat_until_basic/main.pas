// =============================================
// File: tests\pascalli\cases\compile\repeat_until_basic\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

program RepeatUntilBasic;
var n: integer;
begin
  n := 1;
  repeat
    writeln(n);
    n := n + 1
  until n > 3
end.
