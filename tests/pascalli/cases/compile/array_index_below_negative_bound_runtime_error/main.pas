// =============================================
// File: tests\pascalli\cases\compile\array_index_below_negative_bound_runtime_error\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation
// PASCALLI/ARRAY-BOUNDS: a negative low bound is declared and checked like any
// other.
program ArrayIndexBelowNegativeBound;
var
  a: array[-2..2] of integer;
  i: integer;
begin
  i := -3;
  writeln(a[i])
end.
