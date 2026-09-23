// =============================================
// File: tests\\pascalli\\cases\\compile\\fixed_string_nonconstant_capacity_error\\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

program FixedStringNonconstantCapacityError;
var capacity: integer;
type InvalidName = string[capacity];
begin
  capacity := 16
end.

