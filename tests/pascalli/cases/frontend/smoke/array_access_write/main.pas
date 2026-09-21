// =============================================
// File: tests\pascalli\cases\frontend\smoke\array_access_write\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

program ArrayWrite;
var
  a: array[1..5] of integer;
begin
  a[2] := 42
end.
