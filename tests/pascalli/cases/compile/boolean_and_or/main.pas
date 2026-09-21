// =============================================
// File: tests\pascalli\cases\compile\boolean_and_or\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

program BooleanAndOr;
var
  a: boolean;
  b: boolean;
  c: boolean;
  n: integer;
begin
  a := true;
  b := false;
  c := true;

  if a and b then writeln("and1: true") else writeln("and1: false");
  if a and c then writeln("and2: true") else writeln("and2: false");
  if b or b  then writeln("or1: true")  else writeln("or1: false");
  if b or c  then writeln("or2: true")  else writeln("or2: false");
  if a and c and b    then writeln("chain-and: true") else writeln("chain-and: false");
  if b or  b or  a    then writeln("chain-or: true")  else writeln("chain-or: false");
  if (b or a) and (c and b) then writeln("mixed: true") else writeln("mixed: false");

  n := 6 and 3;
  writeln(n);
  n := 6 or 1;
  writeln(n)
end.
