// =============================================
// File: tests\\pascalli\\cases\\compile\\fixed_string_record_field\\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

program FixedStringRecordField;
type Person = record
  name: string[16];
  title: string[8];
  age: integer;
end;
var personValue: Person;
begin
  personValue.name := 'Alice';
  personValue.title := 'none';
  personValue.age := 30;
  writeln(personValue.name);
  writeln(personValue.title);
  writeln(personValue.age);
  personValue.name := 'Bob';
  writeln(personValue.name)
end.

