// =============================================
// File: tests\pascalli\cases\compile\subrange_array_bounds_unchanged\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

program SubrangeArrayBounds;
var
  a: array [1..5] of integer;
begin
  a[1] := 10;
  a[3] := 20;
  writeln(a[1]);
  writeln(a[3])
end.
