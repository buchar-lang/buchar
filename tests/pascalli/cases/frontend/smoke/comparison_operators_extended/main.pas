// =============================================
// File: tests\\pascalli\\cases\\frontend\\smoke\\comparison_operators_extended\\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

program ComparisonOperatorsExtended;
var
  a, b: integer;
  result: boolean;
begin
  result := a = b;
  result := a <> b;
  result := a < b;
  result := a <= b;
  result := a > b;
  result := a >= b
end.

