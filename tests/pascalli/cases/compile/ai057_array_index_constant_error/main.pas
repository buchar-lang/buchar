// =============================================
// File: tests\pascalli\cases\compile\ai057_array_index_constant_error\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation
program Guide;
var a: array[1..3] of integer;
begin
// snippet-doc:begin example
a[0] := 1   (* error: array index 0 out of range [1, 4) *)
// snippet-doc:end example
end.
