// =============================================
// File: tests\\pascalli\\cases\\compile\\fixed_string_record_field_overflow_error\\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

program FixedStringRecordFieldOverflowError;
type Entry = record
  name: string[3];
end;
var entryValue: Entry;
begin
  entryValue.name := 'four'
end.

