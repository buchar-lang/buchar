// =============================================
// File: tests\pascalli\cases\frontend\smoke\labels_and_goto\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

program Labels;
label L1;
var a: integer;
begin
  a := 0;
  L1: a := a + 1;
  if a < 1 then goto L1
end.