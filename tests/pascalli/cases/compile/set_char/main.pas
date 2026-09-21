// =============================================
// File: tests\pascalli\cases\compile\set_char\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

program SetChar;
var s: set of 0..255;
begin
  s := [97..122];
  if 97 in s then writeln(1) else writeln(0);
  if 122 in s then writeln(1) else writeln(0);
  if 65 in s then writeln(1) else writeln(0)
end.
