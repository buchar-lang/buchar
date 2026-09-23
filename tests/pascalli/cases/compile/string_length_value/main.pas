// =============================================
// File: tests\\pascalli\\cases\\compile\\string_length_value\\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

program StringLengthValue;
var
  text: string;
  count: integer;
begin
  text := 'hello';
  count := Length(text);
  writeln(count)
end.

