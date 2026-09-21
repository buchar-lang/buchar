// =============================================
// File: tests\pascalli\cases\frontend\errors\case_uses_else_instead_of_otherwise\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

program CaseElse;
var x, y: integer;
begin
  x := 2;
  case x of
    1: y := 10
  else
    y := 0
  end
end.