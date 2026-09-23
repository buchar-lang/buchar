// =============================================
// File: tests\\pascalli\\cases\\compile\\uses_record_global_field\\recordstore.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

unit recordstore;
interface
  type Point = record
    x: integer;
    y: integer;
  end;
  var origin: Point;
implementation
initialization
  begin
    origin.x := 3;
    origin.y := 4
  end
end.

