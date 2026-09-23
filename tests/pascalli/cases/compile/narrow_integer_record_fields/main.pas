// =============================================
// File: tests\\pascalli\\cases\\compile\\narrow_integer_record_fields\\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

program NarrowIntegerRecordFields;
type NarrowRecord = record
  first: shortint;
  second: shortint;
  wideValue: integer;
  unsignedValue: byte;
end;
var value: NarrowRecord;
begin
  value.first := 1;
  value.second := 2;
  value.wideValue := 3;
  value.unsignedValue := 4;
  writeln(value.first);
  writeln(value.second);
  writeln(value.wideValue);
  writeln(value.unsignedValue);
  value.first := 7;
  writeln(value.first);
  writeln(value.second)
end.

