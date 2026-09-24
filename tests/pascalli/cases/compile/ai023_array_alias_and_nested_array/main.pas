// =============================================
// File: tests\pascalli\cases\compile\ai023_array_alias_and_nested_array\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation
program Guide;
// snippet-doc:begin declarations
type
  Row = array[1..3] of integer;
  Grid = array[1..2] of Row;
var g: Grid;
// snippet-doc:end declarations
begin
// snippet-doc:begin statements
g[1][2] := 9
// snippet-doc:end statements
end.
