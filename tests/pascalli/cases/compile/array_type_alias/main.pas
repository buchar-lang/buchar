// =============================================
// File: tests\pascalli\cases\compile\array_type_alias\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

program ArrayTypeAlias;
type
  IntRow = array[1..5] of integer;
var
  row: IntRow;
  n: integer;
begin
  row[1] := 10;
  row[2] := 20;
  n := row[1] + row[2];
  writeln(n)
end.
