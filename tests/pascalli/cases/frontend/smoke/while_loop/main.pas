// =============================================
// File: tests\pascalli\cases\frontend\smoke\while_loop\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

program WhileLoop;
var i, s: integer;
begin
  i := 0; s := 0;
  while i < 3 do s := s + i
end.