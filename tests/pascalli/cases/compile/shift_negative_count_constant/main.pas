// =============================================
// File: tests\pascalli\cases\compile\shift_negative_count_constant\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

// BUCHAR/1-60: a negative shift count the source states is refused.
program ShiftNegativeCountConstant;
begin
  writeln(8 shr -1)
end.
