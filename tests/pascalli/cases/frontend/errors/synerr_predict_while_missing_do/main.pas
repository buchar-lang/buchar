// =============================================
// File: tests\pascalli\cases\frontend\errors\synerr_predict_while_missing_do\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

program PredictWhileMissingDo;
var
  x: integer;
begin
  x := 3;
  while x > 0
    x := x - 1
end.
