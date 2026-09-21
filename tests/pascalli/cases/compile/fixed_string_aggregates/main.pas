// =============================================
// File: tests\pascalli\cases\compile\fixed_string_aggregates\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

program FixedStringAggregates;
type
  LabelText = string[10];
  Row = array[1..2] of LabelText;
  Item = record
    name: LabelText;
  end;
var
  values: Row;
  rec: Item;
begin
  values[1] := 'first';
  values[2] := values[1];
  rec.name := values[2];
  writeln(values[1]);
  writeln(values[2]);
  writeln(rec.name)
end.
