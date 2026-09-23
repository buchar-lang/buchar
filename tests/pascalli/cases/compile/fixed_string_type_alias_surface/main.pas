// =============================================
// File: tests\\pascalli\\cases\\compile\\fixed_string_type_alias_surface\\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

program FixedStringTypeAliasSurface;
type
  IDName = string[256 * 2];
  LargestName = string[4294967294];
  ArcName = string;
  Entry = record
    name: IDName;
  end;
  EntryTable = array[0..2] of Entry;
var
  shortName: string[3];
  longName: string[5];
procedure Inspect(name: string[3]);
begin
end;
begin
  shortName := longName;
  Inspect(longName)
end.

