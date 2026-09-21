// =============================================
// File: tests\pascalli\cases\frontend\errors\synerr_cut_array_assign\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

program CutArrayAssign;
var
  a: array[1..3] of integer;
begin
  a[1] := ;
  writeln(a[1])
end.
