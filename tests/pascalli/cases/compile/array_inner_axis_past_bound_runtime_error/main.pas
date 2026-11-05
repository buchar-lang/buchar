// =============================================
// File: tests\pascalli\cases\compile\array_inner_axis_past_bound_runtime_error\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation
// PASCALLI/ARRAY-BOUNDS: each axis is checked against its own bounds. `m[1][5]`
// lands inside the twelve-element buffer, in row 2, and is still out of range.
program ArrayInnerAxisPastBound;
var
  m: array[1..3] of array[1..4] of integer;
  j: integer;
begin
  j := 5;
  m[1][j] := 9;
  writeln(m[2][1])
end.
