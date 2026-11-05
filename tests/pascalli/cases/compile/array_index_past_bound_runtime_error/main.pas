// =============================================
// File: tests\pascalli\cases\compile\array_index_past_bound_runtime_error\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation
// PASCALLI/ARRAY-BOUNDS: an index past the declared high bound traps. It used
// to write past the array and exit 0.
program ArrayIndexPastBound;
var
  a: array[1..3] of integer;
  i: integer;
begin
  a[3] := 30;
  writeln(a[3]);
  i := 7;
  a[i] := 5;
  writeln('unreachable')
end.
