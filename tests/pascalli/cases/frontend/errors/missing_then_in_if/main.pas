// =============================================
// File: tests\pascalli\cases\frontend\errors\missing_then_in_if\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

program IfNoThen;
var a: integer;
begin
  if a > 0 a := 1  // missing 'then'
end.