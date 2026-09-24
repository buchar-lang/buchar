// =============================================
// File: tests\pascalli\cases\compile\ai032_boolean_bitwise_and_shifts\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation
program Guide;
var flag, left, right: boolean; bits: integer;
begin
// snippet-doc:begin example
flag := left and right;
flag := left or right;
flag := left xor right;
bits := bits shl 2;
bits := bits shr 1;
bits := bits << 2;
bits := bits >> 1
// snippet-doc:end example
end.
