// =============================================
// File: tests\\pascalli\\cases\\compile\\string_equality_inequality\\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

program StringEqualityInequality;
var x, y, z: string;
begin
  x := 'hello';
  y := 'hello';
  z := 'world';
  if x = y then writeln(1);
  if x <> z then writeln(1)
end.

