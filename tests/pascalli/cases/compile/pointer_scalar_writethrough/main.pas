// =============================================
// File: tests\\pascalli\\cases\\compile\\pointer_scalar_writethrough\\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

program PointerScalarWritethrough;
var
  value: integer;
  hook: ^integer;
begin
  value := 5;
  hook := @value;
  hook^ := hook^ * 2;
  writeln(value)
end.

