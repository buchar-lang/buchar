// =============================================
// File: tests\pascalli\cases\compile\shift_negative_count_runtime\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

// BUCHAR/1-60: a negative shift count stops the program.
program ShiftNegativeCountRuntime;
var n: integer;
begin
  n := 0 - 1;
  writeln(1 shl n)
end.
