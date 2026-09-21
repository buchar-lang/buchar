// =============================================
// File: tests\pascalli\cases\compile\enum_arith\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

program EnumArith;
type
  Dir = (North, East, South, West);
begin
  writeln(ord(South) + ord(East))
end.
