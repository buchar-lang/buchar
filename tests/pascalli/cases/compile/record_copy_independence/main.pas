// =============================================
// File: tests\\pascalli\\cases\\compile\\record_copy_independence\\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

program RecordCopyIndependence;
type Point = record
  x: real;
  y: real;
end;
var original, copyValue: Point;
begin
  original.x := 3.0;
  original.y := 4.0;
  copyValue := original;
  copyValue.x := 9.0;
  writeln(original.x);
  writeln(copyValue.x)
end.

