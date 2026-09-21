// =============================================
// File: tests\pascalli\cases\frontend\smoke\expressions_basic\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

program ExprBasic;
var a, b, c: integer;
begin
  a := 1;
  b := 2 * 3 + 4;
  c := -a + b * 2;
  if c >= 0 then c := c else c := 0
end.