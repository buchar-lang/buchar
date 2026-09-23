// =============================================
// File: tests\\pascalli\\cases\\frontend\\smoke\\pointer_alias_syntax\\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

program PointerAliasSyntax;
var
  value: integer;
  hook: ^integer;
begin
  hook := @value;
  hook^ := 10
end.

