// =============================================
// File: tests\pascalli\cases\compile\ai053_shift_runtime_negative_count\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

program Guide;
var n: integer;
begin
  n := 0 - 1;
// snippet-doc:begin example
writeln(1 shl n)         (* runtime error: 'shl' shift count is negative *)
// snippet-doc:end example
end.
