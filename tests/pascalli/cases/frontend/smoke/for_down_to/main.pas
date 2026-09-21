// =============================================
// File: tests\pascalli\cases\frontend\smoke\for_down_to\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

program ForDownTo;
var i, s: integer;
begin
  s := 0;
  for i := 3 down to 1 do s := s + i
end.