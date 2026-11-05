// =============================================
// File: tests\pascalli\cases\compile\array_index_constant_out_of_range_error\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation
// PASCALLI/ARRAY-BOUNDS: an index semantics knows - a literal, a named
// constant, a constant expression - is refused outside the declared bounds.
program ArrayIndexConstantOutOfRange;
const
  Z = 0;
var
  a: array[1..3] of integer;
begin
  a[4] := 1;
  writeln(a[Z]);
  writeln(a[2 + 2])
end.
