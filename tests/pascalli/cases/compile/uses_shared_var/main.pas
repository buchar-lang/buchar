// =============================================
// File: tests\pascalli\cases\compile\uses_shared_var\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

program UsesSharedVar;
uses store;
begin
  origin.x := 3;
  origin.y := 4;
  vec[1] := 10;
  vec[3] := 30;
  d := 7;
  c := Blue;
  flags := [Red, Blue];
  writeln(origin.x);
  writeln(origin.y);
  writeln(vec[1]);
  writeln(vec[3]);
  writeln(d);
  writeln(ord(c));
  if Red in flags then writeln(1) else writeln(0);
  if Green in flags then writeln(1) else writeln(0)
end.
