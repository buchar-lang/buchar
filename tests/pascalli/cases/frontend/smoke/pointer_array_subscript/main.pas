// =============================================
// File: tests\pascalli\cases\frontend\smoke\pointer_array_subscript\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation
// PASCALLI/ARRAY-BOUNDS: a subscript after a dereference, assigned and read.
program PointerArraySubscript;
type
  Row = array[1..3] of integer;
  PRow = ^Row;
var
  p: PRow;
  n: integer;
begin
  p^[1] := 4;
  n := p^[1]
end.
