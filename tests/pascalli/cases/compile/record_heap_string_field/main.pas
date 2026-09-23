// =============================================
// File: tests\pascalli\cases\compile\record_heap_string_field\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

program RecordHeapStringField;
type Entry = record
  text: string;
end;
var original, copyValue: Entry;
begin
  writeln(Length(original.text));
  Insert('seed', original.text, 1);
  copyValue := original;
  original.text := Concat(original.text, '-changed');
  writeln(original.text);
  writeln(copyValue.text)
end.
