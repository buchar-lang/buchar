// =============================================
// File: tests\pascalli\cases\compile\default_heap_string_local\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

program DefaultHeapStringLocal;
var value: string;
begin
  writeln(Length(value));
  writeln(value = '');
  writeln(Pos('', value));
  writeln(Copy(value, 1, 3));
  Delete(value, 1, 1);
  Insert('x', value, 1);
  writeln(value)
end.
