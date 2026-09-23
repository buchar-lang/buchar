// =============================================
// File: tests\\pascalli\\cases\\compile\\pointer_read_and_write\\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

program PointerReadAndWrite;
var
  value, copyValue: integer;
  hook: ^integer;
begin
  value := 8;
  hook := @value;
  copyValue := hook^;
  writeln(hook^);
  writeln(copyValue);
  hook^ := hook^ + 4;
  writeln(value)
end.

