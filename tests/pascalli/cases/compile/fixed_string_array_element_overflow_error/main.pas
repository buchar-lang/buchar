// =============================================
// File: tests\\pascalli\\cases\\compile\\fixed_string_array_element_overflow_error\\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

program FixedStringArrayElementOverflowError;
var names: array[0..1] of string[3];
begin
  names[0] := 'four';
  names[1] := 'ok'
end.

