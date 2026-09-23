// =============================================
// File: tests\\pascalli\\cases\\frontend\\smoke\\record_declaration_extended\\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

program RecordDeclarationExtended;
type Point = record
  x: real;
  y: real;
end;
var value: Point;
begin
  value.x := 1.0;
  value.y := 2.0
end.

