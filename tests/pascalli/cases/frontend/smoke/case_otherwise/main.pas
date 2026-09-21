// =============================================
// File: tests\pascalli\cases\frontend\smoke\case_otherwise\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

program CaseOtherwise;
var x, y: integer;
begin
  x := 2;
  case x of
    1, 3: y := 10;
    2:    y := 20;
  otherwise
    y := 0
  end
end.