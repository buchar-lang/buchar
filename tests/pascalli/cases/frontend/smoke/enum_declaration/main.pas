// =============================================
// File: tests\\pascalli\\cases\\frontend\\smoke\\enum_declaration\\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

program EnumDeclaration;
type
  Direction = (North, East, South, West);
  Heading = Direction;
var current: Heading;
begin
  current := East
end.

