// =============================================
// File: tests\\pascalli\\cases\\compile\\uses_record_global_copy\\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

program UsesRecordGlobalCopy;
uses shapes;
var pointValue: Point;
begin
  pointValue := origin;
  writeln(pointValue.x);
  writeln(pointValue.y)
end.

