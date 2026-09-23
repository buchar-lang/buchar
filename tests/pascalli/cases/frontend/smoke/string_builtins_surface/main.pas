// =============================================
// File: tests\\pascalli\\cases\\frontend\\smoke\\string_builtins_surface\\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

program StringBuiltinsSurface;
var
  text, joined, clipped: string;
  count: integer;
begin
  count := Length(text);
  joined := Concat(text, '-x');
  clipped := Copy(text, 2, 3);
  count := Pos('ph', text);
  Insert('!', text, 3);
  Delete(text, 2, 2)
end.

