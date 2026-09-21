// =============================================
// File: tests\pascalli\cases\frontend\errors\synerr_cut_field_assign\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

program CutFieldAssign;
type
  Point = record
    x: integer;
    y: integer;
  end;
var
  p: Point;
begin
  p.x := ;
  writeln(p.x)
end.
