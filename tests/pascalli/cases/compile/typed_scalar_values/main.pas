// =============================================
// File: tests\\pascalli\\cases\\compile\\typed_scalar_values\\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

program TypedScalarValues;
var
  x, z: integer;
  y: real;
  flag: boolean;
begin
  x := 42;
  y := 3.14;
  z := x + 1;
  flag := true;
  writeln(x);
  writeln(y);
  writeln(z);
  writeln(flag)
end.

