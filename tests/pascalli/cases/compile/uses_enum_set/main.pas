// =============================================
// File: tests\pascalli\cases\compile\uses_enum_set\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

program UsesEnumSet;
uses palette;
var
  c: TColor;
  s: TColorSet;
begin
  c := Green;
  writeln(ord(c));
  c := Blue;
  writeln(ord(c));
  s := [Red, Blue];
  if Red in s then writeln(1) else writeln(0);
  if Green in s then writeln(1) else writeln(0)
end.
