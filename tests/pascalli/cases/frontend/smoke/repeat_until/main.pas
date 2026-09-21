// =============================================
// File: tests\pascalli\cases\frontend\smoke\repeat_until\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

program RepeatUntil;
var i: integer;
begin
  i := 0;
  repeat
    i := i + 1
  until i >= 3
end.