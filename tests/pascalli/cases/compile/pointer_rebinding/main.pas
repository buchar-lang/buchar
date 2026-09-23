// =============================================
// File: tests\\pascalli\\cases\\compile\\pointer_rebinding\\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

program PointerRebinding;
var
  left, right: integer;
  hook: ^integer;
begin
  left := 7;
  right := 42;
  hook := @left;
  hook^ := 100;
  writeln(left);
  hook := @right;
  hook^ := 200;
  writeln(left);
  writeln(right)
end.

