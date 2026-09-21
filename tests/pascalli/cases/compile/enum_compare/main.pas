// =============================================
// File: tests\pascalli\cases\compile\enum_compare\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

program EnumCompare;
type
  Color = (Red, Green, Blue);
var
  c: Color;
begin
  c := Green;
  if c = Green then
    writeln(1)
  else
    writeln(0);
  if c = Red then
    writeln(1)
  else
    writeln(0);
  if c <> Blue then
    writeln(1)
  else
    writeln(0)
end.
