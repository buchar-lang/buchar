// =============================================
// File: tests\pascalli\cases\compile\ai056_array_index_out_of_range\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation
program Guide;
var a: array[1..3] of integer; i: integer;
begin
  i := 4;
// snippet-doc:begin example
a[i] := 0;   (* runtime error: array index 4 out of range [1, 4) *)
// snippet-doc:end example
end.
