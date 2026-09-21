// =============================================
// File: tests\pascalli\cases\compile\enum_basic\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

program EnumBasic;
type
  Dir = (North, East, South, West);
var
  d: Dir;
begin
  d := North;
  writeln(ord(d));
  d := South;
  writeln(ord(d))
end.
