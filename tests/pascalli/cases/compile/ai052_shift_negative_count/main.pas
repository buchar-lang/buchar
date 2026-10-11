// =============================================
// File: tests\pascalli\cases\compile\ai052_shift_negative_count\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

program Guide;
begin
// snippet-doc:begin example
writeln(1 shl -1)        (* error: negative shift count: the count of 'shl' is -1 *)
// snippet-doc:end example
end.
