// =============================================
// File: tests\pascalli\cases\compile\set_operations\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

program SetOperations;
var a, b, c: set of 0..15;
begin
  a := [1, 2, 3, 4];
  b := [3, 4, 5, 6];
  c := a + b;
  if 1 in c then writeln(1) else writeln(0);
  if 5 in c then writeln(1) else writeln(0);
  c := a * b;
  if 3 in c then writeln(1) else writeln(0);
  if 1 in c then writeln(1) else writeln(0);
  c := a - b;
  if 1 in c then writeln(1) else writeln(0);
  if 3 in c then writeln(1) else writeln(0)
end.
