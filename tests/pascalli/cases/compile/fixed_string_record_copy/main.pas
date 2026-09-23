// =============================================
// File: tests\\pascalli\\cases\\compile\\fixed_string_record_copy\\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

program FixedStringRecordCopy;
type Person = record
  name: string[16];
  age: integer;
end;
var original, copyValue: Person;
begin
  original.name := 'Alice';
  original.age := 30;
  copyValue := original;
  copyValue.name := 'Bob';
  copyValue.age := 41;
  writeln(original.name);
  writeln(original.age);
  writeln(copyValue.name);
  writeln(copyValue.age)
end.

