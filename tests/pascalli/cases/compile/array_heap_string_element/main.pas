// =============================================
// File: tests\pascalli\cases\compile\array_heap_string_element\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

program ArrayHeapStringElement;
var values: array[1..2] of string;
begin
  writeln(Length(values[1]));
  Insert('array', values[1], 1);
  writeln(values[1]);
  writeln(values[2] = '')
end.
