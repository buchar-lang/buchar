// =============================================
// File: tests\pascalli\cases\frontend\smoke\if_else\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

program IfElse;
var a, b: integer;
begin
  a := 1; b := 2;
  if a > b then a := b else b := a
end.