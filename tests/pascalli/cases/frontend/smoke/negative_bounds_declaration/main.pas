// =============================================
// File: tests\pascalli\cases\frontend\smoke\negative_bounds_declaration\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation
// PASCALLI/ARRAY-BOUNDS: a negative bound of an array and of a subrange type.
program NegativeBoundsDeclaration;
type
  TTemp = -5..5;
var
  a: array[-2..2] of integer;
  t: TTemp;
begin
  a[-2] := 1;
  t := -5
end.
