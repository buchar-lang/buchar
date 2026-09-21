// =============================================
// File: tests\pascalli\cases\frontend\errors\for_uses_downto_keyword\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

program BadFor;
var i: integer;
begin
  for i := 3 downto 1 do i := i - 1;  // grammar expects 'down to'
end.